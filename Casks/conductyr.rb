cask "conductyr" do
  version "0.12.0"
  sha256 "cf7546e054d55177bb7827037fc5e9e1335cb68ec8d763c3e3e916ee2631297a"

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
