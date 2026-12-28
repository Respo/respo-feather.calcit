
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |feather
  :entries $ {}
    :default $ {} (:description "|库运行依赖与公开 helper 检查；画廊使用 --entry demo") (:init-fn 'feather.library-check/main!) (:reload-fn 'feather.library-check/main!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'feather.schema/Op
    :demo $ {} (:description "|完整图标画廊与 Demo 模块图") (:init-fn 'feather.main/main!) (:reload-fn 'feather.main/reload!) (:target :browser)
      :modules $ [] |respo-ui.calcit/ |reel.calcit/
      :type-slots $ {} $ :dispatch-op 'feather.schema/Op
  :files $ {}
    'feather.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                states $ bind-reel-states reel $ fn (cursor next-state)
                  fn-type $ Fn (List respo.schema/CoordKey) schema/DemoStateValue (-> schema/Op) (:features :state)
                  schema/Op :states cursor next-state
                query-slot $ use-state (>> states :search) String |
                query $ .get query-slot
                grid-scroll $ use-scroll (>> states :grid-scroll) (scroll-options)
                matched-icons $ filter-icon-names icon-names query
                selected-icon $ :icon store
              div
                {}
                  :class-name $ str-spaced css/preset css/global css/fullscreen css/column
                  :style $ {} $ :overflow :hidden
                comp-sticky-bar
                  div
                    {} $ :class-name style-toolbar
                    div
                      {} $ :class-name $ str-spaced css/row-middle css/gap8
                      comp-input query $ Some $ InputOptions :id (Some |feather-icon-search) :type (Some |search) :placeholder (Some "|Search Feather icons...") :class-name (Some style-search-box) :on-change
                        Some $ fn (text d!)
                          fn-type $ Fn String
                            Fn schema/Op $ -> Unit
                            -> Unit
                            :features :io :state
                          .set! query-slot text d!
                      span
                        {} $ :class-name style-count
                        <> $ if
                          blank? $ trim query
                          str (count icon-names) "| icons"
                          str (count matched-icons) "| of " (count icon-names) "| icons"
                    match selected-icon
                      (:some icon)
                        Some $ div
                          {} $ :class-name $ str-spaced css/row-middle style-preview
                          <> $ str "|Copied " |: icon
                          space-x 12
                          comp-i icon 28 |black
                      (:none) None
                  , grid-scroll None
                div
                  ->
                    DomProps :class-name $ Some style-scroll-area
                    .attach-behavior grid-scroll
                  if (empty? matched-icons)
                    div ({})
                      comp-empty "|No matching icons" $ Some $ EmptyOptions :description
                        Some $ str "|No Feather icon matches \"" (trim query) "|\"."
                    list-> ({})
                      map matched-icons $ fn (icon)
                        [] icon $ comp-icon-demo icon $ &= (Some icon) selected-icon
                comp-back-top grid-scroll $ Some $ ButtonOptions :class-name (Some style-back-top-pos)
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control
                  , None
          :schema $ quote $ Fn (reel.typed/State schema/Op schema/DemoStore)
            Fn reel.typed/Control (-> Unit) (:features :io :js-ffi :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-icon-demo $ %{} 'CodeEntry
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
          :schema $ quote $ Fn String Bool (-> respo.schema/Component) (:features :js-ffi)
        'css-cell $ %{} 'CodeEntry
          :code $ quote $ defstyle css-cell
            {}
              |$0 $ {} (:display :inline-flex) (:width 80) (:height 80) (:cursor :pointer) (:transition-duration |300ms)
              |$0:hover $ {} $ :background-color (hsl 0 0 96)
              |$0:active $ {} (:transition-duration |0ms)
                :background-color $ hsl 0 0 90
                :transform "|scale(1.02)"
          :schema $ quote String
        'css-icon-name $ %{} 'CodeEntry
          :code $ quote $ defstyle css-icon-name
            {} $ |$0 $ {} (:font-size 12)
              :color $ hsl 0 0 80
              :white-space :nowrap
          :schema $ quote String
        'filter-icon-names $ %{} 'CodeEntry
          :code $ quote $ defn filter-icon-names (names raw-query)
            let
                normalized $ lower-ascii $ trim raw-query
              if (blank? normalized) names $ filter names $ fn (icon) (.includes? icon normalized)
          :schema $ quote $ Fn (List String) String
            -> $ List String
        'icon-names $ %{} 'CodeEntry
          :code $ quote $ def icon-names (load-icon-names)
          :schema $ quote $ List String
        'load-icon-names $ %{} 'CodeEntry
          :code $ quote $ defn load-icon-names ()
            decode-map-as
              calcit.js/to-calcit-data $ js/Object.keys $ .-icons (js-cast feather-icons 'feather.core/FeatherIconsHost)
              List String
          :schema $ quote $ Fn
            -> $ List String
            :features :js-ffi
        'lower-ascii $ %{} 'CodeEntry
          :code $ quote $ defn lower-ascii (text)
            foldl (range 65 91) text $ fn (acc code)
              &str:replace acc (char-from-code code)
                char-from-code $ + code 32
          :schema $ quote $ Fn String (-> String)
        'style-back-top-pos $ %{} 'CodeEntry
          :code $ quote $ defstyle style-back-top-pos
            {} $ |& $ {} (:position :fixed) (:right |24px) (:bottom |24px) (:z-index 30)
          :schema $ quote String
        'style-count $ %{} 'CodeEntry
          :code $ quote $ defstyle style-count
            {} $ |& $ {} (:font-size 13)
              :color $ hsl 0 0 52
              :white-space :nowrap
          :schema $ quote String
        'style-preview $ %{} 'CodeEntry
          :code $ quote $ defstyle style-preview
            {} $ |& $ {} (:padding "|4px 12px") (:border-radius |6px)
              :background-color $ hsl 200 60 97
              :border $ str "|1px solid " $ hsl 200 70 88
          :schema $ quote String
        'style-scroll-area $ %{} 'CodeEntry
          :code $ quote $ defstyle style-scroll-area
            {} $ |& $ {} (:flex |1) (:min-height |0) (:width |100%) (:overflow :auto) (:padding |16px)
          :schema $ quote String
        'style-search-box $ %{} 'CodeEntry
          :code $ quote $ defstyle style-search-box
            {} $ |& $ {} (:width |260px) (:max-width |100%)
          :schema $ quote String
        'style-selected $ %{} 'CodeEntry
          :code $ quote $ defstyle style-selected
            {} $ |& $ {}
              :background-color $ hsl 0 0 95
              :outline $ str "|1px solid " $ hsl 200 90 89
              :z-index 999
          :schema $ quote String
        'style-toolbar $ %{} 'CodeEntry
          :code $ quote $ defstyle style-toolbar
            {} $ |& $ {} (:display :flex) (:align-items :center) (:justify-content :space-between) (:flex-wrap :wrap) (:gap |12px) (:padding "|12px 16px")
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns feather.comp.container $ :require (respo-ui.core :as ui) (respo-ui.css :as css)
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
          reel.typed :refer $ bind-reel-states
          respo.hooks :refer $ use-state use-scroll scroll-options StateSlotOps DomPropsChainOps Scrollable
          respo.schema :refer $ DomProps
          respo-ui.comp :refer $ comp-back-top comp-empty comp-input comp-sticky-bar
          respo-ui.schema :refer $ ButtonOptions EmptyOptions InputOptions
    'feather.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:title |Calcit) (:icon |http://cdn.tiye.me/logo/mvc-works.png) (:storage-key |respo-feather)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns feather.config
    'feather.core $ %{} 'FileEntry
      :defs $ {}
        'FeatherIconHost $ %{} 'CodeEntry
          :code $ quote $ deftrait FeatherIconHost
            .to-svg $ Fn feather.core/FeatherIconHost JsObject $ -> String
          :ffi $ {} (:backend :js) (:kind :external-object)
            :names $ {} $ :to-svg |toSvg
          :schema $ quote Trait
        'FeatherIconsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait FeatherIconsHost (:icons 'JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'IconColorScalar $ %{} 'CodeEntry
          :code $ quote $ defunion IconColorScalar String Tag Number Bool Symbol
          :schema $ quote UnionDef
        'IconName $ %{} 'CodeEntry
          :code $ quote $ defunion IconName Tag String
          :schema $ quote UnionDef
        'IconOptionValue $ %{} 'CodeEntry
          :code $ quote $ defunion IconOptionValue Bool Number String Tag (Option String) (List IconOptionValue) (Set IconOptionValue) (Map Tag IconOptionValue)
          :schema $ quote UnionDef
        'IconOptions $ %{} 'CodeEntry
          :doc "|Typed options for comp-icon: :size (px), :color, :class-name, and :style."
          :code $ quote $ defstruct IconOptions
            :size $ Option Number
            :color $ Option IconColorScalar
            :class-name $ Option String
            :style $ Option $ Map respo.schema/StyleKey respo.schema/CssEntryValue
          :schema $ quote StructDef
        'IconOptionsInput $ %{} 'CodeEntry
          :doc "|Accepted options input for comp-icon: IconOptions struct (preferred), Option<IconOptions>, or legacy Map with keys :size/:color/:class-name/:style."
          :code $ quote $ defunion IconOptionsInput IconOptions (Option IconOptions) (Map Tag IconOptionValue)
          :schema $ quote UnionDef
        'comp-i $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-i (icon size color)
            comp-icon icon
              {} (:size size) (:color color)
              , nil
          :schema $ quote $ Fn IconName IconOptionValue IconOptionValue (-> respo.schema/Component) (:features :js-ffi)
        'comp-icon $ %{} 'CodeEntry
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
            %{} 'TestEntry (:expect-trap "|[Feather/comp-icon] unsupported option key(s):") (:name |rejects-legacy-flat-style-keys)
              :code $ quote $ decode-options
                Some $ {} (:font-size 18) (:cursor :pointer)
              :tags $ #{} :regression :unit
        'icon-color-text $ %{} 'CodeEntry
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
            %{} 'TestEntry
              :expect-trap "|[Feather/comp-icon] expected color to be a text scalar"
              :name |rejects-collections
              :code $ quote $ icon-color-text ({})
              :tags $ #{} :regression :unit
            %{} 'TestEntry
              :expect-trap "|[Feather/comp-icon] expected color to be a text scalar"
              :name |rejects-list-color
              :code $ quote $ icon-color-text ([])
              :tags $ #{} :regression :unit
            %{} 'TestEntry
              :expect-trap "|[Feather/comp-icon] expected color to be a text scalar"
              :name |rejects-set-color
              :code $ quote $ icon-color-text (#{})
              :tags $ #{} :regression :unit
        'non-false-option $ %{} 'CodeEntry
          :code $ quote $ defn non-false-option (opt)
            match opt
              (:none) None
              (:some raw)
                if (nil? raw) None $ match
                  try-decode-map-as raw $ quote Bool
                  (:ok b)
                    if b (Some raw) None
                  (:err _) (Some raw)
          :schema $ quote $ Fn (Option T)
            -> $ Option T
            :generics T
            :open :decode
        'style-base $ %{} 'CodeEntry
          :code $ quote $ defstyle style-base
            {} $ |& $ {} (:display :inline-block)
          :schema $ quote String
        'style-error $ %{} 'CodeEntry
          :code $ quote $ defstyle style-error
            {} $ |& $ {}
              :background-color $ hsl 0 80 70
              :color :white
              :padding "|0 8px"
              :line-height |24px
              :border-radius |12px
              :display :inline-block
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns feather.core $ :require
          respo.core :refer $ defcomp create-element span div <>
          respo.util.format :refer $ hsl
          |feather-icons :default feather-icons
          respo.css :refer $ defstyle
          js-ffi.shared :as shared
    'feather.library-check $ %{} 'FileEntry
      :defs $ {} $ 'main!
        %{} 'CodeEntry
          :code $ quote $ defn main! ()
            assert= |red $ icon-color-text :red
            , &unit
          :schema $ quote $ Fn (-> Unit)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns feather.library-check $ :require
          feather.core :refer $ icon-color-text
    'feather.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :schema $ quote $ Ref (typed/State schema/Op schema/DemoStore)
        'ResolvedOp $ %{} 'CodeEntry
          :code $ quote $ defunion ResolvedOp feather.schema/Op reel.typed/Control
          :schema $ quote UnionDef
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ shared/console-log! $ str |Dispatch: op
            reset! *reel $ next-reel op
            render-app!
            , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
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
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target ()
            .unwrap $ browser/query-selector |.app
          :schema $ quote $ Fn (-> browser/DomElementHost) (:features :js-ffi)
        'next-reel $ %{} 'CodeEntry
          :code $ quote $ defn next-reel (op)
            match op
              (reel.typed/Control control) (typed/apply-control updater @*reel control)
              (feather.schema/Op action)
                typed/record-op updater @*reel action (generate-id!) (shared/now-ms)
          :schema $ quote $ Fn ResolvedOp
            -> $ typed/State schema/Op schema/DemoStore
            :features :js-ffi :state
        'on-control! $ %{} 'CodeEntry
          :doc "|Applies a Reel panel or shortcut Control to *reel."
          :code $ quote $ defn on-control! (control)
            reset! *reel $ next-reel control
            render-app!
            , &unit
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :js-ffi :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            let
                storage-key $ match (get config/site :storage-key)
                  (:some lookup-value) lookup-value
                  (:none) (raise "|Feather configuration missing :storage-key")
                store $ ret-reel-store @*reel
              browser/storage-set! storage-key $ format-cirru-edn $ schema/write-store store
              , &unit
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry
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
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reloaded-reel $ %{} 'CodeEntry
          :code $ quote $ defn reloaded-reel () (typed/refresh updater @*reel schema/store)
          :schema $ quote $ Fn
            -> $ typed/State schema/Op schema/DemoStore
            :features :state
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            with-memo-frame $ fn () $ render!
              narrow-element $ mount-target
              comp-container @*reel on-control!
              , dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'repeat! $ %{} 'CodeEntry
          :code $ quote $ defn repeat! (duration cb)
            browser/set-timeout!
              fn () (cb)
                repeat! (* 1000 duration) cb
              * 1000 duration
            , &unit
          :schema $ quote $ Fn Number
            Fn $ -> Unit
            -> Unit
            :features :js-ffi
        'ret-reel-store $ %{} 'CodeEntry
          :code $ quote $ defn ret-reel-store (r) (:store r)
          :schema $ quote $ Fn (typed/State Op Store) (-> Store) (:generics Op Store)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns feather.main $ :require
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
        'DemoStateValue $ %{} 'CodeEntry
          :code $ quote $ defunion DemoStateValue Bool Number String Tag Symbol ScrollFlags (Option DemoStateValue) (List DemoStateValue) (Set DemoStateValue) (Map DemoStateValue DemoStateValue)
          :schema $ quote UnionDef
        'DemoStore $ %{} 'CodeEntry
          :code $ quote $ defstruct DemoStore
            :states $ Map Tag DemoStateValue
            :icon $ Option String
            :extra $ Map StoreValue StoreValue
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry
          :doc "|Dispatch Op of the Feather demo, bound to the :dispatch-op type slot. Reel controls go through on-control! instead."
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) feather.schema/DemoStateValue
            :hydrate-storage feather.schema/DemoStore
            :exhibit String
          :schema $ quote EnumDef
        'StoreValue $ %{} 'CodeEntry
          :code $ quote $ defunion StoreValue Bool Number String Tag Symbol (Option StoreValue) (List StoreValue) (Set StoreValue) (Map StoreValue StoreValue)
          :schema $ quote UnionDef
        'edn->state-value $ %{} 'CodeEntry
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
          :schema $ quote $ Fn EdnValue (-> StoreValue)
        'read-store $ %{} 'CodeEntry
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
                empty-states $ assert-type ({}) (Map Tag DemoStateValue)
                states $ match (get data :states)
                  (:none) empty-states
                  (:some v)
                    match
                      try-decode-map-as v $ Map Tag DemoStateValue
                      (:ok sm) sm
                      (:err _)
                        match (try-decode-map-as v Bool)
                          (:ok b)
                            if b (raise "|Feather storage expected :states to be a map") empty-states
                          (:err _)
                            match
                              try-decode-map-as v $ Option StoreValue
                              (:ok opt)
                                match opt
                                  (:none) empty-states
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
          :schema $ quote $ Fn Raw (-> DemoStore) (:generics Raw)
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            DemoStore :states
              assert-type
                {} $ :cursor $ []
                Map Tag DemoStateValue
              , :icon None :extra $ {}
          :schema $ quote DemoStore
        'write-store $ %{} 'CodeEntry
          :code $ quote $ defn write-store (store)
            let
                seed $ assert-type ({}) (Map respo.schema/StateValue respo.schema/StateValue)
                base $ foldl (:extra store) seed $ fn (acc pair)
                  assoc acc (&list:nth pair 0) (&list:nth pair 1)
                states-map $ foldl (:states store) seed $ fn (acc pair)
                  assoc acc (&list:nth pair 0)
                    &state-plain $ &list:nth pair 1
                data $ assoc base :states states-map
              match (:icon store)
                (:some icon)
                  if (contains? data :icon) data $ assoc data :icon icon
                (:none) data
          :schema $ quote $ Fn DemoStore
            -> $ Map respo.schema/StateValue respo.schema/StateValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns feather.schema $ :require
          respo.core :refer $ &state-plain
          respo.hooks :refer $ ScrollFlags
    'feather.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor state)
                match
                  try-decode-map-as
                    update-state-tree (:states store) cursor state
                    Map Tag schema/DemoStateValue
                  (:ok next-states) (assoc store :states next-states)
                  (:err err) (raise err)
              (:hydrate-storage data) data
              (:exhibit icon)
                struct-with store
                  :icon $ Some icon
                  :extra $ dissoc (:extra store) :icon
          :schema $ quote $ Fn schema/DemoStore schema/Op String Number (-> schema/DemoStore)
          :tests $ [] $ %{} 'TestEntry (:name |updates-hook-states-and-persists)
            :code $ quote $ let
                s1 $ updater schema/store
                  schema/Op :states ([] :search) |arrow
                  , |op-1 1
                s2 $ updater s1
                  schema/Op :states ([] :grid-scroll :scroll-flags) (respo.hooks/ScrollFlags :scrolled? true :near-bottom? false)
                  , |op-2 2
                edn-str $ format-cirru-edn $ schema/write-store s2
                restored $ match (edn:parse edn-str)
                  (:ok parsed) (schema/read-store parsed)
                  (:err reason) (raise reason)
                search-slot $ respo.hooks/use-state
                  respo.core/>> (:states restored) :search
                  , String |
                scroll-hook $ respo.hooks/use-scroll
                  respo.core/>> (:states restored) :grid-scroll
                  respo.hooks/scroll-options
              assert= |arrow $ .get search-slot
              assert= true $ .scrolled? scroll-hook
      :ns $ %{} 'NsEntry $ :code
        quote $ ns feather.updater $ :require
          respo.cursor :refer $ update-state-tree
          feather.schema :as schema
          respo.hooks :refer $ StateSlotOps Scrollable
