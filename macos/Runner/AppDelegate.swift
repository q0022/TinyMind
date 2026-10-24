import Cocoa
import FlutterMacOS
import Carbon

@main
class AppDelegate: FlutterAppDelegate {
    var channel: FlutterMethodChannel?
    var eventTap: CFMachPort?
    var runLoopSource: CFRunLoopSource?
    
    // Custom Hotkey Configurations
    var hotkeyModifier: String = "Shift"
    var hotkeyKey: String = "Backspace"
    var useCustomHotkey: Bool = false
    
    // Enter Block Control for AI
    var needsAutocorrect: Bool = false
    var isBufferEmpty: Bool = true
    var isReplacingText: Bool = false
    var typingBufferDuringReplacement: [CGEvent] = []
    var rollingKeystrokeBuffer: [CGEvent] = []
    var osKeystrokeCount: Int = 0
    let MAGIC_USER_DATA: Int64 = 998877
    var activeAppBundleID: String = ""
    var activeAppPID: pid_t? = nil
    var cachedIsThai: Bool = false
    
    // Grace period state
    var forceLayoutTarget: String? = nil
    var forceLayoutExpiryTime: Date? = nil
    
    let keyCodeToEnNoShift: [Int64: String] = [
        0: "a", 1: "s", 2: "d", 3: "f", 4: "h", 5: "g", 6: "z", 7: "x", 8: "c", 9: "v",
        11: "b", 12: "q", 13: "w", 14: "e", 15: "r", 16: "y", 17: "t", 18: "1", 19: "2", 20: "3",
        21: "4", 22: "6", 23: "5", 24: "=", 25: "9", 26: "7", 27: "-", 28: "8", 29: "0", 30: "]",
        31: "o", 32: "u", 33: "[", 34: "i", 35: "p", 37: "l", 38: "j", 39: "'", 40: "k", 41: ";",
        42: "\\", 43: ",", 44: "/", 45: "n", 46: "m", 47: ".", 50: "`"
    ]
    let keyCodeToEnShift: [Int64: String] = [
        0: "A", 1: "S", 2: "D", 3: "F", 4: "H", 5: "G", 6: "Z", 7: "X", 8: "C", 9: "V",
        11: "B", 12: "Q", 13: "W", 14: "E", 15: "R", 16: "Y", 17: "T", 18: "!", 19: "@", 20: "#",
        21: "$", 22: "^", 23: "%", 24: "+", 25: "(", 26: "&", 27: "_", 28: "*", 29: ")", 30: "}",
        31: "O", 32: "U", 33: "{", 34: "I", 35: "P", 37: "L", 38: "J", 39: "\"", 40: "K", 41: ":",
        42: "|", 43: "<", 44: "?", 45: "N", 46: "M", 47: ">", 50: "~"
    ]
    let keyCodeToThNoShift: [Int64: String] = [
        0: "ฟ", 1: "ห", 2: "ก", 3: "ด", 4: "้", 5: "เ", 6: "ผ", 7: "ป", 8: "แ", 9: "อ",
        11: "ิ", 12: "ๆ", 13: "ไ", 14: "ำ", 15: "พ", 16: "ั", 17: "ะ", 18: "ๅ", 19: "/", 20: "-",
        21: "ภ", 22: "ุ", 23: "ถ", 24: "ช", 25: "ต", 26: "ึ", 27: "ข", 28: "ค", 29: "จ", 30: "ล",
        31: "น", 32: "ี", 33: "บ", 34: "ร", 35: "ย", 37: "ส", 38: "่", 39: "ง", 40: "า", 41: "ว",
        42: "ฃ", 43: "ม", 44: "ฝ", 45: "ื", 46: "ท", 47: "ใ", 50: "_"
    ]
    let keyCodeToThShift: [Int64: String] = [
        0: "ฤ", 1: "ฆ", 2: "ฏ", 3: "โ", 4: "็", 5: "ฌ", 6: "(", 7: ")", 8: "ฉ", 9: "ฮ",
        11: "ฺ", 12: "๐", 13: "\"", 14: "ฎ", 15: "ฑ", 16: "ํ", 17: "ธ", 18: "+", 19: "๑", 20: "๒",
        21: "๓", 22: "ู", 23: "๔", 24: "๙", 25: "๖", 26: "฿", 27: "๘", 28: "๕", 29: "๗", 30: "ฤ",
        31: "ฯ", 32: "๊", 33: "ฐ", 34: "ณ", 35: "ญ", 37: "ศ", 38: "๋", 39: ".", 40: "ษ", 41: "ซ",
        42: "ฅ", 43: "ฒ", 44: "ฦ", 45: "์", 46: "?", 47: "ฬ", 50: "%"
    ]
    
