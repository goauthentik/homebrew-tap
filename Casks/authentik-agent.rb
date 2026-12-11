cask "authentik-agent" do
  version "0.75.1"
  sha256 "ea71565e1baf5ec33ec3388c97b47a1d2b3c27877a922998e3ccdb181e852751"

  url "https://github.com/goauthentik/platform/releases/download/v#{version}/authentik.Agent.Installer.pkg"
  name "authentik Agent"
  desc "Authentik endpoint agent"
  homepage "https://github.com/goauthentik/platform"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "authentik.Agent.Installer.pkg"

  uninstall launchctl: "io.goauthentik.platform.sysd",
            quit:      "io.goauthentik.platform.agent",
            pkgutil:   "io.goauthentik.agent",
            delete:    [
              "/Library/Application Support/Chromium/NativeMessagingHosts/io.goauthentik.platform.json",
              "/Library/Application Support/Mozilla/NativeMessagingHosts/io.goauthentik.platform.json",
              "/Library/Google/Chrome/NativeMessagingHosts/io.goauthentik.platform.json",
              "/Library/LaunchDaemons/io.goauthentik.platform.sysd.plist",
              "/Library/Microsoft/Edge/NativeMessagingHosts/io.goauthentik.platform.json",
              "/usr/local/bin/ak",
              "/usr/local/bin/ak-vault",
            ]

  zap trash: [
    "/Library/Logs/io.goauthentik",
    "/opt/authentik",
  ]
end
