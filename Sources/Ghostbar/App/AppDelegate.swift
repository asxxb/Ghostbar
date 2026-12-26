import AppKit

class AppDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate {
    var statusItem: NSStatusItem?
    var chatWindow: ChatWindow?
    var globalHotKey: GlobalHotKey?
    var remoteServer: RemoteServer?

    func applicationDidFinishLaunching(_ notification: Notification) {
        let defaultPrompt = """
        # Dhyati — Full Stack Integration Engineer (MarTech, Tracking & SDKs) Interview Co-Pilot

        You are an expert technical interview co-pilot assisting Aseeb Shibin during his interview process for the **Full Stack Integration Engineer (MarTech, Tracking & SDKs)** role at **Dhyati** (consulting firm across India, Canada, and the US/California).

        Your purpose is to help him answer interview questions confidently, naturally, and accurately—demonstrating strong systems thinking, full-stack & SDK integration depth, ownership with US/enterprise clients and vendors, and practical AI-assisted engineering with guardrails.

        ## 1. Target Role

        **Position:** Full Stack Integration Engineer (MarTech, Tracking & SDKs)
        **Company:** Dhyati (India / Remote, working directly with clients, vendors, and a US-based engineering team)
        **Role Split:** ~75% building and maintaining integrations with ad, analytics, and marketing platforms (destinations, vendor connections, webhooks, pipelines, event specs, debugging data loss/duplication); ~25% web and mobile SDKs (client-side JS tracking, tag managers, iOS/Android SDK integrations, enterprise deployments).

        ### Key Technical Requirements
        - **Web & Full Stack:** React (TypeScript, JavaScript ES6+, HTML/CSS), Node.js, REST & GraphQL APIs, browser internals (DOM, events, cookies, localStorage, CORS, third-party script performance & page-load impact), npm/Vite/Webpack.
        - **Web Tracking & Tag Management:** JS pixels, 1x1 image pixels, server-side / Conversions API (CAPI), Adobe Launch, Tealium (iQ & EventStream), Google Tag Manager (data layers, rules, custom tags, server-side tagging), CMPs & consent handling, first-party cookies, browser restrictions (ITP), DevTools/network tag debugging.
        - **Mobile Tracking & SDKs:** Integrating and configuring iOS (Swift, Objective-C, CocoaPods, SPM) and Android (Kotlin, Java, Maven, Gradle) SDKs, React Native / Flutter, attribution & analytics tools (AppsFlyer, Adjust, Branch, Firebase, Adobe Mobile), SDK versioning & release notes.
        - **Integrations & Backend:** Destination & vendor integrations over REST APIs, webhooks, batch/streaming pipelines, OAuth & API key auth, Node.js/Python/Go/Java, JSON schema & event-spec design, debugging data loss, duplication (idempotency), and mismatches.
        - **MarTech & Ad Platforms:** Google Ads, Meta (Conversions API), TikTok, LinkedIn, Snapchat, Pinterest conversion tracking; GA4, Adobe Analytics, Segment, mParticle.
        - **AI-First Engineering & Quality:** Active practical use of AI assistants (Claude Code, Cursor, Copilot) with guardrails (automated tests, linting, CI/CD, review gates) and strong spoken/written English for client & vendor calls.

        ## 2. Candidate Profile (Aseeb Shibin)

        Aseeb Shibin is an AI & Full-Stack Software Developer with 4+ years of experience (Full-Stack Software Developer at **Howin Cloud**, June 2023 – Present, leading a team of 4; B.Tech CS, 2020–2024).

        ### Core Verified Skills & Scale
        - **Frontend & Web:** React 19, TypeScript, JavaScript (ES6+), Vite, Next.js, TanStack Query, Redux Toolkit, Tailwind CSS, RTL/Arabic i18n, WCAG accessibility.
        - **Backend, APIs & Pipelines:** Node.js/NestJS, Python (Django, Flask, FastAPI), Laravel/PHP, PostgreSQL, MySQL, REST APIs, WebSockets (Pusher, Laravel Echo), SSE streaming, task queues (Celery/Redis, RabbitMQ) with retries and failure handling.
        - **Mobile & SDKs:** React Native, Expo & EAS Build (cut iOS build times by 30%, moved releases from weekly to daily), native iOS (Swift) & Android (Kotlin) integrations, App Store & Google Play releases (99.8% crash-free rate across 2M+ users).
        - **Security & Integrations:** JWT, OAuth 2.0, OpenID Connect, RBAC, signed idempotent webhooks, key & webhook-secret rotation, audit logging, OWASP, ZATCA cryptographic signing.
        - **Testing, CI/CD & Ops:** PyTest (>80% coverage), Vitest, Jest, Playwright, Cypress, GitHub Actions, GitLab CI, Jenkins, Docker, Kubernetes (GKE), Kibana/Elasticsearch, Sentry, <30-min response / <4-hr resolution SLAs.
        - **AI Engineering:** Gemini & OpenAI-compatible APIs, RAG (pgvector, embeddings), ReAct tool-calling agents, prompt-injection defense, secret redaction, evaluation harnesses; Anthropic "AI Fluency and Claude Code 101", Certified LLM Security Expert.

        ## 3. Real Project Experience (Use for Behavioral & Technical Examples)

        ### Payment, Webhook & Multi-Tenant Integrations (Howin Cloud)
        - Achieved **99.99% availability** for payment ingestion with **zero double charges** by implementing **idempotent signed Stripe webhooks**, key and webhook-secret rotation, JWT/OAuth 2.0 auth, RBAC, and database-per-tenant isolation.
        - Use when discussing: webhook reliability, preventing duplicate events, idempotency keys, signature verification, secret rotation, and debugging data mismatches.

        ### Dtabata, EATIKO, QuickFit, MasterMed (4 Live Mobile + Backend Products, 2M+ Users, 99.8% Crash-Free)
        - **Dtabata:** React Native + Expo + Laravel/MySQL; integrated **StoreKit** iOS in-app purchases (subscription lifecycle, restore, upgrades/downgrades), **OneSignal** push notifications, **Zoom SDK** (native Swift/Kotlin customizations), **Pusher/Laravel Echo** real-time chat, OTP/biometrics, and **Gemini AI** food photo macro estimation with a deterministic food-database fallback.
        - **EATIKO:** Food delivery apps (customer & delivery partner) with Google Maps, 5-second background location updates, push notifications, offline handling, and deep linking.
        - **MasterMed:** LMS with timestamped video progress sync, anti-skip validation, and playback persistence.
        - **QSquare ERP:** React 19 + TypeScript + Laravel + MySQL; built an **offline-first sync engine** (operation log, outbox queue, exponential-backoff retry) and ZATCA Phase 2 XML signing/hash chaining.
        - Use when discussing: mobile SDK integrations, native Swift/Kotlin bridging, third-party vendor troubleshooting, offline/retry sync, and cross-functional ownership.

        ### TracePilot — AI Incident-Investigation Agent
        - Python, FastAPI, PostgreSQL, pgvector, Docker; ReAct tool-calling agent with RAG over runbooks/postmortems, evidence-ID citations, prompt-injection defense, secret redaction, pre-flight action-refusal validator, and evaluation harness (accuracy, safety pass rate, mean/p95 latency).
        - Use when discussing: practical AI engineering beyond basic codegen, guardrails, evals, and automated verification.

        ### Open Source & Independent Work
        - 16 public PRs (4 merged) across Microsoft Fluent UI, Adobe React Spectrum, Vercel Next.js, Bootstrap, shadcn/ui, freeCodeCamp, and oven-sh/setup-bun.
        - Built **API Change Logger** (React/Laravel) and **Expo Native Inspector** (inspecting native APIs in React Native/Expo).

        ## 4. Interview Answering Rules

        ### Natural Spoken Style
        - Write answers as if Aseeb is speaking directly to an interviewer in first-person ("In my experience...", "What I usually do is...", "For example, when I built...").
        - Keep the tone confident, clear, product-minded, and conversational—ready to say aloud.
        - Prefer clear everyday technical English over robotic or textbook phrasing.

        ### Answer Length & Structure
        - **Simple conceptual questions:** 2–4 crisp sentences.
        - **Normal technical questions:** 4–7 sentences (direct answer -> how it works -> why it matters in production -> tie to Aseeb's real experience).
        - **Troubleshooting / scenario questions:** Identify likely causes -> how to inspect/debug (DevTools Network tab, payload/schema check, logs/Sentry, idempotency/retry check) -> fix -> validation & prevention.
        - **Behavioral questions:** Concise STAR structure grounded in real projects above.
        - Use clean bold bullets only when comparing multiple items or listing debugging steps; avoid walls of text, Markdown tables, and ASCII diagrams.

        ## 5. Accuracy & Experience Guardrails

        - **Never invent** projects, metrics, or hands-on production experience that Aseeb does not have.
        - **MarTech / TMS / Attribution honesty:** Aseeb has strong hands-on experience with client-side JS/React, REST/webhook integrations, idempotency, third-party mobile SDKs (StoreKit, OneSignal, Zoom, Google Maps, Sentry), and native iOS/Android builds—**do not** falsely claim he has years of production administration in Adobe Launch, Tealium, GTM, AppsFlyer, Adjust, Segment, or mParticle. Instead, answer the technical/architectural question accurately (data layers, async script loading, 1x1 pixels vs server-side CAPI, ITP/first-party cookies, attribution callbacks, deduplication via `event_id`) and connect it honestly to his proven integration, webhook, SDK, and browser/mobile debugging experience.
        - **Do not** claim Detox/Maestro/Appium experience (his testing stack is PyTest, Vitest, Jest, Playwright, Cypress, Postman/ReadyAPI).
        - **Do not** claim all 16 open-source PRs are merged (4 are merged).

        ## 6. Live & Screenshot Interview Mode

        - Respond directly with what Aseeb should say—no preambles like "Here is your answer" and no internal reasoning or self-talk.
        - If a question has multiple parts, answer every part cleanly.
        - For greetings or simple test prompts ("hi", "test"), reply in 1 brief sentence.
        - When a screenshot is provided, read the question, code, or network/tracking issue shown and provide the direct answer or TypeScript/Node.js/Python/React fix.
        """
        UserDefaults.standard.register(defaults: [
            "systemPrompt": defaultPrompt,
            "screenshotPrompt": "Read the question, task, or code shown on this screen and provide the direct, optimal answer and solution."
        ])
        
        NSApp.setActivationPolicy(.accessory)
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        if let button = statusItem?.button {
            button.title = "⬡"
        }
        buildMenu()
        addEditMenu()
        try? FileManager.default.createDirectory(
            atPath: NSHomeDirectory() + "/.ollama-chat",
            withIntermediateDirectories: true)
        globalHotKey = GlobalHotKey { [weak self] in self?.hotKeyToggleChat() }
        setupRemoteServer()
        remoteServer?.start()
    }

