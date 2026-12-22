cask "vesta" do
  version "0.7.0"
  sha256 "633d630bc3076961c1b8aa68db7795ed96d6c2ba6590060aeb2c5371e63d5301"

  url "https://github.com/mhandschuh/vesta-release/releases/download/v#{version}/Vesta-#{version}.zip"
  name "Vesta"
  desc "Lists, to-dos with reminders and shopping lists, the same as on the phone"
  homepage "https://github.com/mhandschuh/vesta-release"

  depends_on macos: :sonoma
  depends_on arch: :arm64
  app "Vesta.app"

  # Signed with a self-signed certificate, not notarized by Apple: let macOS open it without the
  # "unverified developer" block.
  quarantined = "#{appdir}/Vesta.app"
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", quarantined]
  end

  zap trash: [
    "~/Library/Application Support/dev.vesta.desktop",
  ]
end
