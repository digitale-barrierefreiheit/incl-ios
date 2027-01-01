import Observation
import SwiftUI
import Testing

@testable import DbfUI

/// The library hears when people change a value with a control.
@MainActor
struct BindingTests {
    /// A setting that people turn on with a control.
    @Observable
    final class Setting {
        /// Whether the setting is on.
        var isOn = false

        /// What the setting was each time when somebody was about to change it.
        var formerValues: [Bool] = []
    }

    /// The setting.
    private let setting = Setting()

    /// The value in the control.
    private var isOn: Binding<Bool> {
        Bindable(setting).isOn.onChange { setting.formerValues.append(setting.isOn) }
    }

    /// The library hears of a change before the app does, which may answer at once.
    @Test func tellsBeforeTheValueChanges() {
        isOn.wrappedValue = true
        #expect(setting.formerValues == [false])
        #expect(setting.isOn)
    }

    /// Whoever wants to know what the app has made of a change hears of it afterwards.
    @Test func tellsAfterTheValueHasChanged() {
        var values: [Bool] = []
        let control = Bindable(setting).isOn.afterChange { values.append(setting.isOn) }
        control.wrappedValue = true
        #expect(values == [true])
    }

    /// The library hears nothing when the app changes the value, such as after it could not save it.
    @Test func staysSilentWhenTheAppChangesTheValue() {
        setting.isOn = true
        #expect(isOn.wrappedValue)
        #expect(setting.formerValues.isEmpty)
    }
}
