cask "rapidclicker" do
    version "3.0.0"
    sha256 "3335a9bd7841999f16f0536b55ff39463378d6472f51e188735950c6608b7773"

    url "https://github.com/randomguy-2650/RapidClicker/releases/download/#{version}/RapidClicker-#{version}-macos.dmg"
    name "RapidClicker"
    desc "A high‐performance, lightweight autoclicker designed for Windows and macOS."
    homepage "https://github.com/randomguy-2650/RapidClicker"

    depends_on macos: :sonoma

    app "RapidClicker.app"

    postflight_steps do
        system_command "/usr/bin/xattr",
                       args: ["-cr", "#{config.appdir}/RapidClicker.app"]
    end

    zap trash: [
        "~/Library/Preferences/com.rapidclicker.RapidClicker.plist",
    ]
end
