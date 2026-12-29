cask "conductyr" do
  version "0.11.0"
  sha256 "d02baa290a760ccd27c9559df74fe29ff3fe30e411fcc20d3ed3f5eae099f1cd"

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
