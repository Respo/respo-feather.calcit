
## Respo Feather for Calcit

Feather icon components for Respo applications written in Calcit.

Browse source in <a href="https://repo.calcit-lang.org/calcit-viewer/?repo=Respo/respo-feather.calcit" target="_blank" rel="noopener noreferrer">Calcit Viewer</a>.

### 当前工具链与使用者影响

当前版本 0.6.34 配对 **Calcit >= 0.80.6**、Respo **0.22.0**、JS-FFI **0.2.59**（Demo 使用 Reel **0.12.1**、UI **0.18.0**，采用 `reel.typed/bind-reel-states`、`respo.hooks/use-state` 搜索过滤、`respo.hooks/write-clipboard-safe!` 剪贴板复制、`visibilitychange` 存档持久化与 `respo.hooks/use-scroll` + `respo-ui.comp/comp-sticky-bar` / `comp-back-top` 多态滚动 UI）。
从源码构建时请同步工具链并重新生成 JS。图标库 API 和 Demo 存档格式保持原样。
0.42.1 效果边界只影响 Demo（`feather.main/*` 补了 `:state` / `:io`），`feather.core` 的公开函数没有效果，调用方不用新增声明。

画廊派发和历史记录共用具名 `feather.schema/Op`，图标名称为 String，路径使用 Respo 的 `CoordKey`。
直接调用 Demo 内部定义的代码请将旧 `DemoAction` 引用改为 `Op`。Reel 面板继续走独立的 Control 回调。
Demo 使用 Reel **0.11.17**、UI **0.16.12**（传递 Router **0.12.24**）。
迁移保留图标选项及旧存档中 nil、false 的原有默认行为，零值与空字符串仍按原值处理。

### 历史 0.6.2

**0.6.2 候选** 配对正式 **Calcit / @calcit/procs 0.35.1**、Respo **0.19.4**、
JS-FFI **0.2.13**；Demo 使用 Reel **0.9.2**、UI **0.15.1**（传递 Router **0.12.1**）。
消费者须统一精确依赖图并重新生成 JS。相对当前 #76 main，Snapshot、颜色 union、
图标/回调 API、原渲染测试和部署路径保持；保留库依赖与 Demo 开发依赖分组。
`AnyEnum` 沿用已合并 #76 的准确名称，不因此宣称缩小开放 options。
原门禁和 npm 一小时隔离设置保持；精确 PR/main 验收后再正式发布。

### 历史 0.6.1 配对

**0.6.1 候选** 配对正式 **Calcit / @calcit/procs 0.35.0**、Respo **0.19.3**、JS-FFI **0.2.12**；Demo 使用 Reel **0.9.1**、UI **0.15.0**（传递 Router **0.12.0**）。消费者需同步现代 Respo 依赖图、重新安装和编译；旧 Respo 0.18 应用继续使用 **0.5.2**，不能混装两个依赖图。库与 Demo 的依赖分组保持。

`comp-i icon size color` 修复被忽略的尺寸参数：32 现在渲染为 32×32，而非固定的默认 14×14。旧代码若依赖这个错误的默认尺寸，需要显式传 14；`comp-icon` 的选项合同和颜色、回调行为不变。只在原渲染测试中补充尺寸断言，不增加验证脚本。

图标 API、颜色默认值、错误文本与点击回调保持。颜色在 nil / Unit 默认值处理后，受检解码为 `IconColorScalar = String | Tag | Number | Bool | Symbol`，再穷尽匹配转换；不再依赖五处分支内的 `assert-type`。该 union 只表达真实标量，开放 options 与宿主对象仍在原边界处理。Demo 根渲染使用现代 Respo memo 生命周期，点击回调标注真实 RespoEvent，间距改用 `space-x`；原存档恢复及 HUD 顺序保持。

### 库消费与 Demo

库的默认入口只装载公开 API 使用的 Respo / JS-FFI。UI / Reel 放在开发依赖和
独立的 `demo` 入口中；分组保持，具体依赖版本以本候选 deps.cirru 为准。图标 API 与原测试不变。
普通 Calcit 消费者按依赖的默认图装载源码，不再为了调用 `feather.core` 预加载 Demo。
依赖分组与 Snapshot 模块图共同调整，不能只移动 `deps.cirru` 的字段。

| 入口 | 用途 | Calcit 直接模块 |
| --- | --- | --- |
| `default` | 库消费、公开命名空间检查与轻量 smoke | Respo、JS-FFI |
| `demo` | 完整图标画廊、完整 strict、生成 Demo JS | Respo、UI、Reel、JS-FFI |

