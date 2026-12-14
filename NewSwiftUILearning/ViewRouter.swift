//
//  ViewRouter.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/11/23.
//

import SwiftUI

/// ViewRouter.
///
/// A simple attempt at gettng programmatic navigation.  Each case on here can be
/// referenced to create the view it represents.
///
/// - SeeAlso: [How to persist navigation state in SwiftUI](https://tanaschita.com/swiftui-navigation-persist-state)
enum ViewRouter: String, CaseIterable, Hashable, Codable {
    case alert = "Alert (15)"
    case angularGradient = "AngularGradient (13)"
    case animationBasics = "Animation Basics (17)"
    case animimatableMacro = "Animatable Macro (26)"
    case animatableProtocol = "AnimatableProtocol (13)"
    case anyLayout = "AnyLayout (16)"
    case anyShapeExample = "AnyShapeExample (16)"
    case appearsActive = "appearsActive (15)"
    case arrangementView = "ArrangementView (27.1)"
    case asyncImage = "AsyncImage (15)"
    case asyncStreamsObservable = "AsyncStreams Observable (13)"
    case backgroundTask = "BGTaskScheduler (13)"
    case bindingExtension = "Binding Extension (13)"
    case blendModes = "Blend Modes (13)"
    case buttonBorderShape = "ButtonBorderShape (15)"
    case buttonRoles = "Button roles (26)"
    case canvas = "Canvas (15)"
    case capsule = "Capsule (13)"
    case chartsProgressView = "Charts Progress View (16)"
    case circle = "Circle (13)"
    case color = "Color (13)"
    case colorPicker = "ColorPicker (14)"
    case concentricCornerRadii = "ConcentricCornerRadii (27)"
    case concentricRectangle = "ConcentricRectangle (26)"
    case containerRelativeFrames = "ContainerRelativeFrames (17)"
    case containerRelativeShape = "ContainerRelativeShape (14)"
    case contentMarginGuide = "ContentMargins(for:) Guide (27.1)"
    case contentMargins = "ContentMargins (17)"
    case contentUnavailable = "ContentUnavailableView (17)"
    case controls = "Controls (18)"
    case controlGroup = "ControlGroup (15)"
    case customContainer = "Custom Container View (18)"
    case datePicker = "DatePicker (13)"
    case deferGesture = "Defer Gesture (16)"
    case deviceHinge = "DeviceHinge (27.1)"
    case disclosureGroup = "DisclosureGroup (14)"
    case divider = "Divider (13)"
    case dragAndDrop = "Drag and Drop (16)"
    case entryMacro = "Entry Macro (18)"
    case environment = "Environment (17)"
    case fixedSizeView = "FixedSizeView (13)" // 13 was filled in by Xcode.  Probably not accurate.
    case fixedWidthIcon = "Fixed Width Icon (26)"
    case groupBox = "GroupBox (14)"
    case editButton = "EditButton (13)"
    case ellipse = "Ellipse (13)"
    case ellipticalGradient = "EllipticalGradient (15)"
    case equatableView = "EquatableView (13)"
    case firstAppear = "First Appear (15)"
    case forEach = "ForEach (13)"
    case form = "Form (13)"
    case foundationModels = "FoundationModels (26)"
    case functionPlotting = "Function Plotting (18)"
    case geometryReader = "GeometryReader (13)"
    case grid = "Grid (16)"
    case gridRow = "GridRow (16)"
    case group = "Group (13)"
    case guage = "Guage (16)"
    case hapticFeedback = "Haptic Feedback (17)"
    case heroAnimation = "Hero Animation (18)"
    case httpTypes = "HTTPTypes (13)"
    case imageRenderer = "ImageRenderer (16)"
    case inAppWebBrowser = "In App Web (26)"
    case inspector = "Inspector (17)"
    case interactiveScrollTarget = "Interactive Scrolling Frame (17)"
    case itemBasedAlert = "Item-Based Alert"
    case itemBasedSheet = "Item-Based Sheet (26)"
    case keychain = "Keychain (2)"
    case keyFrameAnimator = "KeyFrameAnimator (17)"
    case label = "Label (14)"
    case labeledContent = "LabeledContent (16)"
    case lazyHGrid = "LazyHGrid (14)"
    case lazyHStack = "LazyHStackExample (14)"
    case lazyVGrid = "LazyVGrid (14)"
    case lazyVStack = "LazyVStack (14)"
    case linearGradient = "LinearGradient (13)"
    case link = "Link (14)"
    case liquidGlass = "Liquid Glass (26)"
    case list = "List (13)"
    case listSectionMargin = "List Section Margin (26)"
    case locationManager = "Location (2)"
    case keyboardExamples = "Keyboard (17ish)"
    case markdown = "Markdown (15)"
    case masking = "Mask (15)"
    case material = "Materials"
    case measurements = "Measurement (10)"
    case menu = "Menu (14)"
    case meshGradient = "MeshGradient (18)"
    case multiDatePicker = "MultiDatePicker (16)"
    case navigationSplitView = "NavigationSplitView (16)"
    case navigationSubTitle = "Navigation Subtitle (26)"
    case navigationStack = "NavigationStack (16)"
    case navigationTransition = "NavigationTransition (27)"
    case notification = "Notification (18)" // 18 because of the concurrency variants
    case navigationView = "NavigationViewExample (13) deprecated"
    case newLocationManager = "NewLocationManagerExample (17)"
    case networkPathMonitor = "Network Path Monitor (17)"
    case observation = "Observation Framework (17)"
    case offsetShape = "OffsetShape (13)"
    case outlineGroup = "OutlineGroup (14)"
    case ownership = "UniqueBox, Ref, MutableRef (27)"
    case pasteButton = "PasteButton (16)"
    case path = "Path (13)"
    case phaseAnimator = "PhaseAnimator (17)"
    case picker = "Picker (13)"
    case playground = "Playground (all)"
    case presentation = "Presentation (16)"
    case presentationStyle = "Presentation (18)"
    case previewableState = "Previews (18)"
    case progressView = "ProgressView (14)"
    case prominentTab = "Prominent Tab (27)"
    case radialGradient = "RadialGradient (13)"
    case renameButton = "RenameButton (16)"
    case requestReview = "Request Review (16)"
    case reservedRegions = "ReservedRegions (27.1)"
    case resultBuilder = "Result Builder"
    case richText = "Rich Text edtior (26)"
    case rotatedShape = "RotatedShape (13)"
    case roundedRectangle = "RoundedRectangle (13)"
    case safeArea = "Safe Area (13)"
    case scaledShape = "ScaledShape (13)"
    case scenePadding = "Scene Padding (15)"
    case sceneStorage = "SceneStorage (14)"
    case scrollEdgeEffect = "Scroll Edge Effect (26)"
    case scrollPosition = "ScrollPosition (18)"
    case scrollingWithAnchor = "Scrolling With Anchor (18)"
    case scrollViewIndicators = "Scroll indicators (16)"
    case scrollViewKeyboard = "Scroll dismiss (16)"
    case scrollViewReader = "ScrollViewReader (14)"
    case scrollViewVisibility = "ScrollView Visibility (18)"
    case section = "Section (13)"
    case sectionIndexLabel = "Section Index Label (26)"
    case secureField = "SecureField (13)"
    case sfSymbolColor = "SF Symbol Colors (16)"
    case sfSymbols = "SF Symbols (17/26)"
    case shareLink = "ShareLink (16)"
    case sheetPlacement = "Sheet Placement (27)"
    case sizeToFitSheet = "Size to Fit Sheet (16)"
    case slider = "Slider (13)"
    case spriteKit = "SpriteKit (8)" // Unsure about the version!
    case stepper = "Stepper (13)"
    case stretchyView = "Stretchy View (17)"
    case swiftAlgorithms = "Swift Algorithms (13)"
    case swiftCollections = "Swift Collections (13)"
    case swiftNumerics = "Swift Numerics (13)"
    case swipeActionsContainer = "Swipe Actions Container (27)"
    case subscriptionView = "SubscriptionView (13)"
    case table = "Table (16)"
    case tabSection = "TabSection (18)"
    case tabView = "TabView (13)"
    case tabView18 = "TabView (18)"
    case tabViewAccessory = "TabView Accessory (26)"
    case tabViewMinimize = "TabView Minimize (26)"
    case tappedLocation = "Tapped Location (16)"
    case taskModifier = "Task Modifier (15)"
    case textEditor = "TextEditor (14)"
    case textField = "TextField (13)"
    case textRenderer = "TextRenderer (17)"
    case textSelection = "Text selection/subviewsOf (18)"
    case timelineView = "TimelineView (15)"
    case toggle = "Toggle (13)"
    case toolBar = "ToolBar (14/27)"
    case toolbarSpacer = "Toolbar Spacer (26)"
    case transformedShape = "TransformedShape (13)"
    case triggerPattern = "Trigger"
    case typedThrows = "Typed Throws"
    case undoManager = "UndoManager (13)"
    case viewGrouping = "View grouping (17)"
    case visualEffect = "visualEffect (17)"
    case weatherKit = "WeatherKit (16)"
    case webView = "WebView (18.4)"
    case zoomNavigationTransition = "Zoom Navigation Transition (18)"

