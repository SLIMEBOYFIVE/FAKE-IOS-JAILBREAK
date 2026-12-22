import Foundation
import UIKit
import Combine

@MainActor
class JailbreakSimulator: ObservableObject {
    enum State {
        case idle
        case running
        case success
        case failed
    }
    
    @Published var state: State = .idle
    @Published var progress: Double = 0.0
    @Published var currentStage: String = ""
    @Published var logs: [String] = []
    
    let deviceModel: String
    let iosVersion: String
    let deviceName: String
    
    private var task: Task<Void, Never>?
    
    init() {
        self.deviceModel = UIDevice.current.model
        self.iosVersion = UIDevice.current.systemVersion
        self.deviceName = UIDevice.current.name
    }
    
    func start() {
        guard state == .idle || state == .failed else { return }
        
        state = .running
        progress = 0
        logs = []
        currentStage = "Initializing..."
        
        task = Task {
            await runSimulation()
        }
    }
    
    func reset() {
        task?.cancel()
        state = .idle
        progress = 0
        logs = []
        currentStage = ""
    }
    
    private func runSimulation() async {
        let stages: [(String, Double, [String])] = [
            ("Detecting device...", 0.08, [
                "[*] Starting FakeJailbreak v1.0",
                "[*] Gathering device information...",
                "[+] Model: \(deviceModel)",
                "[+] iOS: \(iosVersion)",
                "[+] Detected arm64e architecture"
            ]),
            ("Checking compatibility...", 0.15, [
                "[*] Checking for supported exploits...",
                "[+] Found potential entry points",
                "[+] Kernel cache mapped"
            ]),
            ("Exploiting kernel...", 0.35, [
                "[*] Attempting kernel read/write...",
                "[*] Bypassing PAC...",
                "[+] tfp0 obtained (simulated)",
                "[+] Kernel base resolved"
            ]),
            ("Patching security...", 0.55, [
                "[*] Patching AMFI...",
                "[*] Disabling code signing enforcement...",
                "[+] Sandbox escape (fake)",
                "[+] PPL bypassed (simulated)"
            ]),
            ("Installing bootstrap...", 0.75, [
                "[*] Extracting bootstrap...",
                "[*] Setting up root filesystem...",
                "[+] /var/jb prepared",
                "[+] Launch daemons registered"
            ]),
            ("Finalizing...", 0.92, [
                "[*] Respringing SpringBoard...",
                "[*] Loading substrate...",
                "[+] All patches applied",
                "[+] Jailbreak complete (fake)"
            ]),
            ("Done", 1.0, [
                "[+]",
                "[+] Device is now (fake) jailbroken",
                "[+] Enjoy your imaginary freedom"
            ])
        ]
        
        for (stageName, targetProgress, stageLogs) in stages {
            if Task.isCancelled { return }
            
            currentStage = stageName
            
            for log in stageLogs {
                if Task.isCancelled { return }
                logs.append(log)
                try? await Task.sleep(nanoseconds: UInt64.random(in: 180_000_000...420_000_000))
            }
            
            // Smooth progress animation
            let steps = 8
            let start = progress
            let delta = targetProgress - start
            for i in 1...steps {
                if Task.isCancelled { return }
                progress = start + (delta * Double(i) / Double(steps))
                try? await Task.sleep(nanoseconds: 40_000_000)
            }
        }
        
        if !Task.isCancelled {
            currentStage = "Jailbreak Successful"
            try? await Task.sleep(nanoseconds: 600_000_000)
            state = .success
        }
    }
}
