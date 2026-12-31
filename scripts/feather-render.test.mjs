import assert from 'node:assert/strict';
import test from 'node:test';
import { execFileSync, spawnSync } from 'node:child_process';
import { copyFile, mkdir, mkdtemp, readFile, rm, symlink, writeFile } from 'node:fs/promises';
import { join, resolve } from 'node:path';
import { pathToFileURL } from 'node:url';

import { _$n__$M_, format_cirru_edn, get, init_tags, option_$o_unwrap, parse_cirru_edn } from '../js-out/calcit.core.mjs';
import { comp_container, comp_icon_demo } from '../js-out/feather.comp.container.mjs';
import { comp_icon, comp_i, icon_color_text } from '../js-out/feather.core.mjs';
import { read_store, store, write_store } from '../js-out/feather.schema.mjs';
import { new_reel, toggle_display } from '../js-out/reel.typed.mjs';
import { make_string } from '../js-out/respo.render.html.mjs';
import { component_tree } from '../js-out/respo.util.detect.mjs';
import { event__GT_edn } from '../js-out/respo.util.format.mjs';
import { updater } from '../js-out/feather.updater.mjs';

const binary = process.env.CALCIT_BIN ?? 'calcit';
const cliOptions = { encoding: 'utf8', timeout: 60000, maxBuffer: 16 * 1024 * 1024,
  stdio: ['ignore', 'pipe', 'pipe'] };
const invoke = (snapshot, ...args) => execFileSync(binary, [snapshot, ...args], cliOptions);
const transact = (snapshot, operations) => {
  const args = ['edit', 'transaction', '--code', JSON.stringify(operations)];
  const preview = JSON.parse(invoke(snapshot, ...args, '--dry-run', '--format', 'json'));
  invoke(snapshot, ...args, '--expect-revision', preview.scoped_revision, '--format', 'edn');
};

test('canonical attached tests replay on native and generated JavaScript', async () => {
  const canonical = resolve('calcit.cirru');
  const before = await readFile(canonical);
  const selected = JSON.parse(invoke(canonical, 'test', '--list', '--require-match', '--format', 'json'));
  assert.ok(selected.tests.length > 0, 'attached replay must not silently select zero tests');
  try {
    invoke(canonical, 'test', '--backend', 'native,js', '--require-match');
    console.log(`Feather: ${selected.tests.length} canonical tests replayed on native/generated JS`);
  } finally {
    assert.deepEqual(await readFile(canonical), before, 'replay must preserve canonical Snapshot bytes');
  }
});

