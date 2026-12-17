# LiveActivityCoordinator

### Functionality

- Provides functions to easily:
  - Start one or more live activities
  - Update a live activity by id
  - End a live activity by id
  - End all live activities

### Platform support

LiveActivityKit 2.1.0 supports iOS and iPadOS 17 and later. Mac Catalyst apps
can link the package with a deployment target of 17 or later and use the
coordinator on Mac Catalyst 27.3 and later. Build Catalyst apps with Xcode
27.3 or later. Native macOS host builds omit the ActivityKit declarations.

In a Catalyst app that supports older releases, annotate types that depend on
ActivityKit as shown below. Before using them, check `if #available(macCatalyst 27.3, *)`.
On earlier versions, continue the app's existing workflow without starting
an activity.

### Usage

```swift
import LiveActivityKit

@available(macCatalyst 27.3, *)
struct Attributes: LiveActivityAttributes {
    struct ContentState: Codable, Hashable {}
}

@available(macCatalyst 27.3, *)
final class ActivityHappener {
    private let coordinator = LiveActivityCoordinator<Attributes>()
    private var activityID: String?

    func startActivity() {
        let attributes = Attributes()
        let state = Attributes.ContentState()

        let result = coordinator.startActivity(
            with: attributes,
            showing: state
        )
        
        switch result {
            case .success(let id):
                activityID = id
            case .failure(let liveActivityError):
                print(liveActivityError)
        }
    }

    func updateActivity() async {
        guard let activityID else { return }
        let _ = await coordinator.updateActivity(
            withID: activityID,
            to: Attributes.ContentState()
        )
    }
}
```
