# typed: strict
# frozen_string_literal: true

cask "coolstead" do
  version "2.0.4"
  sha256 "22f11ff1973f1ee047938ee4028ca39975bd826bf0d5614387ac9baff23cdd9d"

  url "https://github.com/santi020k/coolstead-releases/releases/download/v#{version}/Coolstead-#{version}.dmg"
  name "Coolstead"
  desc "Thermal monitor and conservative fan controller"
  homepage "https://coolstead.santi020k.com/"

  depends_on macos: :sonoma

  app "Coolstead.app"

  uninstall quit: "com.santi020k.coolstead"

  caveats <<~EOS
    Monitoring works immediately. Fan control is optional and requires administrator
    approval in System Settings > General > Login Items & Extensions.

    Before uninstalling Coolstead, disable cooling and quit the app so every fan
    returns to macOS automatic control.
  EOS
end