test('a clean consumer loads only the library graph and retains its checked String result', async () => {
  const canonical = resolve('calcit.cirru');
  const original = await readFile(canonical);
  const directory = await mkdtemp(resolve('.calcit/feather-consumer-'));
  try {
    const library = join(directory, 'library');
    const consumer = join(directory, 'consumer');
    // Calcit 0.76+ `calcit test` resolves `:dev-dependencies` from `deps.cirru`;
    // strip `:dev-dependencies` so the simulated clean consumer only has runtime deps.
    const runtimeDeps = (await readFile('deps.cirru', 'utf8')).replace(/\n\s*:dev-dependencies\b[\s\S]*$/, '\n');
    for (const project of [library, consumer]) {
      await mkdir(join(project, '.calcit/modules'), { recursive: true });
      await copyFile(canonical, join(project, 'calcit.cirru'));
      await writeFile(join(project, 'deps.cirru'), runtimeDeps, 'utf8');
      await symlink(resolve('node_modules'), join(project, 'node_modules'), 'dir');
      for (const name of ['respo.calcit', 'js-ffi']) {
        await symlink(resolve('.calcit/modules', name), join(project, '.calcit/modules', name), 'dir');
      }
    }
    const librarySnapshot = join(library, 'calcit.cirru');
    invoke(librarySnapshot, '--check-only', '--ns', 'feather.core');
    invoke(librarySnapshot, 'test', 'feather.core/icon-color-text', '--require-match');
    for (const args of [['--entry', 'demo', '--check-only'], ['--check-only', '--all-defs']]) {
      const rejected = spawnSync(binary, [librarySnapshot, ...args], cliOptions);
      assert.ifError(rejected.error);
      assert.notEqual(rejected.status, 0, 'an incomplete Demo must still fail');
      assert.match(rejected.stdout + rejected.stderr, /respo-ui|reel/);
    }
    await symlink(library, join(consumer, '.calcit/modules/feather.calcit'), 'dir');
    const snapshot = join(consumer, 'calcit.cirru');
    const config = JSON.parse(invoke(snapshot, 'config', 'show', '--format', 'json')).data;
    const defaults = config.entries.find(entry => entry.name === 'default');
    const namespaces = JSON.parse(invoke(snapshot, 'query', 'ns', '--format', 'json')).data.namespaces;
    invoke(snapshot, 'docs', 'agents', '--contract');
    // Derive an independent consumer from the opaque template using only
    // guarded edits; no local Feather namespaces may shadow the dependency.
    transact(snapshot, [
      ['config', 'unset', 'entry', '--entry', 'demo'],
      ['config', 'set', 'init-fn', 'consumer.main/main!'],
      ['config', 'set', 'reload-fn', 'consumer.main/main!'],
      ...Object.keys(defaults.type_slots).map(slot => ['config', 'rm-type-slot', slot]),
      ...defaults.modules.map(module => ['config', 'rm-module', module]),
      ...namespaces.map(namespace => ['edit', 'rm-ns', namespace]),
      ['config', 'set', 'package', 'consumer'],
      ['edit', 'add-ns', 'consumer.main'],
      ['edit', 'add-import', 'consumer.main', '--input-format', 'json-ast', '--code',
        JSON.stringify(['feather.core', ':refer', ['icon-color-text', 'comp-icon', 'comp-i', 'IconOptions']])],
      ['edit', 'def', 'consumer.main/main!', '--input-format', 'json-ast', '--code',
        JSON.stringify(['defn', 'main!', [],
          ['assert=', '|currentColor', ['icon-color-text', '|']],
          ['assert=', '|red', ['icon-color-text', ':red']], '&unit'])],
      ['edit', 'schema', 'consumer.main/main!', '--input-format', 'cirru', '--code',
        "quote $ Fn (-> Unit)"],
      ['edit', 'def', 'consumer.main/check-icon-names!', '--input-format', 'json-ast', '--code',
        JSON.stringify(['defn', 'check-icon-names!', [],
          ['comp-icon', ':activity', ['IconOptions', ':size', ['Some', '24'], ':color', ['Some', ':red']], 'nil'],
          ['comp-icon', ':activity', ['Some', ['IconOptions', ':size', ['Some', '18']]], 'nil'],
          ['comp-icon', ':activity', 'None', 'nil'],
          ['comp-icon', ':activity', ['{}'], 'nil'],
          ['comp-icon', ':activity', 'nil', 'nil'],
          ['comp-i', '|activity', '32', '|red'], '&unit'])],
      ['edit', 'schema', 'consumer.main/check-icon-names!', '--input-format', 'cirru', '--code',
        "quote $ Fn (-> Unit) (:features :io :js-ffi :state)"],
      ['config', 'set', 'mode', 'native'],
      ['config', 'add-module', 'feather.calcit/'],
    ]);
    const consumerNamespaces = JSON.parse(invoke(snapshot, 'query', 'ns', '--format', 'json')).data.namespaces;
    assert.deepEqual(consumerNamespaces, ['consumer.$meta', 'consumer.main']);
    invoke(snapshot, '--check-only', '--all-defs');
    invoke(snapshot);
    const output = join(consumer, 'js');
    invoke(snapshot, '--emit-path', output, 'js');
    execFileSync(process.execPath, ['--input-type=module', '--eval',
      `const consumer = await import(${JSON.stringify(pathToFileURL(join(output, 'consumer.main.mjs')).href)}); consumer.main_$x_();`],
      { timeout: 60000, stdio: 'inherit' });
    transact(snapshot, [['edit', 'def', 'consumer.main/main!', '--overwrite', '--input-format', 'json-ast', '--code',
      JSON.stringify(['defn', 'main!', [], ['+', ['icon-color-text', ':red'], '1'], '&unit'])]]);
    const rejected = spawnSync(binary, [snapshot, '--check-only'], cliOptions);
    assert.ifError(rejected.error);
    assert.notEqual(rejected.status, 0, 'a public String result must not satisfy numeric addition');
    assert.match(rejected.stdout + rejected.stderr, /[Ss]tring|:string/);
    assert.match(rejected.stdout + rejected.stderr, /[Nn]umber|:number/);
    transact(snapshot, [
      ['edit', 'def', 'consumer.main/main!', '--overwrite', '--input-format', 'json-ast', '--code',
        JSON.stringify(['defn', 'main!', [], '&unit'])],
      ['edit', 'def', 'consumer.main/check-icon-names!', '--overwrite', '--input-format', 'json-ast', '--code',
        JSON.stringify(['defn', 'check-icon-names!', [], ['comp-i', '42', '32', '|red'], '&unit'])],
    ]);
    const badName = spawnSync(binary, [snapshot, '--check-only', '--all-defs'], cliOptions);
    assert.ifError(badName.error);
    assert.notEqual(badName.status, 0, 'a Number must not satisfy the icon name contract');
    assert.match(badName.stdout + badName.stderr, /IconName/);
    transact(snapshot, [
      ['edit', 'def', 'consumer.main/check-icon-names!', '--overwrite', '--input-format', 'json-ast', '--code',
        JSON.stringify(['defn', 'check-icon-names!', [], ['comp-icon', ':activity', '42', 'nil'], '&unit'])],
    ]);
    const badOptions = spawnSync(binary, [snapshot, '--check-only', '--all-defs'], cliOptions);
    assert.ifError(badOptions.error);
    assert.notEqual(badOptions.status, 0, 'a Number must not satisfy the comp-icon options contract');
    assert.match(badOptions.stdout + badOptions.stderr, /IconOptionsInput/);
  } finally {
    assert.deepEqual(await readFile(canonical), original, 'consumer acceptance must not rewrite library source');
    await rm(directory, { recursive: true, force: true });
  }
});

