cask "conductyr" do
  version "0.12.1"
  sha256 "a27682fe332b12ac8b1e4d1761514292994531a058107297ffc06d93d76842c5"

  url "https://github.com/builtbyberry/homebrew-tap/releases/download/conductyr-v#{version}/conductyr-#{version}-macos-universal.tar.gz"
  name "Conductyr"
  desc "Run a fleet of coding agents through a release, unattended"
  homepage "https://conductyr.com/"

  depends_on formula: "gh"
  depends_on macos: :ventura

  binary "conductyr-#{version}-macos-universal/conductyr"
  # Release configs name these, so they need a path without a version in it.
  artifact "conductyr-#{version}-macos-universal/plugins",
           target: "#{HOMEBREW_PREFIX}/share/conductyr/plugins"
  artifact "conductyr-#{version}-macos-universal/examples",
           target: "#{HOMEBREW_PREFIX}/share/conductyr/examples"

  caveats <<~EOS
    Start the daemon now and at each login:
      conductyr install-agent
    Run it again after each upgrade, so the daemon restarts on the new version.

    The build loop plugin and an example release config are in:
      #{HOMEBREW_PREFIX}/share/conductyr
  EOS
end