    /// Name to use when all these are displayed in a list in the interface.
    var name: String {
        rawValue.capitalized
    }

    /// The number of the OS this example applies to or 1000.0 if it could not be determined.
    var version: Double {
        let pattern = "[0-9]+(\\.[0-9]+)?"

        if let match = rawValue.range(of: pattern, options: .regularExpression),
            let number = Double(rawValue[match])
        {
            return number
        }

        return 1000.0
    }

    /// The associated view that the enum value represents.
    @ViewBuilder
    var view: some View {
        switch self {
        case .alert:
            BindingExtensions()
        case .angularGradient:
            AngularGradientExample()
        case .animationBasics:
            AnimationBasicsExample()
        case .animimatableMacro:
            if #available(iOS 26, *) {
                AnimatableMacroExample()
            } else {
                FutureFeatureView()
            }
        case .animatableProtocol:
            AnimatableProtocolExample()
        case .anyLayout:
            AnyLayoutExample()
        case .anyShapeExample:
            AnyShapeExample()
        case .appearsActive:
            AppearsActiveExample()
        case .arrangementView:
            if #available(iOS 27.1, *) {
                ArrangementViewSample()
            } else {
                FutureFeatureView()
            }
        case .asyncImage:
            AsyncImageExample()
        case .asyncStreamsObservable:
            AsyncStreamsObservable()
        case .backgroundTask:
            BackgroundTaskExample()
        case .bindingExtension:
            BindingExtensions()
        case .blendModes:
            BlendModeExamples()
        case .buttonBorderShape:
            ButtonBorderShapeExample()
        case .buttonRoles:
            if #available(iOS 26, *) {
                ButtonRoleExample()
            } else {
                FutureFeatureView()
            }
        case .canvas:
            CanvasExample()
        case .capsule:
            CapsuleExample()
        case .chartsProgressView:
            PieChartProgressExampleView()
        case .circle:
            CircleExample()
        case .concentricCornerRadii:
            if #available(iOS 27, *) {
                ConcentricCornerRadiiExample()
            } else {
                FutureFeatureView()
            }
        case .concentricRectangle:
            if #available(iOS 26, *) {
                ConcentricRectangleExample()
            } else {
                FutureFeatureView()
            }
        case .containerRelativeFrames:
            ContainerRelativeFramesExample()
        case .containerRelativeShape:
            ContainerRelativeShapeExample()
        case .color:
            ColorExample()
        case .colorPicker:
            ColorPickerExample()
        case .contentMarginGuide:
            if #available(iOS 27.1, *) {
                ContentMarginGuideExample()
            } else {
                FutureFeatureView()
            }
        case .contentMargins:
            ContentMarginsExample()
        case .contentUnavailable:
            ContentUnavailableViewExample()
        case .controlGroup:
            ControlGroupExample()
        case .controls:
            ControlExample()
        case .customContainer:
            CustomeContainerView()
        case .datePicker:
            DatePickerExample()
        case .deferGesture:
            DeferSystemGestures()
        case .deviceHinge:
            if #available(iOS 27.1, *) {
                DeviceHingeExample()
            } else {
                FutureFeatureView()
            }
        case .disclosureGroup:
            DisclosureGroupExample()
        case .divider:
            DividerExample()
        case .dragAndDrop:
            DragAndDropExample()
        case .entryMacro:
            EntryMacroView()
        case .environment:
            EnvironmentExample()
        case .fixedSizeView:
            FixedSizeViews()
        case .fixedWidthIcon:
            if #available(iOS 26, *) {
                FixedWidthLabelIconExample()
            } else {
                FutureFeatureView()
            }
        case .groupBox:
            GroupBoxExampleView()
        case .editButton:
            EditButtonExample()
        case .ellipse, .ellipticalGradient:
            EllipseExample()
        case .equatableView:
            EquatableViewExample()
        case .firstAppear:
            FirstAppearExample()
        case .forEach:
            ForEachExample()
        case .form:
            FormExample()
        case .foundationModels:
            if #available(iOS 26, *) {
                FoundationModelsExample()
            } else {
                FutureFeatureView()
            }
        case .functionPlotting:
            FunctionPlottingExample()
        case .geometryReader:
            GeometryReaderExample()
        case .grid, .gridRow:
            GridViewExample()
        case .guage:
            GuageExample()
        case .group:
            GroupExample()
        case .hapticFeedback:
            HapticFeedbackExample()
        case .heroAnimation:
            HeroAnimationView()
        case .httpTypes:
            HTTPTypesExample()
        case .inspector:
            InspectorExample()
        case .imageRenderer:
            ImageRendererExample()
        case .inAppWebBrowser:
            if #available(iOS 26.0, *) {
                InAppBrowserExample()
            } else {
                FutureFeatureView()
            }
        case .keychain:
            KeychainExample()
        case .keyFrameAnimator:
            KeyframeAnimatorExample()
        case .label:
            LabelExample()
        case .labeledContent:
            LabeledContentExample()
        case .lazyHGrid:
            LazyHGridExample()
        case .lazyHStack:
            LazyHStackExample()
        case .lazyVGrid:
            LazyVGridExample()
        case .lazyVStack:
            LazyVStackExample()
        case .linearGradient:
            LinearGradientExample()
        case .link:
            LinkExample()
        case .liquidGlass:
            if #available(iOS 26.0, *) {
                LiquidGlassExample()
            } else {
                FutureFeatureView()
            }
        case .list:
            ListExample()
        case .listSectionMargin:
            if #available(iOS 26.0, *) {
                ListSectionMarginExample()
            } else {
                FutureFeatureView()
            }
        case .locationManager:
            LocationManagerExample()
        case .keyboardExamples:
            KeyboardExample()
        case .markdown:
            MarkdownExample()
        case .masking:
            MaskingExample()
        case .material:
            MaterialExample()
        case .measurements:
            MeasurementExamples()
        case .menu:
            ControlGroupExample()
        case .meshGradient:
            MeshGradientExample()
        case .multiDatePicker:
            MultiDatePickerExample()
        case .navigationSplitView:
            NavigationSplitViewExample()
        case .navigationSubTitle:
            if #available(iOS 26.0, *) {
                NavigationSubtitleExample()
            } else {
                FutureFeatureView()
            }
        case .navigationStack:
            NavigationStackExample()
        case .navigationTransition:
            if #available(iOS 27, *) {
                NavigationTransitionSample()
            } else {
                FutureFeatureView()
            }
        case .navigationView:
            NavigationViewExample()
        case .notification:
            ScheduledNotificationsExamples()
        case .newLocationManager:
            NewLocationManagerExample()
        case .networkPathMonitor:
            NetworkPathMonitorExample()
        case .observation:
            LibraryView()
        case .offsetShape:
            OffsetShapeExample()
        case .outlineGroup:
            OutlineGroupExample()
        case .ownership:
            if #available(iOS 27, *) {
                OwnershipExample()
            } else {
                FutureFeatureView()
            }
        case .pasteButton:
            PasteButtonExample()
        case .path:
            PathExample()
        case .phaseAnimator:
            PhaseAnimatorExample()
        case .picker:
            PickerExample()
        case .playground:
            PlaygoundView()
        case .presentation:
            PresentationExample()
        case .presentationStyle:
            PresentationStylingExample()
        case .previewableState:
            PreviewStateExample()
        case .progressView:
            ProgressViewExample()
        case .prominentTab:
            if #available(iOS 27, *) {
                ProminentTabExample()
            } else {
                FutureFeatureView()
            }
        case .radialGradient:
            RadialGradientExample()
        case .renameButton:
            RenameButtonExample()
        case .requestReview:
            RequestReviewExample()
        case .reservedRegions:
            if #available(iOS 27.1, *) {
                ReservedRegionsExample()
            } else {
                FutureFeatureView()
            }
        case .resultBuilder:
            ResultBuilderExample()
        case .richText:
            if #available(iOS 26, *) {
                RichTextExample()
            } else {
                FutureFeatureView()
            }
        case .rotatedShape:
            RotatedShapeExample()
        case .roundedRectangle:
            RoundedRectangleExample()
        case .safeArea:
            SafeAreaExample()
        case .scaledShape:
            ScaledShapeExample()
        case .scenePadding:
            ScenePaddingExample()
        case .sceneStorage:
            SceneStorageExample()
        case .scrollEdgeEffect:
            if #available(iOS 26.0, *) {
                ScrollEdgeEffectStyleExample()
            } else {
                FutureFeatureView()
            }
        case .scrollPosition:
            if #available(iOS 18, *) {
                ScrollPositionExampleView()
            } else {
                FutureFeatureView()
            }
        case .scrollingWithAnchor:
            ScrollingWithAnchorExample()
        case .interactiveScrollTarget:
            InteractiveContainerRelativeFrameExample()
        case .itemBasedAlert:
            ItemBasedAlertExample()
        case .itemBasedSheet:
            if #available(iOS 26, *) {
                ItemBasedSheetExample()
            } else {
                FutureFeatureView()
            }
        case .scrollViewIndicators:
            ScrollViewIndicatorsExample()
        case .scrollViewKeyboard:
            ScrollDismissesKeyboardExample()
        case .scrollViewReader:
            ScrollViewReaderExample()
        case .scrollViewVisibility:
            ScrollViewVisibility()
        case .section:
            SectionExample()
        case .sectionIndexLabel:
            if #available(iOS 26, *) {
                SectionIndexLabelsExample()
            } else {
                FutureFeatureView()
            }
        case .secureField:
            SecureFieldExample()
        case .sfSymbolColor:
            SFSymbolColor()
        case .sfSymbols:
            SFSymbolsExample()
        case .shareLink:
            ShareLinkExample()
        case .sheetPlacement:
            if #available(iOS 27, *) {
                SheetPlacementExample()
            } else {
                FutureFeatureView()
            }
        case .sizeToFitSheet:
            SizeToFitSheetExample()
        case .slider:
            SliderExample()
        case .spriteKit:
            SnowSceneView()
        case .stepper:
            StepperExample()
        case .stretchyView:
            StretchyViewExample()
        case .swiftAlgorithms:
            SwiftAlgorithmsExample()
        case .swiftCollections:
            SwiftCollectionsExample()
        case .swiftNumerics:
            SwiftNumericsExample()
        case .swipeActionsContainer:
            if #available(iOS 27, *) {
                SwipeActionsContainerExample()
            } else {
                FutureFeatureView()
            }
        case .subscriptionView:
            Text("Same as .onReceive() view modifier")
        case .table:
            TableExample()
        case .tabSection, .tabView:
            TabViewExample()
        case .tabView18:
            if #available(iOS 18, *) {
                TabView18Example()
            } else {
                FutureFeatureView()
            }
        case .tabViewAccessory:
            if #available(iOS 26.0, *) {
                TabViewAccessoryExample()
            } else {
                FutureFeatureView()
            }
        case .tabViewMinimize:
            if #available(iOS 26.0, *) {
                TabViewMinimizeExample()
            } else {
                FutureFeatureView()
            }
        case .tappedLocation:
            TapLocationExample()
        case .taskModifier:
            TaskModifierExample()
        case .textEditor:
            TextEditorExample()
        case .textField:
            TextFieldExample()
        case .textRenderer:
            TextRendererExample()
        case .textSelection:
            if #available(iOS 18, *) {
                TextSelectionExample()
            } else {
                FutureFeatureView()
            }
        case .timelineView:
            TimelineViewExample()
        case .toggle:
            ToggleExample()
        case .toolBar:
            if #available(iOS 27.0, *) {
                ToolBarExample()
            } else {
                FutureFeatureView()
            }
        case .toolbarSpacer:
            if #available(iOS 26.0, *) {
                ToolbarSpacerExample()
            } else {
                FutureFeatureView()
            }
        case .transformedShape:
            TransformedShapeExample()
        case .triggerPattern:
            TriggerPatternExample()
        case .typedThrows:
            TypedThrowsView()
        case .undoManager:
            UndoManagerExample()
        case .viewGrouping:
            ViewGroupingExample()
        case .visualEffect:
            VisualEffectExample()
        case .weatherKit:
            WeatherKitExample()
        case .webView:
            if #available(iOS 26.0, *) {
                WebViewExample()
            } else {
                FutureFeatureView()
            }
        case .zoomNavigationTransition:
            ZoomNavigationTransitionExample()
        }
    }
}

extension ViewRouter: Comparable {
    nonisolated static func < (lhs: ViewRouter, rhs: ViewRouter) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

extension ViewRouter: Identifiable {
    /// To make this unique so it is easier to use in List.
    nonisolated var id: Self {
        self
    }
}