    override func applicationDidFinishLaunching(_ notification: Notification) {
        print("AppDelegate: applicationDidFinishLaunching starting...")
        fflush(stdout)
        
        // Let's try to get FlutterViewController before calling super
        if let window = mainFlutterWindow {
            print("AppDelegate: found mainFlutterWindow before super: \(window)")
            fflush(stdout)
            if let controller = window.contentViewController as? FlutterViewController {
                print("AppDelegate: found FlutterViewController: \(controller)")
                fflush(stdout)
                channel = FlutterMethodChannel(name: "com.tinymind.app/keyboard", binaryMessenger: controller.engine.binaryMessenger)
                setupMethodChannelHandler()
            } else {
                print("AppDelegate: contentViewController is not FlutterViewController: \(String(describing: window.contentViewController))")
                fflush(stdout)
            }
        } else {
            print("AppDelegate: mainFlutterWindow is nil before super")
            fflush(stdout)
            // Try to find it in NSApplication windows
            for window in NSApplication.shared.windows {
                print("AppDelegate: NSApplication window: \(window)")
                fflush(stdout)
                if let mainWin = window as? MainFlutterWindow, let controller = mainWin.contentViewController as? FlutterViewController {
                    print("AppDelegate: found FlutterViewController in NSApplication windows: \(controller)")
                    fflush(stdout)
                    channel = FlutterMethodChannel(name: "com.tinymind.app/keyboard", binaryMessenger: controller.engine.binaryMessenger)
                    setupMethodChannelHandler()
                    break
                }
            }
        }
        // Observe active application changes to notify Dart about Chromium vs Native layout
        NSWorkspace.shared.notificationCenter.addObserver(
            self,
            selector: #selector(activeAppChanged(_:)),
            name: NSWorkspace.didActivateApplicationNotification,
            object: nil
        )
        
        // Notify Dart of initial active application after a short delay to let channel setup complete
        if let activeApp = NSWorkspace.shared.frontmostApplication,
           let bundleID = activeApp.bundleIdentifier {
            self.activeAppBundleID = bundleID
            self.activeAppPID = activeApp.processIdentifier
            let appMode = getAppMode(bundleID: bundleID)
            print("AppDelegate: initial active app - bundleID=\(bundleID), appMode=\(appMode), pid=\(activeApp.processIdentifier)")
            fflush(stdout)
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
                self?.channel?.invokeMethod("updateActiveApp", arguments: ["appMode": appMode])
            }
        }
        
        // Initialize layout cache and register observers
        updateCachedLayout()
        