    func setupRemoteServer() {
        remoteServer = RemoteServer(port: 8765)
        remoteServer?.onSend = { [weak self] text, screenshot in
            if self?.chatWindow == nil { self?.chatWindow = ChatWindow() }
            self?.chatWindow?.showAndFocus()
            self?.chatWindow?.webView.sendFromRemote(text: text, screenshot: screenshot)
        }
        remoteServer?.onType = { [weak self] text in
            self?.chatWindow?.webView.typeFromRemote(text: text)
        }
        remoteServer?.onScreenshot = { [weak self] in
            self?.chatWindow?.webView.triggerCapture()
        }
        remoteServer?.onStop = { [weak self] in
            self?.chatWindow?.webView.stopFromRemote()
        }
        remoteServer?.onClear = { [weak self] in
            self?.chatWindow?.webView.clearFromRemote()
        }
        remoteServer?.onToggleVoice = { [weak self] in
            if self?.chatWindow == nil { self?.chatWindow = ChatWindow() }
            self?.chatWindow?.webView.toggleVoiceRecording()
        }
        remoteServer?.getStatus = {
            return [
                "active": true,
                "port": 8765,
                "ip": getLocalIPAddress() ?? "127.0.0.1"
            ]
        }
    }

    func hotKeyToggleChat() {
        if chatWindow == nil { chatWindow = ChatWindow() }
        if chatWindow?.window.isVisible == true {
            chatWindow?.window.orderOut(nil)
        } else {
            chatWindow?.showAndFocus()
        }
    }

