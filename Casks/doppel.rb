# typed: strict
# frozen_string_literal: true

cask "doppel" do
  version "1.0.2"
  sha256 "602f2d9b685c42a5e6cb0dcb19ec0b959959cf16122377297e9037013def5524"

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