开发画廊时，原 `calcit js` 改为 `calcit --entry demo js`；监听使用
`calcit --entry demo -w js`。根项目用 `caps --strict --ci` 安装完整开发图。
`default` 的轻量入口只验证公开颜色 helper，不替代完整 Demo 的严格检查。
`--all-defs` 会检查本地 Demo 定义，必须选择依赖完整的 `demo` 入口。
详见 [Calcit 模块合同](https://github.com/calcit-lang/calcit/blob/main/docs/installation/modules.md)。

- Available icons: https://feathericons.com
- Demo: http://repo.calcit-lang.org/respo-feather.calcit/

### Usages

Install dependency:

```bash
npm install feather-icons
```

```cirru.no-run
ns demo.icon $ :require $ feather.core :refer (comp-icon)

comp-icon |activity
  {} (:size 20) (:color :blue) (:class-name |consumer-icon)
    :style $ {} $ :opacity 0.5
  , nil
```

### Workflow

https://github.com/calcit-lang/respo-calcit-workflow

### 中文说明

本模块为 Calcit/Respo 应用提供 Feather 图标组件。依赖固定到已发布的
Respo 模块 tag，以保证本地与 CI 的依赖解析稳定。

公开返回值保持名义 `respo.schema/Component`，真实开放 options、宿主和混合 cursor 边界继续受检，不用强转伪造类型。Demo 保留成功恢复存档后再注册保存回调的顺序；坏存档仍报错，不回落为空存档。reload 的 watch/cache/reel/HUD 顺序及异常传播不变。

前端仅使用 COS Action **v1.2.0** 的 public-base-url / 内置 verify，不增加额外校验脚本。PR 资源按仓库/pr/编号/run/attempt 隔离，fork 不上传；原生产 COS 和 dist rsync 路径、队列保持不变。PR 预览不是生产部署验收，合并后的原工作流会部署 Demo，不代表合并或部署下游业务应用。

Node.js 24、Yarn 4.18.0、Vite 8.3.1 和原 npm 一小时隔离设置保持，不加逐包预批准。只维护 calcit.cirru/deps.cirru，不恢复 compact.cirru/package.cirru，不提交 js-out。

### 图标名称

`comp-icon` 和 `comp-i` 接收 `IconName`，可传 `String` 或 `Tag`。从开放数据读取名称时，请先解码到 `IconName`。合法名称的 SVG 输出及未知名称的页面提示沿用原行为。

### 颜色边界

`comp-icon` 返回名义 `respo.schema/Component`。颜色先检查实际输入，
再通过受检 union 的具体成员 `.to-string` 方法转换，不把开放值直接交给泛型
ToString。省略 `:color`、`None`、`nil`、`false`、`Unit` 与空白字符串默认使用
`currentColor`，使图标继承文本颜色并自然适配浅色/深色主题；显式传入的非空
String、Tag、Number（含 0）、true 与 Symbol 保留各自文本。`decode-options`
遇到 `:size`、`:color`、`:class-name`、`:style`、`:on-click` 的非法值类型或未知图标名时，
通过 `respo.schema/warn-log!` 输出 `[respo-feather]` 告警并安全回退，不再静默吞掉选项。

### 开发验证

```sh
caps --strict --ci
YARN_ENABLE_HARDENED_MODE=1 yarn install --immutable
caps verify --toolchain
calcit --check-only --ns feather.core
calcit --entry demo --check-only --all-defs
calcit --entry demo fix --workflow strict --verify --format edn
calcit test --require-match
calcit --entry demo js
node --test scripts/feather-render.test.mjs
yarn vite build
```

现有 JS runner 从 Snapshot 查询全部附带测试，复制同一 AST 到独立临时
Snapshot，执行 native 与生成 JS，再验证规范 Snapshot 字节未变；不存在
零测试选择静默通过，也不新增检查入口。普通消费项目可通过
`calcit query def feather.core/icon-color-text` 查看合同和附带测试。
CI 在完整 Demo 图上用 all-defs 严格检查覆盖全部定义，不重复手列 namespace；
完整 strict 明确要求 passed 且 diagnostics 为空，保留原渲染测试并报告弱类型与废弃调用。
另建只含真实 Respo / JS-FFI 模块的隔离图，验证原附带测试、独立消费者的正常
Calcit 引用和 native/JS 执行；缺少 Demo 依赖的显式 Demo 与全定义检查仍须失败，
公开 String 返回值仍不能传入 Number 运算。隔离验收不改规范 Snapshot，不伪造空模块。
旧迁移预算在正式依赖图、原有测试及构建通过后退役，不保留重复预算脚本。
实际启动使用 `typed/new-reel` 创建名义 State，持久化用 `:store` 字段访问，
不再把旧 Map 初始值标注成 State；选中图标按字符串读取，不把它作为函数调用。
原渲染测试使用独立创建的 typed Reel，不能代替启动、点击与刷新恢复的浏览器验收。

### 限制

- 当前工具链是正式 0.58.2，本候选声明的模块图均为正式版本。发布仍需要精确 PR/main CI、评审和实际页面验收，源码版本号不代表 tag 已发布。
- 不以轻量入口检查替代完整 Demo strict，也不因消除图冲突而扩大公开类型或移除门禁。旧存档保护已由既有实现负责，依赖升级不意味着跨浏览器或全部消费者均已验证。
- 颜色检查证明标量文本，不验证浏览器是否接受任意 CSS 颜色文本。
- 图标库、SVG 与 DOM 属于 `:js-ffi`，纯颜色转换可在 native 执行。
- 其余开放 options、事件回调和原宿主对象授权未在此版本全面类型化。

### License

MIT
