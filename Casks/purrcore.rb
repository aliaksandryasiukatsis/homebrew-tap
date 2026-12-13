cask "purrcore" do
  version "0.9.0"
  sha256 "6410eac217b89e2f0e59bfda17543a36e7c6f0406d5cdbc5a8c82f9d7a584697"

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
