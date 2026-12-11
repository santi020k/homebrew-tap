# typed: strict
# frozen_string_literal: true

cask "doppel" do
  version "0.3.0"
  sha256 "55c6e3a9d0d2b6da23dbfe28ec6e52600cc1481109adc6e4a236c1bd1ebe0c6f"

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
