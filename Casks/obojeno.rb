cask "obojeno" do
  version "0.1.10"
  sha256 "7dddd8c816746eac73fd1ef2c1723b2d7e8368f04b02ac976ddee5c46619f9c4"

  url "https://github.com/st1vc3/obojeno/releases/download/v#{version}/Obojeno-#{version}.zip"
  name "obojeno"
  desc "Wallpaper-driven Material You theming"
  homepage "https://github.com/st1vc3/obojeno"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Obojeno.app"
  binary "#{appdir}/Obojeno.app/Contents/Helpers/obojeno"

  # Signed ad hoc, not notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Obojeno.app"],
        writable_paths: ["{{appdir}}/Obojeno.app"]
  end

  uninstall launchctl: "io.github.st1vc3.obojeno",
            quit:      "io.github.st1vc3.obojeno",
            script:    {
              executable:   "/usr/bin/pkill",
              args:         ["-f", "Obojeno.app/Contents/Helpers/obojeno daemon"],
              must_succeed: false,
            }

  # The library of imported wallpapers (~/Pictures/obojeno) is yours and stays.
  zap trash: [
    "~/.cache/obojeno",
    "~/.config/obojeno",
    "~/.local/state/obojeno",
    "~/Library/Caches/io.github.st1vc3.obojeno",
    "~/Library/HTTPStorages/io.github.st1vc3.obojeno",
    "~/Library/Logs/obojeno.log*",
    "~/Library/Preferences/io.github.st1vc3.obojeno.plist",
  ]
end
