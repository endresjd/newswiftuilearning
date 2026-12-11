//
//  ContentView.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/11/23.
//

import MacpluginsMacros
import SwiftUI
import os

/// Top-level container for the view that shows a list of all views that are defined in the
/// router enum.
///
/// 1. This shows how to use what I call a view router that **does not** require wrapping to `AnyView` but
/// instead uses a `ViewBuilder` to achieve its results.
/// 2. Wraps that list with a searchable field
/// 3. Uses `NavigationStack` for navigation using `.navigationDestination` with the router's enum value.
/// 4. Shows how to run a `Task` before the view first loads.
///
/// - Requires: iOS 16
/// - Seealso: [How to add a search bar to filter your data](https://www.hackingwithswift.com/quick-start/swiftui/how-to-add-a-search-bar-to-filter-your-data)
/// - Seealso: [How to use programmatic navigation in SwiftUI](https://www.hackingwithswift.com/quick-start/swiftui/how-to-use-programmatic-navigation-in-swiftui)
@OSLogger
struct ContentView: View {
    /// Selected router view.
    ///
    /// Holds the selected navigation item that we use to provide the destination
    /// view we will route to.  This is nil by default to indicate there is no routing needed.
    @State private var selection: ViewRouter? = nil

    /// Holds the typed in search term that will be used to filter the views in the
    /// on-screen list.
    @State private var searchTerm = ""

    /// The order in which the views are listed, stored per scene.
    @SceneStorage("viewSortOrder") private var sortOrder = ViewSortOrder.version

    /// State of navigation when using a NavigationStack.
    ///
    /// - Important: WHAT THE FUCK?  IF THIS IS ENVIRONMENT THEN THE COMPILER CAN'T FUCKING FIND IT?
    @State private var pathStore = PathStore()

    /// Location manager for example.
    ///
    /// Some of the examples in the router require location information.  This is used
    /// here, the top level, to request authorization for the whole app.
    private let locationManager = LocationManager()

    /// Returns a list of views that will show in the list based on the value of `searchTerm`.
    private var searchResults: [ViewRouter] {
        guard !searchTerm.isEmpty else {
            return sortOrder.sorted(ViewRouter.allCases)
        }

        let results = ViewRouter.allCases.filter { router in
            router.name.lowercased().contains(searchTerm.lowercased())
        }

        return sortOrder.sorted(results)
    }

    /// Contents for a navigation view that isn't selection based.
    var contents: some View {
        List(searchResults) { view in
            NavigationLink(view.rawValue, value: view)
        }
        .searchable(text: $searchTerm)
        .navigationDestination(for: ViewRouter.self) { selectedView in
            selectedView
                .view
                .navigationTitle(selectedView.name)
        }
        .navigationTitle("Views")
        .task {
            locationManager.requestWhenInUseAuthorization()
        }
        .onAppear {
            // Read the saved navigation route from defaults and set the navigation path
            if let data = UserDefaults.standard.data(forKey: "savedNavigation"),
                let decodedPath = try? JSONDecoder().decode(ViewRouter.self, from: data)
            {
                logger.debug("Restored navigation path")

                selection = decodedPath
            }
        }
        .onDisappear {
            // Save the navigation path to user defaults
            if let encodedPath = try? JSONEncoder().encode(selection) {
                UserDefaults.standard.set(encodedPath, forKey: "savedNavigation")

                logger.debug("Saved navigation path")
            }
        }
    }

    /// Split view where detail is determined by selection.
    @ViewBuilder
    var selectionBody: some View {
        // A selection based split view
        NavigationSplitView {
            // List needs the selection for the next column.  The
            // rows are the names of the views.  If this is adaptive
            // and these are navigation links, we get the same value in the
            // detail column
            List(searchResults, selection: $selection) { view in
                Text(view.name)
            }
            .toolbar {
                ViewSortOrderMenu(sortOrder: $sortOrder)
            }
            .navigationTitle("Views")
        } detail: {
            if let selection {
                selection
                    .view
                    .navigationTitle(selection.name)
            } else {
                ContentUnavailableView("Use sidebar navigation", systemImage: "sidebar.left")
            }
        }
        .searchable(text: $searchTerm, placement: .sidebar, prompt: "Find an example")
        .task {
            locationManager.requestWhenInUseAuthorization()
        }
        .onAppear {
            // Read the saved navigation route from defaults and set the navigation path
            if let data = UserDefaults.standard.data(forKey: "savedNavigation"),
                let decodedPath = try? JSONDecoder().decode(ViewRouter.self, from: data)
            {
                logger.debug("Restored navigation path")

                selection = decodedPath
            }
        }
        .onDisappear {
            // Save the navigation path to user defaults
            if let encodedPath = try? JSONEncoder().encode(selection) {
                UserDefaults.standard.set(encodedPath, forKey: "savedNavigation")

                logger.debug("Saved navigation path")
            }
        }
    }

    /// Adaptive navigation.
    ///
    /// Selection-based list is not the only way to navigate through columns of the split view. You
    /// can provide destination points by using the navigationDestination view modifier. In this case,
    /// SwiftUI will navigate to the particular view in the column coming next to the one with the
    /// navigationDestination view modifier. But make sure, you don’t embed the view with navigationDestination
    /// view modifier into the NavigationStack, because in this case it will push the view to the current
    /// NavigationStack.
    ///
    /// - Important: It feels weird for this because the row doesn't select in the first column
    @ViewBuilder
    var adaptiveBody: some View {
        NavigationSplitView {
            List(searchResults) { view in
                NavigationLink(view.rawValue, value: view)
            }
            .searchable(text: $searchTerm)
            .toolbar {
                ViewSortOrderMenu(sortOrder: $sortOrder)
            }
            .navigationDestination(for: ViewRouter.self) { selectedView in
                selectedView
                    .view
                    .navigationTitle(selectedView.name)
            }
            .navigationTitle("Views")
            .task {
                locationManager.requestWhenInUseAuthorization()
            }
            .onAppear {
                // Read the saved navigation route from defaults and set the navigation path
                if let data = UserDefaults.standard.data(forKey: "savedNavigation"),
                    let decodedPath = try? JSONDecoder().decode(ViewRouter.self, from: data)
                {
                    logger.debug("Restored navigation path")

                    selection = decodedPath
                }
            }
            .onDisappear {
                // Save the navigation path to user defaults
                if let encodedPath = try? JSONEncoder().encode(selection) {
                    UserDefaults.standard.set(encodedPath, forKey: "savedNavigation")

                    logger.debug("Saved navigation path")
                }
            }
        } detail: {
            ContentUnavailableView("Use sidebar navigation", systemImage: "sidebar.left")
        }
        .task {
            locationManager.requestWhenInUseAuthorization()
        }
    }

    @ViewBuilder
    var stackBody: some View {
        // TODO: See what .searchable and (path: $pathStore.path) don't get along.
        NavigationStack {
            List(searchResults) { view in
                NavigationLink(view.rawValue, value: view)
            }
            .searchable(text: $searchTerm)
            .toolbar {
                ViewSortOrderMenu(sortOrder: $sortOrder)
            }
            .navigationDestination(for: ViewRouter.self) { selectedView in
                selectedView
                    .view
                    .navigationTitle(selectedView.name)
            }
            .navigationTitle("Views")
            .task {
                locationManager.requestWhenInUseAuthorization()
            }
        }
    }

    var body: some View {
        // stackBody
        // selectionBody
        adaptiveBody
    }
}

#Preview {
    ContentView()
}
