cask "draupnir" do
  version "0.1.0"
  sha256 "ab2b9fbf9dc0374105e4240e0afa979543e198faad96f14bb88c16f2e09e4b4a"

  url "https://github.com/mhandschuh/draupnir-release/releases/download/v#{version}/Draupnir-#{version}.zip"
  name "Draupnir"
  desc "Backs up the workspace to a Proxmox Backup Server from the menu bar"
  homepage "https://github.com/mhandschuh/draupnir-release"

  depends_on macos: :sonoma
  depends_on arch: :arm64
  app "Draupnir.app"

  # Signed with a self-signed certificate, not notarized by Apple: let macOS open it without the
  # "unverified developer" block.
  # Homebrew runs these steps in a sandbox that may write to the Applications folder.
  quarantined = "#{appdir}/Draupnir.app"
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", quarantined]
  end

  # Starts at login once it has been opened (it registers itself as a login item).
  caveats "Open Draupnir once; from then on it starts at login."

  zap trash: [
    "~/Library/Application Support/Draupnir",
  ]
end
