
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |feather
  :entries $ {}
    :default $ {} (:description "|库运行依赖与公开 helper 检查；画廊使用 --entry demo") (:init-fn 'feather.library-check/main!) (:mode :js) (:reload-fn 'feather.library-check/main!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'feather.schema/Op
    :demo $ {} (:description "|完整图标画廊与 Demo 模块图") (:init-fn 'feather.main/main!) (:mode :js) (:reload-fn 'feather.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |reel.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'feather.schema/Op
  :files $ {}
    'feather.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                states $ :states store
                selected-icon $ :icon store
              div
                {} $ :class-name $ str-spaced css/preset css/global css/fullscreen
                match selected-icon
                  (:some icon)
                    Some $ div
                      {} $ :class-name $ str-spaced css/row-center style-preview
                      <> $ str "|Copied " |: icon
                      space-x 16
                      comp-i icon 40 |black
                  (:none) None
                list->
                  {} $ :style $ {} (:width |100%) (:padding 16) (:overflow :auto) (:margin-top 80)
                  map icon-names $ fn (icon)
                    [] icon $ comp-icon-demo icon $ &= (Some icon) selected-icon
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control
                  , None
          :examples $ []
          :schema $ quote $ Fn (reel.typed/State schema/Op schema/DemoStore)
            Fn reel.typed/Control (-> Unit) (:features :io :js-ffi :state)
            -> respo.schema/Component
            :features :js-ffi :state
        'comp-icon-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-icon-demo (icon selected?)
            div
              {}
                :class-name $ if selected? (str-spaced css/center css-cell style-selected) (str-spaced css/center css-cell)
                :on-click $ fn (event d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                    :features :js-ffi
                  let
                      copy-fn $ js-cast copy! $ Fn String (-> Bool)
                    copy-fn $ str |: icon
                  d! $ schema/Op :exhibit icon
              comp-icon icon
                IconOptions :size (Some 24) :color $ Some $ hsl 200 80 60
                , nil
              <> icon css-icon-name
          :examples $ []
          :schema $ quote $ Fn String Bool (-> respo.schema/Component) (:features :js-ffi)
        'css-cell $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-cell
            {}
              |$0 $ {} (:display :inline-flex) (:width 80) (:height 80) (:cursor :pointer) (:transition-duration |300ms)
              |$0:hover $ {} $ :background-color (hsl 0 0 96)
              |$0:active $ {} (:transition-duration |0ms)
                :background-color $ hsl 0 0 90
                :transform "|scale(1.02)"
          :examples $ []
          :schema $ quote String
        'css-icon-name $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-icon-name
            {} $ |$0 $ {} (:font-size 12)
              :color $ hsl 0 0 80
              :white-space :nowrap
          :examples $ []
          :schema $ quote String
        'icon-names $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def icon-names (load-icon-names)
          :examples $ []
          :schema $ quote $ List String
        'load-icon-names $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn load-icon-names ()
            decode-map-as
              calcit.js/to-calcit-data $ js/Object.keys $ .-icons (js-cast feather-icons 'feather.core/FeatherIconsHost)
              List String
          :examples $ []
          :schema $ quote $ Fn
            -> $ List String
            :features :js-ffi
        'style-preview $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-preview
            {} $ |& $ {} (:padding |16px) (:position :fixed) (:top 0) (:width |100%)
              :background-color $ hsl 0 0 100 0.8
              :border-bottom $ str "|1px solid " $ hsl 0 0 92
          :examples $ []
          :schema $ quote String
        'style-selected $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-selected
            {} $ |& $ {}
              :background-color $ hsl 0 0 95
              :outline $ str "|1px solid " $ hsl 200 90 89
              :z-index 999
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns feather.comp.container
          :require (respo-ui.core :as ui) (respo-ui.css :as css)
            respo.util.format :refer $ hsl
            respo.core :refer $ defcomp defeffect list-> <> >> div button textarea span input memo-comp-by
            respo.comp.space :refer $ space-x
            reel.comp.reel :refer $ comp-typed-reel
            feather.config :refer $ dev?
            feather.core :refer $ comp-icon comp-i IconOptions
            |feather-icons :default feather-icons
            |copy-text-to-clipboard :default copy!
            respo.css :refer $ defstyle
            feather.schema :as schema
    'feather.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:title |Calcit) (:icon |http://cdn.tiye.me/logo/mvc-works.png) (:storage-key |respo-feather)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns feather.config
    'feather.core $ %{} 'FileEntry
      :defs $ {}
        'FeatherIconHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FeatherIconHost
            .to-svg $ Fn feather.core/FeatherIconHost JsObject $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
            :names $ {} $ :to-svg |toSvg
          :schema $ quote Trait
        'FeatherIconsHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FeatherIconsHost (:icons 'JsObject)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'IconColorScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion IconColorScalar String Tag Number Bool Symbol
          :examples $ []
          :schema $ quote UnionDef
        'IconName $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion IconName Tag String
          :examples $ []
          :schema $ quote UnionDef
        'IconOptionValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion IconOptionValue Bool Number String Tag (Option String) (List IconOptionValue) (Set IconOptionValue) (Map Tag IconOptionValue)
          :examples $ []
          :schema $ quote UnionDef
        'IconOptions $ %{} 'CodeEntry
          :doc "|Typed options for comp-icon: :size (px), :color, :class-name, and :style."
          :code $ quote $ defstruct IconOptions
            :size $ Option Number
            :color $ Option IconColorScalar
            :class-name $ Option String
            :style $ Option $ Map respo.schema/StyleKey respo.schema/CssEntryValue
          :examples $ []
          :schema $ quote StructDef
        'IconOptionsInput $ %{} 'CodeEntry
          :doc "|Accepted options input for comp-icon: IconOptions struct (preferred), Option<IconOptions>, or legacy Map with keys :size/:color/:class-name/:style."
          :code $ quote $ defunion IconOptionsInput IconOptions (Option IconOptions) (Map Tag IconOptionValue)
          :examples $ []
        'comp-i $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-i (icon size color)
            comp-icon icon
              {} (:size size) (:color color)
              , nil
          :examples $ []
          :schema $ quote $ Fn IconName IconOptionValue IconOptionValue (-> respo.schema/Component) (:features :js-ffi)
        'comp-icon $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-icon (icon options on-click)
            let
                opts $ decode-options $ js-nullish->option options
                icon-name $ match icon
                  (Tag name) (.to-string name)
                  (String name) name
                size $ match opts.:size
                  (:some n) n
                  (:none) 14
                obj $ calcit.js/js-get
                  .-icons $ js-cast feather-icons $ quote FeatherIconsHost
                  , icon-name
                click-opt $ js-nullish->option on-click
              if
                not $ js-nullish? obj
                let
                    class-opt $ Some $ str-spaced style-base
                      match opts.:class-name
                        (:some s) s
                        (:none) |
                    style-opt $ Some $ match opts.:style
                      (:some m) m
                      (:none) ({})
                    html-opt $ Some $ .to-svg
                      js-cast obj $ quote FeatherIconHost
                      js-object (:width size) (:height size)
                        :color $ match opts.:color
                          (:some c) (icon-color-text c)
                          (:none) |blue
                  span $ respo.schema/DomProps :class-name class-opt :style style-opt :on-click click-opt :innerHTML html-opt
                do
                  shared/console-error! $ str "|No icon named:" icon-name
                  span
                    respo.schema/DomProps :on-click click-opt :class-name $ Some style-error
                    <> $ str "|No icon: " icon-name
          :examples $ []
          :schema $ quote $ Fn IconName (JsNullish IconOptionsInput) (JsNullish respo.schema/EventHandler) (-> respo.schema/Component) (:features :js-ffi)
        'decode-options $ %{} 'CodeEntry
          :doc "|Normalize IconOptions, Option<IconOptions>, legacy Map, or nil into IconOptions, rejecting unsupported flat style keys."
          :code $ quote $ defn decode-options (options)
            match options
              (:none) (IconOptions)
              (:some raw-options)
                match raw-options
                  (IconOptions opts) opts
                  (Option opt)
                    match opt
                      (:some opts) opts
                      (:none) (IconOptions)
                  _ $ match
                    try-decode-map-as raw-options $ Map Tag IconOptionValue
                    (:ok m)
                      let
                          allowed $ #{} :size :color :class-name :style
                          unknown $ filter (keys m)
                            fn (k)
                              not $ includes? allowed k
                        if
                          not $ empty? unknown
                          raise $ str "|[Feather/comp-icon] unsupported option key(s): "
                            .join-string
                              .to-list $ map unknown $ fn (k)
                                str |: $ .to-string k
                              , "|, "
                            , "|; supported keys are :size, :color, :class-name, :style (use :size instead of :font-size and put CSS properties under :style)"
                          , &unit
                        let
                            size-opt $ match
                              non-false-option $ get m :size
                              (:some v)
                                match (try-decode-map-as v Number)
                                  (:ok n) (Some n)
                                  (:err _) None
                              (:none) None
                            color-opt $ match (get m :color)
                              (:some v)
                                Some $ assert-type (icon-color-text v) IconColorScalar
                              (:none) None
                            class-opt $ match
                              non-false-option $ get m :class-name
                              (:some v)
                                match (try-decode-map-as v String)
                                  (:ok s) (Some s)
                                  (:err _) None
                              (:none) None
                            style-opt $ match
                              non-false-option $ get m :style
                              (:some v)
                                match
                                  try-decode-map-as v $ Map respo.schema/StyleKey respo.schema/CssEntryValue
                                  (:ok s) (Some s)
                                  (:err _) None
                              (:none) None
                          IconOptions :size size-opt :color color-opt :class-name class-opt :style style-opt
                    (:err _)
                      raise "|[Feather/comp-icon] expected options as IconOptions or a map"
          :examples $ []
          :schema $ quote $ Fn (Option IconOptionsInput) (-> IconOptions)
          :tests $ []
            %{} 'TestEntry (:name |accepts-typed-and-legacy-options)
              :code $ quote $ do
                let
                    typed $ decode-options $ Some
                      IconOptions :size (Some 24) :color (Some |red) :class-name $ Some |cls
                    wrapped $ decode-options $ Some
                      Some $ IconOptions :size $ Some 18
                    nested-none $ decode-options $ Some
                      assert-type None $ Option IconOptions
                    empty-opt $ decode-options None
                    from-map $ decode-options $ Some
                      {} (:size 20) (:color :blue) (:class-name |legacy)
                        :style $ {} $ :opacity 0.5
                  assert= typed.:size $ Some 24
                  assert= typed.:color $ Some |red
                  assert= typed.:class-name $ Some |cls
                  assert= wrapped.:size $ Some 18
                  assert= nested-none.:size None
                  assert= empty-opt.:size None
                  assert= from-map.:size $ Some 20
                  assert= from-map.:color $ Some |blue
                  assert= from-map.:class-name $ Some |legacy
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:name |rejects-legacy-flat-style-keys)
              :code $ quote $ let
                  rejected? $ try
                    do
                      decode-options $ Some $ {} (:font-size 18) (:cursor :pointer)
                      , false
                    fn (error)
                      assert |mentions-unsupported-prefix $ .includes? error "|[Feather/comp-icon] unsupported option key(s):"
                      assert |mentions-font-size $ .includes? error |:font-size
                      assert |mentions-style-hint $ .includes? error "|use :size instead of :font-size"
                      , true
                assert |legacy-flat-keys-rejected rejected?
              :tags $ #{} :regression :unit
        'icon-color-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn icon-color-text (color)
            if (nil? color) |blue $ match (try-decode-map-as color IconColorScalar)
              (:ok scalar)
                match scalar
                  (String v) (.to-string v)
                  (Tag v) (.to-string v)
                  (Number v) (.to-string v)
                  (Bool v)
                    if v (.to-string v) |blue
                  (Symbol v) (.to-string v)
              (:err _)
                match
                  try-decode-map-as color $ Option String
                  (:ok opt)
                    match opt
                      (:some s) s
                      (:none) |blue
                  (:err _)
                    match
                      try-decode-map-as color $ quote Unit
                      (:ok _) |blue
                      (:err _)
                        raise "|[Feather/comp-icon] expected color to be a text scalar"
          :examples $ []
          :schema $ quote $ Fn ColorInput (-> String) (:generics ColorInput) (:open :decode)
          :tests $ []
            %{} 'TestEntry (:name |preserves-text-scalars)
              :code $ quote $ do
                assert= |blue $ icon-color-text :blue
                assert= |#123456 $ icon-color-text |#123456
                assert= | $ icon-color-text |
                assert= |0 $ icon-color-text 0
                assert= |true $ icon-color-text true
                assert= |red $ icon-color-text 'red
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:name |defaults-falsey-colors)
              :code $ quote $ do
                assert= |blue $ icon-color-text $
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish String
                      :features :js-ffi
                    , nil
                assert= |blue $ icon-color-text false
                assert= |blue $ icon-color-text &unit
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:name |preserves-unicode-and-number-text)
              :code $ quote $ do
                assert= "|蓝色😀" $ icon-color-text "|蓝色😀"
                assert= |12.5 $ icon-color-text 12.5
                assert= |-2 $ icon-color-text -2
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:name |rejects-collections)
              :code $ quote $ each
                assert-type
                  [] ({}) ([]) (#{})
                  List IconOptionValue
                fn (value)
                  fn-type $ Fn IconOptionValue $ -> Unit
                  let
                      rejected? $ try
                        do (icon-color-text value) false
                        fn (error)
                          assert= "|[Feather/comp-icon] expected color to be a text scalar" error
                          , true
                    assert |collection-color-rejected rejected?
              :tags $ #{} :regression :unit
        'non-false-option $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn non-false-option (opt)
            match opt
              (:none) None
              (:some raw)
                if (nil? raw) None $ match
                  try-decode-map-as raw $ quote Bool
                  (:ok b)
                    if b (Some raw) None
                  (:err _) (Some raw)
          :examples $ []
          :schema $ quote $ Fn (Option T)
            -> $ Option T
            :generics T
            :open :decode
        'style-base $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-base
            {} $ |& $ {} (:display :inline-block)
          :examples $ []
          :schema $ quote String
        'style-error $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-error
            {} $ |& $ {}
              :background-color $ hsl 0 80 70
              :color :white
              :padding "|0 8px"
              :line-height |24px
              :border-radius |12px
              :display :inline-block
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns feather.core
          :require
            respo.core :refer $ defcomp create-element span div <>
            respo.util.format :refer $ hsl
            |feather-icons :default feather-icons
            respo.css :refer $ defstyle
            js-ffi.shared :as shared
    'feather.library-check $ %{} 'FileEntry
      :defs $ {} $ 'main!
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            assert= |red $ icon-color-text :red
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns feather.library-check
          :require $ feather.core :refer $ icon-color-text
    'feather.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :examples $ []
          :schema $ quote $ Ref (typed/State schema/Op schema/DemoStore)
        'ResolvedOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion ResolvedOp feather.schema/Op reel.typed/Control
          :examples $ []
          :schema $ quote UnionDef
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ shared/console-log! $ str |Dispatch: op
            reset! *reel $ next-reel op
            render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (calcit.js/load-console-formatter!)
            println "|Running mode:" $ if config/dev? |dev |release
            if config/dev? $ calcit.js/load-console-formatter!
            let
                storage-key $ match (get config/site :storage-key)
                  (:some lookup-value) lookup-value
                  (:none) (raise "|Feather configuration missing :storage-key")
                raw $ browser/storage-get storage-key
              match raw
                (:some value)
                  match (edn:parse value)
                    (:ok parsed)
                      dispatch! $ schema/Op :hydrate-storage $ schema/read-store parsed
                    (:err reason)
                      raise $ str "|Failed to parse Feather storage: " reason
                (:none) &unit
            render-app!
            listen-devtools! |a on-control!
            browser/add-event-listener! |beforeunload $ fn (event) (persist-storage!)
            browser/set-interval! persist-storage! $ * 60 1000
            println "|App started."
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mount-target ()
            .unwrap $ browser/query-selector |.app
          :examples $ []
          :schema $ quote $ Fn (-> browser/DomElementHost) (:features :js-ffi)
        'next-reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn next-reel (op)
            match op
              (reel.typed/Control control) (typed/apply-control updater @*reel control)
              (feather.schema/Op action)
                typed/record-op updater @*reel action (generate-id!) (shared/now-ms)
          :examples $ []
          :schema $ quote $ Fn ResolvedOp
            -> $ typed/State schema/Op schema/DemoStore
            :features :js-ffi :state
        'on-control! $ %{} 'CodeEntry
          :doc "|Applies a Reel panel or shortcut Control to *reel."
          :code $ quote $ defn on-control! (control)
            reset! *reel $ next-reel control
            render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :js-ffi :state)
        'persist-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persist-storage! ()
            let
                storage-key $ match (get config/site :storage-key)
                  (:some lookup-value) lookup-value
                  (:none) (raise "|Feather configuration missing :storage-key")
                store $ ret-reel-store @*reel
              browser/storage-set! storage-key $ format-cirru-edn $ schema/write-store store
              , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            match (js-nullish->option build-errors)
              (:none)
                do (clear-cache!)
                  reset! *reel $ reloaded-reel
                  render-app!
                  let
                      hud-fn $ js-cast hud! $ Fn String String (-> Unit)
                    hud-fn |ok~ |Ok
              (:some err)
                let
                    hud-err $ js-cast hud! $ Fn String JsObject (-> Unit)
                  hud-err |error err
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reloaded-reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reloaded-reel () (typed/refresh updater @*reel schema/store)
          :examples $ []
          :schema $ quote $ Fn
            -> $ typed/State schema/Op schema/DemoStore
            :features :state
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            with-memo-frame $ fn () $ render!
              narrow-element $ mount-target
              comp-container @*reel on-control!
              , dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'repeat! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn repeat! (duration cb)
            browser/set-timeout!
              fn () (cb)
                repeat! (* 1000 duration) cb
              * 1000 duration
            , &unit
          :examples $ []
          :schema $ quote $ Fn Number
            Fn $ -> Unit
            -> Unit
            :features :js-ffi
        'ret-reel-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ret-reel-store (r) (:store r)
          :examples $ []
          :schema $ quote $ Fn (typed/State Op Store) (-> Store) (:generics Op Store)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns feather.main
          :require
            respo.core :refer $ render! clear-cache!
            respo.ffi.browser :refer $ narrow-element
            feather.comp.container :refer $ comp-container
            feather.updater :refer $ updater
            feather.schema :as schema
            reel.util :refer $ listen-devtools!
            reel.core :refer $ reel-updater refresh-reel
            reel.schema :as reel-schema
            reel.typed :as typed
            feather.config :as config
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
            js-ffi.browser :as browser
            js-ffi.shared :as shared
            respo.memo :refer $ with-memo-frame
    'feather.schema $ %{} 'FileEntry
      :defs $ {}
        'DemoStore $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct DemoStore
            :states $ Map Tag respo.schema/StateValue
            :icon $ Option String
            :extra $ Map StoreValue StoreValue
          :examples $ []
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry
          :doc "|Dispatch Op of the Feather demo, bound to the :dispatch-op type slot. Reel controls go through on-control! instead."
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) respo.schema/StateValue
            :hydrate-storage feather.schema/DemoStore
            :exhibit String
          :examples $ []
          :schema $ quote EnumDef
        'StoreValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion StoreValue Bool Number String Tag Symbol (Option StoreValue) (List StoreValue) (Set StoreValue) (Map StoreValue StoreValue)
          :examples $ []
          :schema $ quote UnionDef
        'edn->state-value $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn edn->state-value (v)
            match v
              (:nil) None
              (:bool b) b
              (:number n) n
              (:string s) s
              (:tag t) (to-tag t)
              (:symbol s) (to-symbol s)
              (:list xs) (map xs edn->state-value)
              (:set xs)
                let
                    init $ assert-type (#{}) (Set StoreValue)
                  foldl (.to-list xs) init $ fn (acc item)
                    include acc $ edn->state-value item
              (:map m)
                let
                    init $ assert-type ({}) (Map StoreValue StoreValue)
                  foldl m init $ fn (acc pair)
                    assoc acc
                      edn->state-value $ &list:nth pair 0
                      edn->state-value $ &list:nth pair 1
          :examples $ []
          :schema $ quote $ Fn EdnValue (-> StoreValue)
        'read-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-store (raw)
            let
                data $ match (try-decode-map-as raw EdnValue)
                  (:ok edn-val)
                    match edn-val
                      (:map entries)
                        let
                            init $ {}
                          foldl entries init $ fn (acc pair)
                            assoc acc
                              edn->state-value $ &list:nth pair 0
                              edn->state-value $ &list:nth pair 1
                      _ $ raise "|Feather storage expected a map"
                  (:err _)
                    match
                      try-decode-map-as raw $ Map StoreValue StoreValue
                      (:ok m) m
                      (:err _) (raise "|Feather storage expected a map")
                states $ match (get data :states)
                  (:none) ({})
                  (:some v)
                    match
                      try-decode-map-as v $ Map Tag StoreValue
                      (:ok sm)
                        let
                            init $ {}
                          foldl sm init $ fn (acc pair)
                            assoc acc (&list:nth pair 0) (&list:nth pair 1)
                      (:err _)
                        match (try-decode-map-as v Bool)
                          (:ok b)
                            if b (raise "|Feather storage expected :states to be a map") ({})
                          (:err _)
                            match
                              try-decode-map-as v $ Option StoreValue
                              (:ok opt)
                                match opt
                                  (:none) ({})
                                  (:some _) (raise "|Feather storage expected :states to be a map")
                              (:err _) (raise "|Feather storage expected :states to be a map")
                icon $ match (get data :icon)
                  (:none) None
                  (:some v)
                    match (try-decode-map-as v String)
                      (:ok s) (Some s)
                      (:err _)
                        match (try-decode-map-as v Tag)
                          (:ok t)
                            Some $ .to-string t
                          (:err _)
                            match (try-decode-map-as v Number)
                              (:ok n)
                                Some $ str n
                              (:err _) None
              DemoStore :states states :icon icon :extra $ dissoc data :states
          :examples $ []
          :schema $ quote $ Fn Raw (-> DemoStore) (:generics Raw)
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            DemoStore :states
              {} $ :cursor $ []
              , :icon None :extra $ {}
          :examples $ []
          :schema $ quote DemoStore
        'write-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn write-store (store)
            let
                seed $ assert-type ({}) (Map respo.schema/StateValue respo.schema/StateValue)
                base $ foldl (:extra store) seed $ fn (acc pair)
                  assoc acc (&list:nth pair 0) (&list:nth pair 1)
                states-map $ foldl (:states store) seed $ fn (acc pair)
                  assoc acc (&list:nth pair 0) (&list:nth pair 1)
                data $ assoc base :states states-map
              match (:icon store)
                (:some icon)
                  if (contains? data :icon) data $ assoc data :icon icon
                (:none) data
          :examples $ []
          :schema $ quote $ Fn DemoStore
            -> $ Map respo.schema/StateValue respo.schema/StateValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns feather.schema
    'feather.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor state)
                assoc store :states $ update-states (:states store) cursor state
              (:hydrate-storage data) data
              (:exhibit icon)
                struct-with store
                  :icon $ Some icon
                  :extra $ dissoc (:extra store) :icon
          :examples $ []
          :schema $ quote $ Fn feather.schema/DemoStore feather.schema/Op String Number (-> feather.schema/DemoStore)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns feather.updater
          :require $ respo.cursor :refer $ update-states
