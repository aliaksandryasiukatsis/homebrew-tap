cask "purrcore" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.2"
  sha256 arm:   "036f79d70703c5ed800146146beecebcc1cd75a964cbef0e8c31635996c0f9e9",
         intel: "0cc0f5bed89a03dbe043e384aef6d996ec1bd7de5982b2ee16fb6925e5481e08"

  url "https://github.com/aliaksandryasiukatsis/purrcore/releases/download/v#{version}/PurrCore-#{version}-macos-#{arch}.zip"
  name "PurrCore"
  desc "Keep your own pet in your macOS menu bar + CPU/GPU/RAM/SSD, USB-C/EDID & Services/Tunnels monitor"
  homepage "https://github.com/aliaksandryasiukatsis/purrcore"

  depends_on macos: ">= :sonoma"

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