test('renders a Feather icon from the package icons map with currentColor default', () => {
  const html = make_string(comp_icon('activity', _$n__$M_(), null));
  assert.match(html, /<svg\b/);
  assert.match(html, /<polyline\b/);
  assert.match(html, /color="currentColor"/);
  assert.doesNotMatch(html, /No icon:/);
  assert.equal(make_string(comp_icon('activity', null, null)), html);
  const shortcut = make_string(comp_i('activity', 32, 'red'));
  assert.match(shortcut, /width="32" height="32"/);
  assert.match(shortcut, /color="red"/);
  const name = init_tags(['activity']).activity;
  assert.equal(make_string(comp_icon(name, _$n__$M_(), null)), html);
  assert.equal(make_string(comp_i(name, 32, 'red')), shortcut);
});

test('demo store restores legacy icon data and preserves extension fields', () => {
  const tags = init_tags(['icon', 'custom']);
  const raw = parse_cirru_edn('{} (:states ({})) (:icon 42) (:custom |kept)');
  const stored = write_store(read_store(raw));
  const unwrap = value => option_$o_unwrap(value);
  assert.equal(unwrap(get(stored, tags.icon)), 42);
  assert.equal(unwrap(get(stored, tags.custom)), 'kept');
  assert.match(make_string(comp_container(new_reel(read_store(raw)), () => undefined)), /Copied.*42/);
});

test('renders the typed gallery and copies/selects an icon through its real click handler', () => {
  const html = make_string(comp_container(toggle_display(new_reel(store)), () => undefined));
  assert.match(html, /<svg\b/);
  assert.match(html, /width="24" height="24"/);
  assert.match(html, /activity/);
  assert.doesNotMatch(html, /No icon:/);
  const tags = init_tags(['event', 'click', 'icon']);
  const unwrap = value => option_$o_unwrap(value);
  const node = unwrap(component_tree(comp_icon_demo('activity', false)));
  const click = unwrap(get(unwrap(get(node, tags.event)), tags.click));
  const previousNavigator = Object.getOwnPropertyDescriptor(globalThis, 'navigator');
  const copied = [], operations = [];
  try {
    // Run write-clipboard-safe! against an offline navigator.clipboard fixture;
    // no operating-system clipboard is accessed.
    Object.defineProperty(globalThis, 'navigator', {
      value: {
        clipboard: {
          writeText(text) {
            copied.push(text);
            return Promise.resolve();
          },
        },
      },
      configurable: true,
      writable: true,
    });
    click(event__GT_edn({ type: 'click' }), (...args) => {
      assert.equal(args.length, 1); operations.push(args[0]);
    });
  } finally {
    if (previousNavigator) Object.defineProperty(globalThis, 'navigator', previousNavigator);
    else Reflect.deleteProperty(globalThis, 'navigator');
  }
  assert.deepEqual(copied, [':activity']);
  assert.equal(operations.length, 1);
  const next = updater(store, operations[0], 'fixture', 0);
  assert.equal(unwrap(get(write_store(next), tags.icon)), 'activity');
  assert.match(make_string(comp_container(new_reel(next), () => undefined)), /Copied :activity/);
});

for (const [color, expected] of [
  ['nil', 'currentColor'], ['false', 'currentColor'], [':blue', 'blue'], [':red', 'red'],
  ['|#123456', '#123456'], ['|', 'currentColor'], ['0', '0'], ['true', 'true'],
  ['|蓝色😀', '蓝色😀'], ['12.5', '12.5'],
]) {
  test(`preserves SVG color for ${color}`, () => {
    const options = parse_cirru_edn(`{} (:color ${color})`);
    const html = make_string(comp_icon('activity', options, null));
    assert.ok(html.includes(`color="${expected}"`));
    assert.match(html, /stroke="currentColor"/);
  });
}

