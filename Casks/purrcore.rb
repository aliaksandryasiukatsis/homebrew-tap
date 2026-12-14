cask "purrcore" do
  version "0.9.1"
  sha256 "a2e5d83963fa3d88df695d3a07af435be05bb3c436128e685ee196f65413da98"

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
