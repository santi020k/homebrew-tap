# typed: strict
# frozen_string_literal: true

cask "doppel" do
  version "1.0.1"
  sha256 "a05ab7291f63e4d3de075ecf0a9f4ebd016e357a6bbfeb477438f7df15e31a62"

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