test('warns on unknown icon name while preserving fallback and supplied class/style', () => {
  const options = parse_cirru_edn('{} (:class-name |consumer-icon) (:style $ {} (:opacity 0.5))');
  const rendered = make_string(comp_icon('activity', options, null));
  assert.match(rendered, /consumer-icon/);
  assert.match(rendered, /opacity:0.5/);
  const warnings = [];
  const originalWarn = console.warn;
  console.warn = (...args) => { warnings.push(args.join(' ')); };
  let fallback;
  try {
    fallback = make_string(comp_icon('not-a-feather-icon', options, null));
  } finally {
    console.warn = originalWarn;
  }
  assert.match(fallback, /No icon: not-a-feather-icon/);
  assert.doesNotMatch(fallback, /<svg\b/);
  assert.ok(warnings.some(msg => /\[respo-feather\] Unknown icon name: not-a-feather-icon/.test(msg)));
});

for (const color of ['({})', '([])', '(#{})']) {
  test(`icon-color-text rejects collection color ${color}`, () => {
    assert.throws(() => icon_color_text(parse_cirru_edn(color)),
      /\[Feather\/comp-icon\] expected color to be a text scalar/);
  });
}

test('decode-options warns and ignores invalid map option value types', () => {
  const invalid = parse_cirru_edn(
    '{} (:size |24px) (:color ({})) (:class-name 123) (:style |opacity:0.5) (:on-click |not-a-fn)'
  );
  const warnings = [];
  const originalWarn = console.warn;
  console.warn = (...args) => { warnings.push(args.join(' ')); };
  let html;
  try {
    html = make_string(comp_icon('activity', invalid, null));
  } finally {
    console.warn = originalWarn;
  }
  assert.match(html, /width="14" height="14"/);
  assert.match(html, /color="currentColor"/);
  for (const key of [':size', ':color', ':class-name', ':style', ':on-click']) {
    assert.ok(
      warnings.some(msg => msg.includes(`[respo-feather] Ignoring invalid option ${key}`)),
      `expected warning for invalid ${key}, got: ${warnings.join(' | ')}`
    );
  }
});

test('rejects legacy flat style option keys instead of silently ignoring them', () => {
  const legacy = parse_cirru_edn('{} (:font-size 18) (:cursor :pointer) (:position :absolute)');
  assert.throws(
    () => comp_icon('x', legacy, null),
    /\[Feather\/comp-icon\] unsupported option key\(s\):.*:font-size.*use :size instead of :font-size/
  );
});

test('gallery hooks filter icons with use-state and elevate comp-sticky-bar + comp-back-top with use-scroll', () => {
  const initialHtml = make_string(comp_container(new_reel(store), () => undefined));
  assert.match(initialHtml, /type="search"/);
  assert.match(initialHtml, /Search Feather icons\.\.\./);
  assert.match(initialHtml, /data-scrolled="false"/);
  assert.match(initialHtml, /data-name="back-top-hidden"/);

  const tags = init_tags(['search', 'grid-scroll', 'scroll-flags']);
  const filteredStore = updater(
    store,
    { __enum: 'feather.schema/Op', tag: 'states', fields: [[tags.search], 'ACTIVITY'] },
    'op-search',
    1
  );
  const filteredHtml = make_string(comp_container(new_reel(filteredStore), () => undefined));
  assert.match(filteredHtml, /1 of \d+ icons/);
  assert.match(filteredHtml, /activity/);
  assert.doesNotMatch(filteredHtml, /alert-circle/);

  const emptyStore = updater(
    store,
    { __enum: 'feather.schema/Op', tag: 'states', fields: [[tags.search], 'zzzz-no-such-icon'] },
    'op-empty',
    2
  );
  const emptyHtml = make_string(comp_container(new_reel(emptyStore), () => undefined));
  assert.match(emptyHtml, /No matching icons/);
  assert.match(emptyHtml, /0 of \d+ icons/);

  const scrolledStore = updater(
    filteredStore,
    {
      __enum: 'feather.schema/Op',
      tag: 'states',
      fields: [
        [tags['grid-scroll'], tags['scroll-flags']],
        { __struct: 'respo.hooks/ScrollFlags', 'near-bottom?': false, 'scrolled?': true },
      ],
    },
    'op-scroll',
    3
  );
  const persistedEdn = format_cirru_edn(write_store(scrolledStore));
  const restoredStore = read_store(parse_cirru_edn(persistedEdn));
  const scrolledHtml = make_string(comp_container(new_reel(restoredStore), () => undefined));
  assert.match(scrolledHtml, /data-scrolled="true"/);
  assert.match(scrolledHtml, /data-name="back-top"/);
  assert.match(scrolledHtml, /aria-label="Back to top"/);
  assert.match(scrolledHtml, /1 of \d+ icons/);
});
