cask "mercury-helper" do
  version "0.2.1"
  sha256 "4abd298d2d6f28b2b452ee2751af687d0d4c8bf57ecbfcd77d44fbf365616194"

  url "https://github.com/mhandschuh/mercury-helper-release/releases/download/v#{version}/mercury-helper-#{version}.zip"
  name "Mercury Helper"
  desc "Mercury's helper: the phone deck's buttons and mixer for this Mac"
  homepage "https://github.com/mhandschuh/mercury-helper-release"

  depends_on macos: :sonoma
  depends_on arch: :arm64
  app "Mercury Helper.app"
  binary "#{appdir}/Mercury Helper.app/Contents/MacOS/mercury-helper"

  # Signed with a self-signed certificate, not notarized by Apple: let macOS open it without the
  # "unverified developer" block.
  quarantined = "#{appdir}/Mercury Helper.app"
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", quarantined]
  end

  zap trash: [
    "~/Library/Application Support/Mercury",
  ]
end