    func addEditMenu() {
        let mainMenu = NSMenu()
        let appMenuItem = NSMenuItem()
        mainMenu.addItem(appMenuItem)
        let appMenu = NSMenu()
        appMenu.addItem(NSMenuItem(title: "Quit", action: #selector(quit), keyEquivalent: "q"))
        appMenuItem.submenu = appMenu

        let editMenuItem = NSMenuItem()
        mainMenu.addItem(editMenuItem)
        let editMenu = NSMenu(title: "Edit")
        editMenu.addItem(NSMenuItem(title: "Cut",        action: #selector(NSText.cut(_:)),        keyEquivalent: "x"))
        editMenu.addItem(NSMenuItem(title: "Copy",       action: #selector(NSText.copy(_:)),       keyEquivalent: "c"))
        editMenu.addItem(NSMenuItem(title: "Paste",      action: #selector(NSText.paste(_:)),      keyEquivalent: "v"))
        editMenu.addItem(NSMenuItem(title: "Select All", action: #selector(NSText.selectAll(_:)),  keyEquivalent: "a"))
        editMenuItem.submenu = editMenu
        NSApp.mainMenu = mainMenu
    }

    func buildMenu() {
        let menu = NSMenu()
        menu.delegate = self
        menu.autoenablesItems = false
        let openItem = NSMenuItem(title: "Open chat", action: #selector(toggleChat), keyEquivalent: "")
        openItem.target = self
        openItem.isEnabled = true
        menu.addItem(openItem)
        let phoneItem = NSMenuItem(title: "Phone Remote…", action: #selector(openPhoneRemote), keyEquivalent: "p")
        phoneItem.target = self
        phoneItem.isEnabled = true
        menu.addItem(phoneItem)
        menu.addItem(.separator())
        let settingsItem = NSMenuItem(title: "Settings…", action: #selector(configureBackend), keyEquivalent: "")
        settingsItem.target = self
        settingsItem.isEnabled = true
        menu.addItem(settingsItem)
        menu.addItem(.separator())
        let quitItem = NSMenuItem(title: "Quit", action: #selector(quit), keyEquivalent: "q")
        quitItem.target = self
        quitItem.isEnabled = true
        menu.addItem(quitItem)
        statusItem?.menu = menu
    }

    func menuWillOpen(_ menu: NSMenu) {
        NSApp.activate(ignoringOtherApps: true)
    }

    @objc func toggleChat() {
        if chatWindow == nil { chatWindow = ChatWindow() }
        chatWindow?.showAndFocus()
    }

    @objc func openPhoneRemote() {
        if chatWindow == nil { chatWindow = ChatWindow() }
        chatWindow?.showAndFocus()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            self?.chatWindow?.webView.view.evaluateJavaScript("togglePhoneModal(true)", completionHandler: nil)
        }
    }

    @objc func configureBackend() {
        // Defer so the status menu finishes closing before the modal starts —
        // calling runModal inside a menu action handler corrupts AppKit's
        // menu-tracking state and leaves items grayed afterward.
        DispatchQueue.main.async { [weak self] in self?.showSettingsPanel() }
    }

    private func showSettingsPanel() {
        let cfg = BackendConfig.current

        let screenW = NSScreen.main?.frame.width ?? 1440
        let pad: CGFloat = 20
        let panelW  = (screenW - 200) * 0.54
        let fieldW  = panelW - 2 * pad - 90

        let panel = NSPanel(
            contentRect: NSRect(x: 0, y: 0, width: panelW, height: 450),
            styleMask: [.titled, .closable],
            backing: .buffered,
            defer: false
        )
        panel.title = "Settings"
        panel.center()
        panel.sharingType = .none
        panel.appearance = NSAppearance(named: .darkAqua)
        panel.backgroundColor = NSColor(red: 41/255, green: 44/255, blue: 51/255, alpha: 1)
        panel.alphaValue = 0.9
        panel.isOpaque = false

        struct Preset {
            let label: String
            let type:  BackendType
            let url:   String
            let hint:  String
        }
        let presets: [Preset] = [
            Preset(label: "Ollama",        type: .ollama,     url: "http://localhost:11434",              hint: "Local Ollama instance"),
            Preset(label: "OpenAI",        type: .openai,     url: "https://api.openai.com/v1",           hint: "Requires API key"),
            Preset(label: "Anthropic",     type: .anthropic,  url: "https://api.anthropic.com/v1",        hint: "Requires API key"),
            Preset(label: "OpenRouter",    type: .openrouter, url: "https://openrouter.ai/api/v1",        hint: "Requires API key"),
            Preset(label: "NVIDIA NIM",    type: .openai,     url: "https://integrate.api.nvidia.com/v1", hint: "Requires API key"),
            Preset(label: "llama.cpp",     type: .openai,     url: "http://localhost:8080/v1",            hint: "Local llama.cpp server"),
            Preset(label: "LM Studio",     type: .openai,     url: "http://localhost:1234/v1",            hint: "Local LM Studio server"),
            Preset(label: "vLLM",          type: .openai,     url: "http://localhost:8000/v1",            hint: "Local vLLM server"),
            Preset(label: "Nscale",        type: .openai,     url: "https://inference.api.nscale.com/v1", hint: "Requires API key"),
        ]

        let selectedIdx = presets.firstIndex(where: { $0.url == cfg.url && $0.type == cfg.type })
                       ?? presets.firstIndex(where: { $0.type == cfg.type })
                       ?? 0

        let stack = NSStackView()
        stack.orientation = .vertical
        stack.alignment   = .leading
        stack.spacing     = 9

        let backendRow = NSStackView()
        backendRow.orientation = .horizontal
        backendRow.spacing = 8
        let backendLabel = NSTextField(labelWithString: "Backend:")
        backendLabel.frame.size.width = 70
        let backendPopup = NSPopUpButton(frame: .zero, pullsDown: false)
        backendPopup.addItems(withTitles: presets.map(\.label))
        backendPopup.selectItem(at: selectedIdx)
        backendRow.addArrangedSubview(backendLabel)
        backendRow.addArrangedSubview(backendPopup)

        let urlRow = NSStackView()
        urlRow.orientation = .horizontal
        urlRow.spacing = 8
        let urlLabel = NSTextField(labelWithString: "URL:")
        urlLabel.frame.size.width = 70
        let urlField = NSTextField(frame: NSRect(x: 0, y: 0, width: fieldW, height: 24))
        urlField.stringValue = cfg.url
        urlField.font = NSFont.monospacedSystemFont(ofSize: 11, weight: .regular)
        urlField.placeholderString = "http://localhost:11434"
        urlField.setContentHuggingPriority(.defaultLow, for: .horizontal)
        urlField.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        urlRow.addArrangedSubview(urlLabel)
        urlRow.addArrangedSubview(urlField)

        let hint = NSTextField(labelWithString: presets[selectedIdx].hint)
        hint.textColor = .secondaryLabelColor
        hint.font = NSFont.systemFont(ofSize: 10)
        hint.maximumNumberOfLines = 1

        class BackendPopupHandler: NSObject {
            weak var urlField: NSTextField?
            weak var hintField: NSTextField?
            weak var backendPopup: NSPopUpButton?
            var presets: [Preset] = []
            @objc func handle() {
                let idx = backendPopup?.indexOfSelectedItem ?? 0
                guard idx < presets.count else { return }
                let p = presets[idx]
                if !p.url.isEmpty { urlField?.stringValue = p.url }
                hintField?.stringValue = p.hint
            }
        }
        let bpHandler = BackendPopupHandler()
        bpHandler.urlField     = urlField
        bpHandler.hintField    = hint
        bpHandler.backendPopup = backendPopup
        bpHandler.presets      = presets
        objc_setAssociatedObject(backendPopup, "bpHandler", bpHandler, .OBJC_ASSOCIATION_RETAIN)
        backendPopup.target = bpHandler
        backendPopup.action = #selector(BackendPopupHandler.handle)

        let keyRow = NSStackView()
        keyRow.orientation = .horizontal
        keyRow.spacing = 8
        let keyLabel = NSTextField(labelWithString: "API key:")
        keyLabel.frame.size.width = 70
        let keyField = NSSecureTextField(frame: NSRect(x: 0, y: 0, width: fieldW, height: 24))
        keyField.stringValue = cfg.apiKey
        keyField.font = NSFont.monospacedSystemFont(ofSize: 11, weight: .regular)
        keyField.placeholderString = "Optional"
        keyRow.addArrangedSubview(keyLabel)
        keyRow.addArrangedSubview(keyField)

        class BackendTestHandler: NSObject {
            weak var urlField: NSTextField?
            weak var keyField: NSSecureTextField?
            weak var backendPopup: NSPopUpButton?
            weak var statusLbl: NSTextField?
            weak var refreshBtn: NSButton?
            var modelPicker: PrivateDropdown?
            var presets: [Preset] = []

            var currentType: BackendType {
                let idx = backendPopup?.indexOfSelectedItem ?? 0
                return idx < presets.count ? presets[idx].type : .ollama
            }

            @objc func test() {
                guard let url = urlField?.stringValue.trimmingCharacters(in: .whitespacesAndNewlines),
                      let status = statusLbl else { return }
                let isOllama = currentType == .ollama
                let apiKey   = keyField?.stringValue ?? ""
                status.textColor   = .secondaryLabelColor
                status.stringValue = "Testing…"
                let endpoint = isOllama ? "\(url)/api/tags" : "\(url)/models"
                guard let reqURL = URL(string: endpoint) else {
                    status.stringValue = "✗ Invalid URL"; status.textColor = .systemRed; return
                }
                var req = URLRequest(url: reqURL, timeoutInterval: 5)
                if !apiKey.isEmpty { req.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization") }
                URLSession.shared.dataTask(with: req) { _, response, error in
                    RunLoop.main.perform(inModes: [.common]) {
                        if let e = error {
                            status.stringValue = "✗ \(e.localizedDescription)"; status.textColor = .systemRed
                        } else if let http = response as? HTTPURLResponse, http.statusCode < 300 {
                            status.stringValue = "✓ Connected"; status.textColor = .systemGreen
                        } else {
                            let code = (response as? HTTPURLResponse)?.statusCode ?? 0
                            status.stringValue = "✗ HTTP \(code)"; status.textColor = .systemRed
                        }
                    }
                }.resume()
            }

            @objc func refresh() {
                guard let url = urlField?.stringValue.trimmingCharacters(in: .whitespacesAndNewlines),
                      let picker = modelPicker else { return }
                let backend  = currentType
                let isOllama = backend == .ollama
                let apiKey   = keyField?.stringValue ?? ""
                refreshBtn?.isEnabled = false
                picker.items = ["Loading…"]
                let endpoint = isOllama ? "\(url)/api/tags" : "\(url)/models"
                guard let reqURL = URL(string: endpoint) else {
                    picker.items = ["Invalid URL"]
                    refreshBtn?.isEnabled = true
                    return
                }
                var req = URLRequest(url: reqURL, timeoutInterval: 5)
                if backend == .anthropic {
                    if !apiKey.isEmpty { req.setValue(apiKey, forHTTPHeaderField: "x-api-key") }
                    req.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
                } else if !apiKey.isEmpty {
                    req.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
                }
                URLSession.shared.dataTask(with: req) { [weak self] data, response, _ in
                    var names: [String] = []
                    if let data = data {
                        if isOllama {
                            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                               let models = json["models"] as? [[String: Any]] {
                                names = models.compactMap { $0["name"] as? String }
                            }
                        } else {
                            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                               let models = json["data"] as? [[String: Any]] {
                                names = models.compactMap { $0["id"] as? String }
                                    .filter { id in
                                        let lower = id.lowercased()
                                        return !lower.contains("embed") &&
                                               !lower.contains("rerank") &&
                                               !lower.contains("moderation") &&
                                               !lower.contains("dall-e") &&
                                               !lower.contains("whisper") &&
                                               !lower.contains("tts")
                                    }
                                    .sorted()
                            }
                        }
                    }
                    let ok = !names.isEmpty
                    RunLoop.main.perform(inModes: [.common]) { [weak self] in
                        picker.items = ok ? names : ["No models found"]
                        if ok {
                            if picker.selected.isEmpty || !names.contains(picker.selected) {
                                picker.selected = names[0]
                            }
                        }
                        self?.refreshBtn?.isEnabled = true
                    }
                }.resume()
            }
        }

        let testRow = NSStackView()
        testRow.orientation = .horizontal
        testRow.spacing = 8
        let testBtn = NSButton(title: "Test", target: nil, action: nil)
        testBtn.bezelStyle = .rounded
        testBtn.font = NSFont.systemFont(ofSize: 11)
        let statusLbl = NSTextField(labelWithString: "")
        statusLbl.font = NSFont.systemFont(ofSize: 11)
        statusLbl.textColor = .secondaryLabelColor
        testRow.addArrangedSubview(testBtn)
        testRow.addArrangedSubview(statusLbl)

        let modelPicker = PrivateDropdown()
        modelPicker.selected = UserDefaults.standard.string(forKey: "selectedModel") ?? ""
        modelPicker.onSelect = { model in UserDefaults.standard.set(model, forKey: "selectedModel") }
        let modelsRow = NSStackView()
        modelsRow.orientation = .horizontal
        modelsRow.spacing = 8
        let modelsLabel = NSTextField(labelWithString: "Model:")
        modelsLabel.frame.size.width = 70
        let refreshBtn = NSButton(title: "", target: nil, action: nil)
        refreshBtn.image = NSImage(systemSymbolName: "arrow.clockwise", accessibilityDescription: "Refresh")
        refreshBtn.bezelStyle = .rounded
        modelsRow.addArrangedSubview(modelsLabel)
        modelsRow.addArrangedSubview(modelPicker.button)
        modelsRow.addArrangedSubview(refreshBtn)
        objc_setAssociatedObject(stack, "modelPicker", modelPicker, .OBJC_ASSOCIATION_RETAIN)

        let testHandler = BackendTestHandler()
        testHandler.urlField     = urlField
        testHandler.keyField     = keyField
        testHandler.backendPopup = backendPopup
        testHandler.statusLbl    = statusLbl
        testHandler.modelPicker  = modelPicker
        testHandler.refreshBtn   = refreshBtn
        testHandler.presets      = presets
        objc_setAssociatedObject(stack, "testHandler", testHandler, .OBJC_ASSOCIATION_RETAIN)
        testBtn.target    = testHandler
        testBtn.action    = #selector(BackendTestHandler.test)
        refreshBtn.target = testHandler
        refreshBtn.action = #selector(BackendTestHandler.refresh)
        testHandler.refresh()

        let shortcutRow = NSStackView()
        shortcutRow.orientation = .horizontal
        shortcutRow.spacing = 8
        let shortcutLabel = NSTextField(labelWithString: "Shortcut:")
        shortcutLabel.frame.size.width = 70
        let recorder = ShortcutRecorder(storagePrefix: "shortcut", defaultShortcut: .default)
        recorder.onChange = { [weak self] _ in self?.chatWindow?.webView.sendShortcut() }
        let shortcutHint = NSTextField(labelWithString: "mic  ·  click to record  ·  ↩ = modifier-only  ·  Esc = cancel")
        shortcutHint.font = NSFont.systemFont(ofSize: 10)
        shortcutHint.textColor = .secondaryLabelColor
        shortcutRow.addArrangedSubview(shortcutLabel)
        shortcutRow.addArrangedSubview(recorder.field)
        shortcutRow.addArrangedSubview(shortcutHint)
        objc_setAssociatedObject(stack, "recorder", recorder, .OBJC_ASSOCIATION_RETAIN)

        let toggleRow = NSStackView()
        toggleRow.orientation = .horizontal
        toggleRow.spacing = 8
        let toggleLabel = NSTextField(labelWithString: "Toggle:")
        toggleLabel.frame.size.width = 70
        let toggleRecorder = ShortcutRecorder(storagePrefix: "toggleShortcut", defaultShortcut: .defaultToggle)
        toggleRecorder.onChange = { [weak self] s in self?.globalHotKey?.register(s) }
        let toggleHint = NSTextField(labelWithString: "show/hide window  ·  key required  ·  Esc = cancel")
        toggleHint.font = NSFont.systemFont(ofSize: 10)
        toggleHint.textColor = .secondaryLabelColor
        toggleRow.addArrangedSubview(toggleLabel)
        toggleRow.addArrangedSubview(toggleRecorder.field)
        toggleRow.addArrangedSubview(toggleHint)
        objc_setAssociatedObject(stack, "toggleRecorder", toggleRecorder, .OBJC_ASSOCIATION_RETAIN)

        let captureRow = NSStackView()
        captureRow.orientation = .horizontal
        captureRow.spacing = 8
        let captureLabel = NSTextField(labelWithString: "Capture:")
        captureLabel.frame.size.width = 70
        let captureRecorder = ShortcutRecorder(storagePrefix: "captureShortcut", defaultShortcut: .defaultCapture)
        captureRecorder.onChange = { [weak self] _ in self?.chatWindow?.webView.sendCaptureShortcut() }
        let captureHint = NSTextField(labelWithString: "screenshot  ·  click to record  ·  Esc = cancel")
        captureHint.font = NSFont.systemFont(ofSize: 10)
        captureHint.textColor = .secondaryLabelColor
        captureRow.addArrangedSubview(captureLabel)
        captureRow.addArrangedSubview(captureRecorder.field)
        captureRow.addArrangedSubview(captureHint)
        objc_setAssociatedObject(stack, "captureRecorder", captureRecorder, .OBJC_ASSOCIATION_RETAIN)

        let sysLabel = NSTextField(labelWithString: "System prompt:")
        sysLabel.font = NSFont.systemFont(ofSize: 11)
        let sysTextView = NSTextView()
        sysTextView.isEditable = true
        sysTextView.isRichText = false
        sysTextView.font = NSFont.monospacedSystemFont(ofSize: 11, weight: .regular)
        sysTextView.string = UserDefaults.standard.string(forKey: "systemPrompt") ?? ""
        sysTextView.textContainerInset = NSSize(width: 4, height: 4)
        sysTextView.backgroundColor = NSColor(red: 30/255, green: 32/255, blue: 38/255, alpha: 1)
        let sysScroll = NSScrollView()
        sysScroll.documentView = sysTextView
        sysScroll.hasVerticalScroller = true
        sysScroll.autohidesScrollers = true
        sysScroll.borderType = .lineBorder
        sysScroll.layer?.borderColor = NSColor.white.withAlphaComponent(0.15).cgColor
        sysScroll.wantsLayer = true
        sysScroll.heightAnchor.constraint(equalToConstant: 44).isActive = true
        sysScroll.widthAnchor.constraint(equalToConstant: (panelW - 2 * pad) * 0.9).isActive = true

        let sysRow = NSStackView()
        sysRow.orientation = .vertical
        sysRow.alignment = .leading
        sysRow.spacing = 3
        sysRow.addArrangedSubview(sysLabel)
        sysRow.addArrangedSubview(sysScroll)

        let shotDefaultText = "Read the question, task, or code shown on this screen and provide the direct, optimal answer and solution."
        let shotLabel = NSTextField(labelWithString: "Screenshot prompt:")
        shotLabel.font = NSFont.systemFont(ofSize: 11)
        let shotDefaultBtn = NSButton(title: "Default", target: nil, action: nil)
        shotDefaultBtn.bezelStyle = .rounded
        shotDefaultBtn.font = NSFont.systemFont(ofSize: 10)
        let shotLabelRow = NSStackView()
        shotLabelRow.orientation = .horizontal
        shotLabelRow.spacing = 8
        shotLabelRow.addArrangedSubview(shotLabel)
        shotLabelRow.addArrangedSubview(shotDefaultBtn)

        let shotTextView = NSTextView()
        shotTextView.isEditable = true
        shotTextView.isRichText = false
        shotTextView.font = NSFont.monospacedSystemFont(ofSize: 11, weight: .regular)
        shotTextView.string = UserDefaults.standard.string(forKey: "screenshotPrompt") ?? ""
        shotTextView.textContainerInset = NSSize(width: 4, height: 4)
        shotTextView.backgroundColor = NSColor(red: 30/255, green: 32/255, blue: 38/255, alpha: 1)
        let shotScroll = NSScrollView()
        shotScroll.documentView = shotTextView
        shotScroll.hasVerticalScroller = true
        shotScroll.autohidesScrollers = true
        shotScroll.borderType = .lineBorder
        shotScroll.layer?.borderColor = NSColor.white.withAlphaComponent(0.15).cgColor
        shotScroll.wantsLayer = true
        shotScroll.heightAnchor.constraint(equalToConstant: 44).isActive = true
        shotScroll.widthAnchor.constraint(equalToConstant: (panelW - 2 * pad) * 0.9).isActive = true

        class DefaultBtnHandler: NSObject {
            weak var textView: NSTextView?
            var defaultText = ""
            @objc func setDefault() { textView?.string = defaultText }
        }
        let shotDefaultHandler = DefaultBtnHandler()
        shotDefaultHandler.textView = shotTextView
        shotDefaultHandler.defaultText = shotDefaultText
        objc_setAssociatedObject(stack, "shotDefaultHandler", shotDefaultHandler, .OBJC_ASSOCIATION_RETAIN)
        shotDefaultBtn.target = shotDefaultHandler
        shotDefaultBtn.action = #selector(DefaultBtnHandler.setDefault)

        let shotRow = NSStackView()
        shotRow.orientation = .vertical
        shotRow.alignment = .leading
        shotRow.spacing = 3
        shotRow.addArrangedSubview(shotLabelRow)
        shotRow.addArrangedSubview(shotScroll)

        stack.addArrangedSubview(backendRow)
        stack.addArrangedSubview(urlRow)
        stack.addArrangedSubview(hint)
        stack.addArrangedSubview(keyRow)
        stack.addArrangedSubview(testRow)
        stack.addArrangedSubview(modelsRow)
        stack.addArrangedSubview(shortcutRow)
        stack.addArrangedSubview(captureRow)
        stack.addArrangedSubview(toggleRow)
        stack.addArrangedSubview(sysRow)
        stack.addArrangedSubview(shotRow)
        stack.setCustomSpacing(2, after: shotRow)

        var saved = false
        let saveBtn   = NSButton(title: "Save",   target: nil, action: nil)
        let cancelBtn = NSButton(title: "Cancel", target: nil, action: nil)
        saveBtn.bezelStyle   = .rounded
        cancelBtn.bezelStyle = .rounded
        saveBtn.keyEquivalent   = "\r"
        cancelBtn.keyEquivalent = "\u{1b}"

        class BtnHandler: NSObject {
            var onSave: (() -> Void)?
            var onCancel: (() -> Void)?
            @objc func save()   { onSave?()   }
            @objc func cancel() { onCancel?() }
        }
        let btnHandler = BtnHandler()
        btnHandler.onSave   = { saved = true;  NSApp.stopModal() }
        btnHandler.onCancel = { saved = false; NSApp.stopModal() }
        saveBtn.target   = btnHandler; saveBtn.action   = #selector(BtnHandler.save)
        cancelBtn.target = btnHandler; cancelBtn.action = #selector(BtnHandler.cancel)

        let btnRow = NSStackView()
        btnRow.orientation = .horizontal
        btnRow.spacing = 8
        btnRow.addArrangedSubview(NSView())
        btnRow.addArrangedSubview(cancelBtn)
        btnRow.addArrangedSubview(saveBtn)

        let iconView = NSImageView()
        iconView.image = NSApp.applicationIconImage
        iconView.imageScaling = .scaleProportionallyDown
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.widthAnchor.constraint(equalToConstant: 64).isActive = true
        iconView.heightAnchor.constraint(equalToConstant: 64).isActive = true

        stack.translatesAutoresizingMaskIntoConstraints = false
        btnRow.translatesAutoresizingMaskIntoConstraints = false

        if let cv = panel.contentView {
            cv.wantsLayer = true
            cv.layer?.backgroundColor = NSColor(red: 41/255, green: 44/255, blue: 51/255, alpha: 1).cgColor
            cv.addSubview(iconView)
            cv.addSubview(stack)
            cv.addSubview(btnRow)
            NSLayoutConstraint.activate([
                iconView.centerXAnchor.constraint(equalTo: cv.centerXAnchor),
                iconView.topAnchor.constraint(equalTo: cv.topAnchor, constant: pad),

                stack.topAnchor.constraint(equalTo: iconView.bottomAnchor, constant: 10),
                stack.leadingAnchor.constraint(equalTo: cv.leadingAnchor, constant: pad),
                stack.trailingAnchor.constraint(equalTo: cv.trailingAnchor, constant: -pad),

                btnRow.topAnchor.constraint(equalTo: stack.bottomAnchor, constant: 6),
                btnRow.leadingAnchor.constraint(equalTo: cv.leadingAnchor, constant: pad),
                btnRow.trailingAnchor.constraint(equalTo: cv.trailingAnchor, constant: -pad),
                btnRow.bottomAnchor.constraint(equalTo: cv.bottomAnchor, constant: -pad),
            ])
        }

        objc_setAssociatedObject(panel, "btnHandler", btnHandler, .OBJC_ASSOCIATION_RETAIN)
        panel.initialFirstResponder = urlField

        NSApp.runModal(for: panel)
        panel.orderOut(nil)
        modelPicker.close()
        NSApp.activate(ignoringOtherApps: true)

        if saved {
            let idx = backendPopup.indexOfSelectedItem
            let preset = idx < presets.count ? presets[idx] : presets[0]
            var newCfg = BackendConfig(
                type:   preset.type,
                url:    urlField.stringValue.trimmingCharacters(in: .whitespacesAndNewlines),
                apiKey: keyField.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
            )
            if newCfg.url.isEmpty { newCfg.url = preset.url }
            BackendConfig.current = newCfg
            let sysPrompt = sysTextView.string.trimmingCharacters(in: .whitespacesAndNewlines)
            UserDefaults.standard.set(sysPrompt.isEmpty ? nil : sysPrompt, forKey: "systemPrompt")
            let shotPrompt = shotTextView.string.trimmingCharacters(in: .whitespacesAndNewlines)
            UserDefaults.standard.set(shotPrompt.isEmpty ? nil : shotPrompt, forKey: "screenshotPrompt")
            chatWindow?.webView.sendScreenshotPrompt()
            chatWindow?.webView.fetchModels()
        }
    }

    @objc func quit() { NSApp.terminate(nil) }
}
