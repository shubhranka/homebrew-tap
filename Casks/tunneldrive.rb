cask "tunneldrive" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "1848bea84a269016a7a0d8408f0a6e437d13c590fbddd450810431a84806616f",
         intel: "603fd603c0da0db40f569083dfc846b148a320f1ff5b0f7c72c81cfb605b13e4"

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
