# typed: strict
# frozen_string_literal: true

cask "doppel" do
  version "0.1.0"
  sha256 "3fc6ac110c9b78b8b047cee05b1cbcff09cb0792bb76da312a5ffc98eaa3ba2c"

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
