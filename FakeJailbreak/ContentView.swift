import SwiftUI

struct ContentView: View {
    @StateObject private var simulator = JailbreakSimulator()
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color(red: 0.05, green: 0.05, blue: 0.12),
                    Color(red: 0.08, green: 0.02, blue: 0.15)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                header
                
                Spacer()
                
                // Main content based on state
                switch simulator.state {
                case .idle:
                    idleView
                case .running:
                    runningView
                case .success:
                    successView
                case .failed:
                    failedView
                }
                
                Spacer()
                
                // Footer
                footer
            }
            .padding()
        }
    }
    
    // MARK: - Header
    private var header: some View {
        VStack(spacing: 8) {
            Text("FAKE JAILBREAK")
                .font(.system(size: 28, weight: .black, design: .rounded))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.purple, .pink, .orange],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
            
            Text("Simulator · Not Real")
                .font(.caption)
                .foregroundColor(.secondary)
                .tracking(2)
        }
        .padding(.top, 20)
    }
    
    // MARK: - Idle
    private var idleView: some View {
        VStack(spacing: 30) {
            deviceInfoCard
            
            Button(action: {
                simulator.start()
            }) {
                HStack {
                    Image(systemName: "bolt.fill")
                    Text("Jailbreak")
                        .fontWeight(.bold)
                }
                .font(.title2)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(
                    LinearGradient(
                        colors: [Color.purple, Color.pink],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .foregroundColor(.white)
                .cornerRadius(16)
                .shadow(color: .purple.opacity(0.5), radius: 15, y: 5)
            }
            .padding(.horizontal)
        }
    }
    
    // MARK: - Running
    private var runningView: some View {
        VStack(spacing: 24) {
            // Progress circle
            ZStack {
                Circle()
                    .stroke(Color.white.opacity(0.1), lineWidth: 12)
                    .frame(width: 140, height: 140)
                
                Circle()
                    .trim(from: 0, to: simulator.progress)
                    .stroke(
                        LinearGradient(
                            colors: [.purple, .pink, .orange],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        style: StrokeStyle(lineWidth: 12, lineCap: .round)
                    )
                    .frame(width: 140, height: 140)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut(duration: 0.4), value: simulator.progress)
                
                VStack {
                    Text("\(Int(simulator.progress * 100))%")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                    Text("Jailbreaking")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            // Current stage
            Text(simulator.currentStage)
                .font(.headline)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            // Log console
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 6) {
                        ForEach(Array(simulator.logs.enumerated()), id: \.offset) { index, log in
                            Text(log)
                                .font(.system(.caption, design: .monospaced))
                                .foregroundColor(logColor(for: log))
                                .id(index)
                        }
                    }
                    .padding(12)
                }
                .frame(height: 180)
                .background(Color.black.opacity(0.4))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
                .onChange(of: simulator.logs.count) { _ in
                    if let last = simulator.logs.indices.last {
                        withAnimation {
                            proxy.scrollTo(last, anchor: .bottom)
                        }
                    }
                }
            }
            .padding(.horizontal)
        }
    }
    
    // MARK: - Success
    private var successView: some View {
        VStack(spacing: 28) {
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 80))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.green, .mint],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .shadow(color: .green.opacity(0.5), radius: 20)
            
            Text("Jailbroken!")
                .font(.system(size: 36, weight: .black, design: .rounded))
                .foregroundColor(.white)
            
            Text("Your device is now (fake) jailbroken.\nThis is only a simulation.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            
            VStack(spacing: 12) {
                fakeInstallButton(title: "Install Sileo", icon: "shippingbox.fill")
                fakeInstallButton(title: "Install Cydia", icon: "cube.box.fill")
                fakeInstallButton(title: "Install Zebra", icon: "hare.fill")
            }
            .padding(.horizontal)
            
            Button("Reset Simulator") {
                simulator.reset()
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
            .padding(.top, 8)
        }
    }
    
    // MARK: - Failed (rarely used)
    private var failedView: some View {
        VStack(spacing: 20) {
            Image(systemName: "xmark.octagon.fill")
                .font(.system(size: 70))
                .foregroundColor(.red)
            
            Text("Jailbreak Failed")
                .font(.title.bold())
            
            Text("Something went wrong (intentionally).\nThis is still just a fake.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            Button("Try Again") {
                simulator.reset()
            }
            .buttonStyle(.borderedProminent)
            .tint(.purple)
        }
    }
    
    // MARK: - Device Info Card
    private var deviceInfoCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Label("Device Information", systemImage: "iphone")
                .font(.headline)
                .foregroundColor(.purple)
            
            infoRow(title: "Model", value: simulator.deviceModel)
            infoRow(title: "iOS Version", value: simulator.iosVersion)
            infoRow(title: "Device Name", value: simulator.deviceName)
            infoRow(title: "Architecture", value: "arm64e")
            infoRow(title: "Status", value: "Not Jailbroken")
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.06))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
        .padding(.horizontal)
    }
    
    private func infoRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
                .foregroundColor(.white)
        }
        .font(.subheadline)
    }
    
    private func fakeInstallButton(title: String, icon: String) -> some View {
        Button(action: {}) {
            HStack {
                Image(systemName: icon)
                Text(title)
                Spacer()
                Text("Fake")
                    .font(.caption2)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color.orange.opacity(0.3))
                    .cornerRadius(6)
            }
            .padding()
            .background(Color.white.opacity(0.08))
            .cornerRadius(12)
            .foregroundColor(.white)
        }
        .disabled(true)
    }
    
    private var footer: some View {
        Text("This app cannot jailbreak any device")
            .font(.caption2)
            .foregroundColor(.secondary.opacity(0.6))
            .padding(.bottom, 8)
    }
    
    private func logColor(for log: String) -> Color {
        if log.contains("[+]") || log.contains("success") || log.contains("done") {
            return .green
        } else if log.contains("[!]") || log.contains("warn") {
            return .orange
        } else if log.contains("[-]") || log.contains("error") {
            return .red
        } else {
            return .white.opacity(0.8)
        }
    }
}

#Preview {
    ContentView()
}
