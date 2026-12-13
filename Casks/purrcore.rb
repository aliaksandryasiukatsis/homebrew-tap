cask "purrcore" do
  version "0.9.0"
  sha256 "caf591b321af35cadf540bba743a49452bb5e93ae385e8ef4cca40c4f9feb683"

  url "https://github.com/aliaksandryasiukatsis/purrcore/releases/download/v#{version}/PurrCore-#{version}-macos-arm64.zip"
  name "PurrCore"
  desc "Keep your own pet in your macOS menu bar + CPU/GPU/RAM/SSD, USB-C/EDID & Services/Tunnels monitor"
  homepage "https://github.com/aliaksandryasiukatsis/purrcore"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "PurrCore.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/PurrCore.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    PurrCore is ad-hoc signed (not Apple-notarized).
    If macOS Gatekeeper blocks first launch:
      1. Click "Done" -> System Settings -> Privacy & Security -> "Open Anyway"
      2. Or run: xattr -dr com.apple.quarantine "/Applications/PurrCore.app"
  EOS
end
