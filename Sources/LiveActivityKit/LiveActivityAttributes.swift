#if canImport(ActivityKit) && os(iOS)
import ActivityKit

@available(macCatalyst 27.3, *)
public protocol LiveActivityAttributes: ActivityAttributes, Sendable
where ContentState: Sendable { }
#endif