        DistributedNotificationCenter.default().addObserver(
            self,
            selector: #selector(keyboardLayoutDidChange(_:)),
            name: NSNotification.Name(rawValue: kTISNotifySelectedKeyboardInputSourceChanged as String),
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardLayoutDidChange(_:)),
            name: NSTextInputContext.keyboardSelectionDidChangeNotification,
            object: nil
        )
        
        // Start listening (Call before super just in case super blocks)
        startMonitoringKeyboard()
        startMonitoringMouse()
        
        // ตั้งค่าก่อนเรียก super เพื่อพยายามซ่อนตั้งแต่แรก
        NSApp.setActivationPolicy(.accessory)
        
        super.applicationDidFinishLaunching(notification)
        print("AppDelegate: super.applicationDidFinishLaunching returned.")
        fflush(stdout)
        
        // ซ่อนไอคอนออกจาก Dock — บังคับหลัง super ทันที
        NSApp.setActivationPolicy(.accessory)
        
        // และบังคับอีกครั้งหลัง delay เพื่อให้ชนะ Flutter internal setup
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            NSApp.setActivationPolicy(.accessory)
            print("AppDelegate: Set activation policy to .accessory (delayed 0.5s)")
            fflush(stdout)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            NSApp.setActivationPolicy(.accessory)
            print("AppDelegate: Set activation policy to .accessory (delayed 2.0s)")
            fflush(stdout)
        }
    }
    
    private func setupMethodChannelHandler() {
        print("AppDelegate: Setting up MethodChannel handler...")
        channel?.setMethodCallHandler { [weak self] (call, result) in
            print("AppDelegate: MethodChannel call received: \(call.method)")
            if call.method == "checkAccessibility" {
                let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: false]
                let isTrusted = AXIsProcessTrustedWithOptions(options as CFDictionary)
                if isTrusted && self?.eventTap == nil {
                    print("AppDelegate: checkAccessibility: Process is trusted but eventTap is nil. Attempting to start...")
                    fflush(stdout)
                    self?.startMonitoringKeyboard()
                }
                let hasEventTap = self?.eventTap != nil
                result(isTrusted && hasEventTap)
            } else if call.method == "requestAccessibility" {
                let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true]
                let isTrusted = AXIsProcessTrustedWithOptions(options as CFDictionary)
                if isTrusted && self?.eventTap == nil {
                    print("AppDelegate: requestAccessibility: Process is trusted but eventTap is nil. Attempting to start...")
                    fflush(stdout)
                    self?.startMonitoringKeyboard()
                }
                if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
                    if !NSWorkspace.shared.open(url) {
                        if let fallbackUrl = URL(string: "x-apple.systempreferences:com.apple.preference.security") {
                            NSWorkspace.shared.open(fallbackUrl)
                        }
                    }
                }
                let hasEventTap = self?.eventTap != nil
                result(isTrusted && hasEventTap)
            } else if call.method == "replaceText" {
                if let args = call.arguments as? [String: Any],
                   let backspaces = args["backspaces"] as? Int,
                   let text = args["text"] as? String {
                     let processed = args["processedKeystrokes"] as? Int ?? self?.osKeystrokeCount ?? 0
                     let targetLayout = args["targetLayout"] as? String
                     let replayed = self?.replaceText(backspaces: backspaces, text: text, processedKeystrokes: processed, targetLayout: targetLayout) ?? ""
                     result(replayed)
                } else {
                    result(FlutterError(code: "INVALID_ARGUMENT", message: "Missing backspaces or text", details: nil))
                }
            } else if call.method == "updateHotkey" {
                if let args = call.arguments as? [String: Any],
                   let modifier = args["modifier"] as? String,
                   let key = args["key"] as? String,
                   let useCustom = args["useCustom"] as? Bool {
                    self?.hotkeyModifier = modifier
                    self?.hotkeyKey = key
                    self?.useCustomHotkey = useCustom
                    print("AppDelegate: hotkey configuration updated: modifier=\(modifier), key=\(key), useCustom=\(useCustom)")
                    fflush(stdout)
                    result(true)
                } else {
                    result(FlutterError(code: "INVALID_ARGUMENT", message: "Missing modifier, key, or useCustom", details: nil))
                }
            } else if call.method == "showDockIcon" {
                DispatchQueue.main.async {
                    NSApp.setActivationPolicy(.regular)
                }
                result(true)
            } else if call.method == "hideDockIcon" {
                DispatchQueue.main.async {
                    NSApp.setActivationPolicy(.accessory)
                }
                result(true)
            } else if call.method == "updateBufferStatus" {
                if let args = call.arguments as? [String: Any] {
                    if let status = args["needsAutocorrect"] as? Bool {
                        self?.needsAutocorrect = status
                    }
                    if let empty = args["isBufferEmpty"] as? Bool {
                        self?.isBufferEmpty = empty
                    }
                    result(true)
                } else {
                    result(false)
                }
            } else if call.method == "releaseEnter" {
                self?.releaseEnter()
                result(true)
            } else if call.method == "getEnabledLanguages" {
                let langs = self?.getEnabledLanguages() ?? ["en", "th"]
                result(langs)
            } else {
                result(FlutterMethodNotImplemented)
            }
        }
    }
    
    override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return false
    }
    
    // บังคับซ่อน Dock icon ทุกครั้งที่ app กลับมา active (เฉพาะกรณีไม่มีหน้าต่างหลักเปิดอยู่)
    override func applicationDidBecomeActive(_ notification: Notification) {
        super.applicationDidBecomeActive(notification)
        var isAnyWindowVisible = false
        for window in NSApp.windows {
            if window.isVisible && window.className.contains("FlutterWindow") {
                isAnyWindowVisible = true
                break
            }
        }
        if !isAnyWindowVisible {
            if NSApp.activationPolicy() != .accessory {
                NSApp.setActivationPolicy(.accessory)
                print("AppDelegate: applicationDidBecomeActive - forced .accessory policy because no window is visible")
                fflush(stdout)
            }
        }
    }
    
    func startMonitoringKeyboard() {
        let eventMask = (1 << CGEventType.keyDown.rawValue)
        
        eventTap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .defaultTap,
            eventsOfInterest: CGEventMask(eventMask),
            callback: { (proxy, type, event, refcon) -> Unmanaged<CGEvent>? in
                if let refcon = refcon {
                    let appDelegate = Unmanaged<AppDelegate>.fromOpaque(refcon).takeUnretainedValue()
                    
                    if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
                        if appDelegate.isReplacingText {
                            print("AppDelegate: EventTap disabled by type \(type.rawValue) during replaceText. Keeping it disabled.")
                            fflush(stdout)
                            // We no longer keep it disabled! We re-enable it immediately to buffer typing.
                        }
                        if let tap = appDelegate.eventTap {
                            CGEvent.tapEnable(tap: tap, enable: true)
                            print("AppDelegate: EventTap disabled by type \(type.rawValue), re-enabled it successfully.")
                            fflush(stdout)
                        }
                        return Unmanaged.passRetained(event)
                    }
                    
                    if let resultEvent = appDelegate.handleKeyEvent(event) {
                        return Unmanaged.passRetained(resultEvent)
                    } else {
                        return nil // Block event
                    }
                }
                return Unmanaged.passRetained(event)
            },
            userInfo: UnsafeMutableRawPointer(Unmanaged.passUnretained(self).toOpaque())
        )
        
        if let eventTap = eventTap {
            print("AppDelegate: startMonitoringKeyboard: Keyboard EventTap created successfully!")
            fflush(stdout)
            runLoopSource = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, eventTap, 0)
            CFRunLoopAddSource(CFRunLoopGetCurrent(), runLoopSource, .commonModes)
            CGEvent.tapEnable(tap: eventTap, enable: true)
        } else {
            print("AppDelegate: startMonitoringKeyboard: FAILED to create Keyboard EventTap (Missing accessibility permission)")
            fflush(stdout)
        }
    }
    
    func startMonitoringMouse() {
        // ...
        NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown]) { [weak self] _ in
            guard let self = self else { return }
            if self.isBufferEmpty { return }
            print("AppDelegate: clearBuffer called due to global mouse click")
            fflush(stdout)
            self.forceLayoutTarget = nil
            self.isBufferEmpty = true
            self.channel?.invokeMethod("clearBuffer", arguments: nil)
        }
        NSEvent.addLocalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown]) { [weak self] event in
            guard let self = self else { return event }
            if self.isBufferEmpty { return event }
            print("AppDelegate: clearBuffer called due to local mouse click")
            fflush(stdout)
            self.forceLayoutTarget = nil
            self.isBufferEmpty = true
            self.channel?.invokeMethod("clearBuffer", arguments: nil)
            return event
        }
    }
    
    func releaseEnter() {
        print("AppDelegate: Releasing Enter event to system")
        fflush(stdout)
        
        let source = CGEventSource(stateID: .privateState)
        let down = CGEvent(keyboardEventSource: source, virtualKey: 0x24, keyDown: true) // 0x24 is Return
        let up = CGEvent(keyboardEventSource: source, virtualKey: 0x24, keyDown: false)
        
        down?.setIntegerValueField(.eventSourceUserData, value: MAGIC_USER_DATA)
        up?.setIntegerValueField(.eventSourceUserData, value: MAGIC_USER_DATA)
        
        if let d = down { postEvent(d) }
        if let u = up { postEvent(u) }
    }
    
    func handleKeyEvent(_ event: CGEvent) -> CGEvent? {
        let userData = event.getIntegerValueField(.eventSourceUserData)
        if userData == MAGIC_USER_DATA {
            // This is our synthesized event. Let it pass through!
            return event
        }
        
        let keyCode = event.getIntegerValueField(.keyboardEventKeycode)
        
        // Instant pass-through for Tab key (keyCode 48) for 0ms delay in Terminal/Editors
        if keyCode == 48 {
            if !isBufferEmpty {
                forceLayoutTarget = nil
                isBufferEmpty = true
                DispatchQueue.main.async { [weak self] in
                    guard let self = self else { return }
                    self.channel?.invokeMethod("clearBuffer", arguments: ["osKeystrokeCount": self.osKeystrokeCount])
                }
            }
            return event
        }
        
        let navigationKeys: Set<Int64> = [53, 123, 124, 125, 126, 115, 116, 119, 121]
        if navigationKeys.contains(keyCode) {
            if !isBufferEmpty {
                print("AppDelegate: clearBuffer called due to navigation key (keyCode: \(keyCode))")
                fflush(stdout)
                forceLayoutTarget = nil
                isBufferEmpty = true
                DispatchQueue.main.async { [weak self] in
                    guard let self = self else { return }
                    self.channel?.invokeMethod("clearBuffer", arguments: ["osKeystrokeCount": self.osKeystrokeCount])
                }
            }
            return event
        }
        
        if isReplacingText {
            // Native Double Buffer: Buffer the user's real typing and block it from OS during replacement
            if let eventCopy = event.copy() {
                typingBufferDuringReplacement.append(eventCopy)
                print("AppDelegate: handleKeyEvent: Buffered user typing during replaceText")
                fflush(stdout)
            }
            return nil
        }
        
        if event.type == .keyDown {
            osKeystrokeCount &+= 1
            if let eventCopy = event.copy() {
                rollingKeystrokeBuffer.append(eventCopy)
                if rollingKeystrokeBuffer.count > 20 {
                    rollingKeystrokeBuffer.removeFirst()
                }
            }
        }

        let flags = event.flags
        
        // Skip layout monitoring for ignored launcher apps
        let appMode = getAppMode(bundleID: activeAppBundleID)
        if appMode == "ignored" {
            return event
        }
        
        // 0. ดักจับและบล็อก Enter สำหรับ AI Autocorrection
        if keyCode == 36 || keyCode == 76 { // Return / Enter
            if needsAutocorrect {
                print("AppDelegate: Enter blocked for AI autocorrection")
                fflush(stdout)
                needsAutocorrect = false // เคลียร์ทันทีเพื่อป้องกัน loop
                DispatchQueue.main.async { [weak self] in
                    guard let self = self else { return }
                    self.channel?.invokeMethod("onEnterTriggered", arguments: ["osKeystrokeCount": self.osKeystrokeCount])
                }
                return nil // บล็อกปุ่ม Enter
            }
        }
        
        // Check hotkey matches
        if useCustomHotkey {
            let isShift = flags.contains(.maskShift)
            let isOption = flags.contains(.maskAlternate)
            let isControl = flags.contains(.maskControl)
            let isCommand = flags.contains(.maskCommand)
            
            var modifierMatched = false
            switch hotkeyModifier {
            case "Shift":
                modifierMatched = isShift && !isOption && !isControl && !isCommand
            case "Option":
                modifierMatched = isOption && !isShift && !isControl && !isCommand
            case "Control":
                modifierMatched = isControl && !isShift && !isOption && !isCommand
            case "Command":
                modifierMatched = isCommand && !isShift && !isOption && !isControl
            case "None":
                modifierMatched = !isShift && !isOption && !isControl && !isCommand
            default:
                modifierMatched = false
            }
            
            var keyMatched = false
            switch hotkeyKey {
            case "Backspace":
                keyMatched = (keyCode == 51)
            case "CapsLock":
                keyMatched = (keyCode == 57)
            case "Space":
                keyMatched = (keyCode == 49)
            case "GraveAccent":
                keyMatched = (keyCode == 50)
            case "Esc":
                keyMatched = (keyCode == 53)
            default:
                keyMatched = false
            }
            
            if modifierMatched && keyMatched {
                print("AppDelegate: Custom Hotkey (\(hotkeyModifier) + \(hotkeyKey)) detected!")
                fflush(stdout)
                channel?.invokeMethod("onHotkey", arguments: ["osKeystrokeCount": self.osKeystrokeCount])
                return nil // Block
            }
        } else {
            let isShift = flags.contains(.maskShift)
            let isOption = flags.contains(.maskAlternate)
            
            // 1. Shift + Backspace (keyCode 51)
            if keyCode == 51 && isShift {
                print("AppDelegate: Hotkey Shift + Backspace detected!")
                fflush(stdout)
                channel?.invokeMethod("onHotkey", arguments: ["osKeystrokeCount": self.osKeystrokeCount])
                return nil // Block
            }
            
            // 2. Shift + Caps Lock (keyCode 57)
            if keyCode == 57 && isShift {
                print("AppDelegate: Hotkey Shift + Caps Lock detected!")
                fflush(stdout)
                channel?.invokeMethod("onHotkey", arguments: ["osKeystrokeCount": self.osKeystrokeCount])
                return nil // Block
            }
            
            // 3. Option + Space (keyCode 49)
            if keyCode == 49 && isOption {
                print("AppDelegate: Hotkey Option + Space detected!")
                fflush(stdout)
                channel?.invokeMethod("onHotkey", arguments: ["osKeystrokeCount": self.osKeystrokeCount])
                return nil // Block
            }
        }

        if flags.contains(.maskCommand) || flags.contains(.maskControl) {
            // Do not clear buffer for layout switch shortcuts (like Cmd+Space, Ctrl+Space)
            if keyCode != 49 {
                if !isBufferEmpty {
                    print("AppDelegate: clearBuffer called due to Cmd/Ctrl shortcut (keyCode: \(keyCode))")
                    fflush(stdout)
                    isBufferEmpty = true
                    DispatchQueue.main.async { [weak self] in
                        guard let self = self else { return }
                        self.channel?.invokeMethod("clearBuffer", arguments: ["osKeystrokeCount": self.osKeystrokeCount])
                    }
                }
            } else {
                print("AppDelegate: Cmd/Ctrl shortcut with keyCode 49 (Space) detected. NOT clearing buffer.")
                fflush(stdout)
            }
            return event
        }
        
        if keyCode == 49 { // Space
            forceLayoutTarget = nil
        }
        
        
        if keyCode == 51 { // Backspace
            if isBufferEmpty {
                return event
            }
            let keystrokeSnapshot = self.osKeystrokeCount
            DispatchQueue.main.async { [weak self] in
                guard let self = self else { return }
                self.channel?.invokeMethod("onBackspace", arguments: ["osKeystrokeCount": keystrokeSnapshot])
            }
            return event
        }
        
        // --- GRACE PERIOD INTERCEPT ---
        if let targetLang = forceLayoutTarget, let expiry = forceLayoutExpiryTime, Date() < expiry {
            let isShift = flags.contains(.maskShift)
            var mappedChar: String? = nil
            
            if targetLang == "th" {
                mappedChar = isShift ? keyCodeToThShift[keyCode] : keyCodeToThNoShift[keyCode]
            } else if targetLang == "en" {
                mappedChar = isShift ? keyCodeToEnShift[keyCode] : keyCodeToEnNoShift[keyCode]
            }
            
            if let newChar = mappedChar {
                let utf16Chars = Array(newChar.utf16)
                event.keyboardSetUnicodeString(stringLength: utf16Chars.count, unicodeString: utf16Chars)
                print("AppDelegate: Grace period forcing keyCode \(keyCode) to '\(newChar)' (\(targetLang))")
                fflush(stdout)
            }
        } else if forceLayoutTarget != nil {
            forceLayoutTarget = nil // Expired
        }
        
        if let nsEvent = NSEvent(cgEvent: event) {
            let chars = nsEvent.characters ?? ""
            if !chars.isEmpty {
                if appMode != "ignored" {
                    isBufferEmpty = false
                    if keyCodeToThNoShift[keyCode] == chars || keyCodeToThShift[keyCode] == chars {
                        cachedIsThai = true
                    } else if keyCodeToEnNoShift[keyCode] == chars || keyCodeToEnShift[keyCode] == chars {
                        cachedIsThai = false
                    }
                    var layout = cachedIsThai ? "th" : "en"
                    if let target = self.forceLayoutTarget, let expiry = self.forceLayoutExpiryTime, Date() < expiry {
                        layout = target
                    }
                    print("AppDelegate: handleKeyEvent: invoking onKey for '\(chars)' with layout \(layout)")
                    fflush(stdout)
                    // จับค่านับคีย์ ณ ขณะเกิดเหตุการณ์ (ไม่ใช่ตอน main queue ทำงาน) เพื่อไม่ให้ Dart เข้าใจว่าประมวลผลคีย์ที่พิมพ์ตามมาแล้ว
                    let keystrokeSnapshot = self.osKeystrokeCount
                    DispatchQueue.main.async { [weak self] in
                        guard let self = self else { return }
                        self.channel?.invokeMethod("onKey", arguments: [
                            "char": chars,
                            "keyCode": keyCode,
                            "layout": layout,
                            "osKeystrokeCount": keystrokeSnapshot
                        ])
                    }
                }
            }
        }
        return event
    }
    private func postEvent(_ event: CGEvent) {
        if let pid = activeAppPID {
            event.postToPid(pid)
        } else {
            event.post(tap: .cghidEventTap)
        }
    }
    func replaceText(backspaces: Int, text: String, processedKeystrokes: Int, targetLayout: String? = nil) -> String {
        print("AppDelegate: replaceText command received. backspaces=\(backspaces), text='\(text)', processed=\(processedKeystrokes), osCount=\(osKeystrokeCount)")
        fflush(stdout)
        isReplacingText = true
        // Detect language to switch layout
        var targetLang = "en"
        let hasThai = text.unicodeScalars.contains { $0.value >= 0x0E00 && $0.value <= 0x0E7F }
        let hasKorean = text.unicodeScalars.contains { ($0.value >= 0xAC00 && $0.value <= 0xD7A3) || ($0.value >= 0x1100 && $0.value <= 0x11FF) || ($0.value >= 0x3130 && $0.value <= 0x318F) }
        let hasJapaneseKana = text.unicodeScalars.contains { ($0.value >= 0x3040 && $0.value <= 0x309F) || ($0.value >= 0x30A0 && $0.value <= 0x30FF) }
        let hasChineseHanzi = text.unicodeScalars.contains { $0.value >= 0x4E00 && $0.value <= 0x9FFF }
        
        if let explicitTarget = targetLayout, !explicitTarget.isEmpty {
            targetLang = explicitTarget
        } else if hasThai {
            targetLang = "th"
        } else if hasKorean {
            targetLang = "ko"
        } else if hasJapaneseKana {
            targetLang = "ja"
        } else if hasChineseHanzi {
            targetLang = "zh"
        } else {
            let hasEnglish = text.unicodeScalars.contains { ($0.value >= 65 && $0.value <= 90) || ($0.value >= 97 && $0.value <= 122) }
            if hasEnglish {
                targetLang = "en"
            }
        }
        
        // Calculate if there were extra keystrokes the AI missed
        let diff = osKeystrokeCount - processedKeystrokes
        var extraBackspaces = 0
        var eventsToReplay: [CGEvent] = []
        if diff > 0 && diff <= 20 {
            extraBackspaces = diff
            eventsToReplay = Array(rollingKeystrokeBuffer.suffix(diff))
            print("AppDelegate: replaceText: Detected \(diff) extra keystrokes typed during AI wait! Adding extra backspaces and scheduling replay.")
            fflush(stdout)
        }
        
        var finalBackspaces = backspaces + extraBackspaces
        let isThai = isCurrentLayoutThai()
        let appMode = getAppMode(bundleID: activeAppBundleID)
        if isThai && (appMode == "native" || appMode == "ignored") && backspaces > 0 {
            print("AppDelegate: replaceText: Current layout is Thai. Adding 1 extra backspace for IME swallow.")
            finalBackspaces += 1
        }
        
        let source = CGEventSource(stateID: .privateState)
        
        var replayedChars = ""
        
        if finalBackspaces > 0 {
            print("AppDelegate: replaceText: Sending \(finalBackspaces) Backspace events...")
            fflush(stdout)
            for _ in 0..<finalBackspaces {
                let down = CGEvent(keyboardEventSource: source, virtualKey: 0x33, keyDown: true)
                let up = CGEvent(keyboardEventSource: source, virtualKey: 0x33, keyDown: false)
                down?.flags = []
                up?.flags = []
                down?.setIntegerValueField(.eventSourceUserData, value: MAGIC_USER_DATA)
                up?.setIntegerValueField(.eventSourceUserData, value: MAGIC_USER_DATA)
                if let d = down { postEvent(d) }
                usleep(1000)
                if let u = up { postEvent(u) }
                usleep(1000)
            }
            usleep(15000) // Allow backspaces to process completely in original layout before switching layout
        }
        
        // Switch keyboard layout after backspaces are finished, before typing unicode characters
        switchKeyboardLayout(to: targetLang)
        forceLayoutTarget = targetLang
        forceLayoutExpiryTime = Date().addingTimeInterval(0.2) // 200ms grace period
        usleep(2000) // Allow layout transition to settle
        
        let utf16Chars = Array(text.utf16)
        print("AppDelegate: replaceText: Typing Unicode string '\(text)' with \(utf16Chars.count) UTF-16 code units (one by one)...")
        fflush(stdout)
        
        for char in utf16Chars {
            let down = CGEvent(keyboardEventSource: source, virtualKey: 0, keyDown: true)
            let up = CGEvent(keyboardEventSource: source, virtualKey: 0, keyDown: false)
            down?.flags = []
            up?.flags = []
            
            down?.setIntegerValueField(.eventSourceUserData, value: MAGIC_USER_DATA)
            up?.setIntegerValueField(.eventSourceUserData, value: MAGIC_USER_DATA)
            
            var unicodeChar = char
            down?.keyboardSetUnicodeString(stringLength: 1, unicodeString: &unicodeChar)
            up?.keyboardSetUnicodeString(stringLength: 1, unicodeString: &unicodeChar)
            
            if let d = down { postEvent(d) }
            usleep(1000)
            if let u = up { postEvent(u) }
            usleep(1000)
        }
        
        // Playback the exact keys that were typed during the AI wait but were deleted by the extra backspaces!
        // We do this while isReplacingText remains true so the user's new physical keys are safely buffered.
        if !eventsToReplay.isEmpty {
            print("AppDelegate: replaceText: Playing back \(eventsToReplay.count) keys typed during AI wait...")
            fflush(stdout)
            for replayEvent in eventsToReplay {
                // Convert to target layout before replay
                let keyCode = replayEvent.getIntegerValueField(.keyboardEventKeycode)
                let flags = replayEvent.flags
                let isShift = flags.contains(.maskShift)
                var mappedChar: String? = nil
                if targetLang == "th" {
                    mappedChar = isShift ? keyCodeToThShift[keyCode] : keyCodeToThNoShift[keyCode]
                } else if targetLang == "en" {
                    mappedChar = isShift ? keyCodeToEnShift[keyCode] : keyCodeToEnNoShift[keyCode]
                }
                if let newChar = mappedChar {
                    replayedChars += newChar
                    let utf16Chars = Array(newChar.utf16)
                    replayEvent.keyboardSetUnicodeString(stringLength: utf16Chars.count, unicodeString: utf16Chars)
                }
                
                postEvent(replayEvent)
                usleep(1000)
            }
        }
        
        // Settle delay for all simulated and wait-replayed keys
        usleep(30000)
        
        isReplacingText = false
        
        // Playback any buffered user typing that occurred DURING the replacement sequence!
        if !typingBufferDuringReplacement.isEmpty {
            print("AppDelegate: replaceText: Playing back \(typingBufferDuringReplacement.count) buffered events...")
            fflush(stdout)
            for bufferedEvent in typingBufferDuringReplacement {
                // Convert to target layout before replay
                let keyCode = bufferedEvent.getIntegerValueField(.keyboardEventKeycode)
                let flags = bufferedEvent.flags
                let isShift = flags.contains(.maskShift)
                var mappedChar: String? = nil
                if targetLang == "th" {
                    mappedChar = isShift ? keyCodeToThShift[keyCode] : keyCodeToThNoShift[keyCode]
                } else if targetLang == "en" {
                    mappedChar = isShift ? keyCodeToEnShift[keyCode] : keyCodeToEnNoShift[keyCode]
                }
                if let newChar = mappedChar {
                    let utf16Chars = Array(newChar.utf16)
                    bufferedEvent.keyboardSetUnicodeString(stringLength: utf16Chars.count, unicodeString: utf16Chars)
                }
                
                // We do NOT set MAGIC_USER_DATA here because we WANT these events to be intercepted normally
                // by handleKeyEvent, which will route them to Dart and process them correctly!
                postEvent(bufferedEvent)
                usleep(1000)
            }
            typingBufferDuringReplacement.removeAll()
        }
        
        return replayedChars

    }
    
    func switchKeyboardLayout(to targetLanguage: String) {
        print("AppDelegate: switchKeyboardLayout: requested switch to \(targetLanguage)")
        fflush(stdout)
        
        self.cachedIsThai = (targetLanguage == "th")
        
        // Get the list of all active input sources
        guard let sources = TISCreateInputSourceList(nil, false)?.takeRetainedValue() as? [TISInputSource] else {
            print("AppDelegate: switchKeyboardLayout: Failed to create input source list")
            fflush(stdout)
            return
        }
        
        for source in sources {
            guard let typePtr = TISGetInputSourceProperty(source, kTISPropertyInputSourceType) else { continue }
            let type = Unmanaged<CFString>.fromOpaque(typePtr).takeUnretainedValue() as String
            
            let isKeyboardLayout = (type == (kTISTypeKeyboardLayout as String) || type == "TISInputSourceTypeKeyboardLayout" || type.contains("Keyboard"))
            if isKeyboardLayout {
                var match = false
                if let langPtr = TISGetInputSourceProperty(source, kTISPropertyInputSourceLanguages) {
                    let languages = Unmanaged<CFArray>.fromOpaque(langPtr).takeUnretainedValue() as? [String] ?? []
                    if targetLanguage == "th" {
                        match = languages.contains(where: { $0.hasPrefix("th") })
                    } else if targetLanguage == "en" {
                        match = languages.contains(where: { $0.hasPrefix("en") || $0.lowercased().contains("us") || $0.lowercased().contains("abc") }) || !languages.contains(where: { $0.hasPrefix("th") })
                    }
                } else if targetLanguage == "en" {
                    match = true
                }
                
                if match {
                    let status = TISSelectInputSource(source)
                    if status == noErr {
                        print("AppDelegate: switchKeyboardLayout: Successfully switched keyboard layout to \(targetLanguage)")
                        fflush(stdout)
                        return
                    } else {
                        print("AppDelegate: switchKeyboardLayout: Failed to select input source: \(status)")
                        fflush(stdout)
                    }
                }
            }
        }
    }
    
    func getEnabledLanguages() -> [String] {
        guard let sources = TISCreateInputSourceList(nil, false)?.takeRetainedValue() as? [TISInputSource] else {
            return ["en", "th"]
        }
        var languagesList = Set<String>()
        for source in sources {
            guard let typePtr = TISGetInputSourceProperty(source, kTISPropertyInputSourceType) else { continue }
            let type = Unmanaged<CFString>.fromOpaque(typePtr).takeUnretainedValue() as String
            
            if type == kTISTypeKeyboardLayout as String || 
               type == "TISInputSourceTypeKeyboardLayout" ||
               type.contains("Keyboard") || 
               type.contains("InputMethod") {
                if let langPtr = TISGetInputSourceProperty(source, kTISPropertyInputSourceLanguages) {
                    let languages = Unmanaged<CFArray>.fromOpaque(langPtr).takeUnretainedValue() as? [String] ?? []
                    for lang in languages {
                        let code = lang.split(separator: "-").first.map(String.init) ?? lang
                        languagesList.insert(code.lowercased())
                    }
                }
            }
        }
        if languagesList.isEmpty {
            return ["en", "th"]
        }
        return Array(languagesList)
    }

    private func updateCachedLayout() {
        let isThai = isCurrentLayoutThai()
        cachedIsThai = isThai
        print("AppDelegate: updateCachedLayout: cachedIsThai = \(isThai)")
        fflush(stdout)
    }

    @objc private func keyboardLayoutDidChange(_ notification: Notification) {
        updateCachedLayout()
    }

    @objc private func activeAppChanged(_ notification: Notification) {
        if let app = notification.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication,
           let bundleID = app.bundleIdentifier {
            self.activeAppBundleID = bundleID
            self.activeAppPID = app.processIdentifier
            let appMode = getAppMode(bundleID: bundleID)
            print("AppDelegate: activeAppChanged - bundleID=\(bundleID), appMode=\(appMode), pid=\(app.processIdentifier)")
            fflush(stdout)
            channel?.invokeMethod("updateActiveApp", arguments: ["appMode": appMode])
        }
    }

    private func getAppMode(bundleID: String) -> String {
        let ignoredBundleIDs = [
            "com.runningwithcrayons.alfred",
            "com.raycast.macos",
            "com.apple.spotlight"
        ]
        if ignoredBundleIDs.contains(where: { bundleID.lowercased().contains($0) }) {
            return "ignored"
        }
        
        let chromiumBundleIDs = [
            "com.google.chrome",
            "com.microsoft.vscode",
            "com.tinyspeck.slackmacgap",
            "com.hnc.discord",
            "com.spotify.client",
            "org.chromium.chromium",
            "com.brave.browser",
            "com.operasoftware.opera",
            "com.microsoft.edge",
            "company.thebrowser.browser",
            "electron",
            "notion",
            "obsidian",
            "teams",
            "line",
            "pgadmin",
            "gemini",
            "com.google.antigravity"
        ]
        let flutterBundleIDs = [
            "com.tinymind.tinymind",
            "firefox",
            "mozilla",
            "zen-browser"
        ]
        let terminalBundleIDs = [
            "com.apple.terminal",
            "com.googlecode.iterm2",
            "com.warp.warp",
            "org.alacritty",
            "net.kovidgoyal.kitty",
            "com.mitchellh.ghostty"
        ]
        
        if chromiumBundleIDs.contains(where: { bundleID.lowercased().contains($0) }) {
            return "chromium"
        } else if flutterBundleIDs.contains(where: { bundleID.lowercased().contains($0) }) {
            return "flutter"
        } else if terminalBundleIDs.contains(where: { bundleID.lowercased().contains($0) }) {
            return "terminal"
        } else {
            return "native"
        }
    }
    
    private func isCurrentLayoutThai() -> Bool {
        guard let source = TISCopyCurrentKeyboardInputSource()?.takeRetainedValue() else {
            return false
        }
        guard let langPtr = TISGetInputSourceProperty(source, kTISPropertyInputSourceLanguages) else {
            return false
        }
        let languages = Unmanaged<CFArray>.fromOpaque(langPtr).takeUnretainedValue() as? [String] ?? []
        return languages.contains(where: { $0.hasPrefix("th") })
    }
}

// File-scope helper to redirect all print statements to both console and tinymind.log
fileprivate func print(_ items: Any...) {
    let message = items.map { String(describing: $0) }.joined(separator: " ")
    Swift.print(message)
    fflush(stdout)
    
    let fileManager = FileManager.default
    if let appSupport = fileManager.urls(for: .applicationSupportDirectory, in: .userDomainMask).first {
        let appSupportDir = appSupport.appendingPathComponent("com.tinymind.tinymind")
        let logFile = appSupportDir.appendingPathComponent("tinymind.log")
        
        // Ensure directory exists
        try? fileManager.createDirectory(at: appSupportDir, withIntermediateDirectories: true, attributes: nil)
        
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        let timestamp = formatter.string(from: Date())
        let logLine = "[\(timestamp)] [Swift] \(message)\n"
        
        if let data = logLine.data(using: .utf8) {
            if let fileHandle = try? FileHandle(forWritingTo: logFile) {
                fileHandle.seekToEndOfFile()
                fileHandle.write(data)
                fileHandle.closeFile()
            } else {
                try? data.write(to: logFile, options: .atomic)
            }
        }
    }
}
