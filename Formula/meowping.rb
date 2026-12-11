class Meowping < Formula
  desc "Ping utility written in Rust, focused on being size efficient and fast"
  homepage "https://github.com/Entytaiment25/meowping"
  version "2.0.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Entytaiment25/meowping/releases/download/2.0.26/meowping-2.0.26-aarch64-apple-darwin.tar.gz"
      sha256 "0b610498fe2cad44ea7d9d155c2456d95986a80303b5f52ca3b63f203d2dd103"
    end
    on_intel do
      url "https://github.com/Entytaiment25/meowping/releases/download/2.0.26/meowping-2.0.26-x86_64-apple-darwin.tar.gz"
      sha256 "fd62476adc8afb2368e3926b6c83f43219240d51c31576065cdbac6071c7ef0e"
    end
  end

  def install
    bin.install "meowping"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meowping --help")
  end
end
