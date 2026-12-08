cask "teashot" do
  version "1.3.0"
  sha256 "974daee8103bd8f4fe4383bff692d39b9004693d256700cbfcee1e1678e4ee84"

  url "https://github.com/PillowPillow/tea-shot/releases/download/v#{version}/TeaShot.zip"
  name "TeaShot"
  desc "Menu bar app that keeps the computer awake"
  homepage "https://github.com/PillowPillow/tea-shot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "TeaShot.app"
  binary "#{appdir}/TeaShot.app/Contents/Resources/teashot"

  # TeaShot is not notarized: Gatekeeper blocks the first launch while the quarantine attribute is set.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/TeaShot.app"]
  end

  uninstall quit: "io.github.pillowpillow.teashot"

  zap trash: [
    "~/Library/Application Support/TeaShot",
    "~/Library/Containers/io.github.pillowpillow.teashot",
  ]
end
