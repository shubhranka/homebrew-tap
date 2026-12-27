cask "tunneldrive" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "e04819d44a380b770ff1437d56d53fc117421f8008105b1865d79bd4395b220d",
         intel: "ffc8ea5b5e0d3e85c2bdddb95cce378de91040cf351b39a1977b9363a6f9a2d8"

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
