# typed: strict
# frozen_string_literal: true

cask "doppel" do
  version "0.2.0"
  sha256 "d7d98f7b4b744e39de9898b8b8d6167d8a1f2e579fbb5309ecd62b0ecc0fc75b"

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
