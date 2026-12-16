cask "cadence" do
  version "0.5.0"
  sha256 "1adbc905943249f824e1152fef71a9970781dcde6273dc421f680e9769c5efb6"

  url "https://github.com/aliaksandryasiukatsis/cadence-macos/releases/download/v#{version}/Cadence-#{version}-macos-arm64.zip"
  name "Cadence"
  desc "Native macOS workspace for Apple Music and RSS podcasts with unified queue"
  homepage "https://github.com/aliaksandryasiukatsis/cadence-macos"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Cadence.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Cadence.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    Cadence is ad-hoc signed (not Apple-notarized).
    If macOS Gatekeeper blocks first launch:
      1. Click "Done" -> System Settings -> Privacy & Security -> "Open Anyway"
      2. Or run: xattr -dr com.apple.quarantine "/Applications/Cadence.app"
  EOS
end
