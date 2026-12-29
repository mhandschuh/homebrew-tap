cask "mercury-helper" do
  version "0.2.0"
  sha256 "051ba331e04fe569e65035b220d2eeffcba3b496d6e3ad41787c4176ef7c5607"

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
