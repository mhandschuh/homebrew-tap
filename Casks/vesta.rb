cask "vesta" do
  version "0.6.0"
  sha256 "bb1d070bb144b26113e14bba1c8587c72ca062deb484bbe12e1521448b41386a"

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
