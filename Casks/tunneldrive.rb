cask "tunneldrive" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "26df1080d7ccd28634e0a356aff4d819a8ceec74cca3b8dbb31ef4d1a261eaaf",
         intel: "b6dde2f97611ed16af1939a6afd028e8b3d2b187bab81776dbd0310b21492dbc"

  url "https://github.com/shubhranka/tunneldrive/releases/download/v#{version}/TunnelDrive_#{version}_#{arch}.dmg"
  name "TunnelDrive"
  desc "AI terminal"
  homepage "https://github.com/shubhranka/tunneldrive"

  # Releases are marked as pre-releases, which the default strategy skips.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  depends_on :macos

  app "TunnelDrive.app"

  # The builds aren't signed or notarized yet, so Gatekeeper would block the app.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/TunnelDrive.app"],
        writable_paths: ["{{appdir}}/TunnelDrive.app"]
  end

  zap trash: [
    "~/Library/Application Support/dev.tunneldrive.app",
    "~/Library/Caches/dev.tunneldrive.app",
    "~/Library/Saved Application State/dev.tunneldrive.app.savedState",
    "~/Library/WebKit/dev.tunneldrive.app",
  ]
end
