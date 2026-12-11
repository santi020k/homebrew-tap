# typed: strict
# frozen_string_literal: true

cask "doppel" do
  version "1.0.0"
  sha256 "5c1c371c82c0190bf0fcdd6485c4bd4e8d3547acb077b4f2e392962bbc0b0baf"

  url "https://github.com/santi020k/doppel-releases/releases/download/v#{version}/Doppel-#{version}.zip"
  name "Doppel"
  desc "Run separate copies of Mac apps side by side"
  homepage "https://doppel.santi020k.com/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Doppel.app"
  binary "#{appdir}/Doppel.app/Contents/Helpers/doppel-cli", target: "doppel"

  uninstall quit: "com.santi020k.Doppel"
end
