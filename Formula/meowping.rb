class Meowping < Formula
  desc "Ping utility written in Rust, focused on being size efficient and fast"
  homepage "https://github.com/Entytaiment25/meowping"
  version "2.0.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Entytaiment25/meowping/releases/download/2.0.24/meowping-2.0.24-aarch64-apple-darwin.tar.gz"
      sha256 "f4723c2cd932344db5de46d891066d7c2974d5d9f9f8bcb85ffd410624a79b3a"
    end
    on_intel do
      url "https://github.com/Entytaiment25/meowping/releases/download/2.0.24/meowping-2.0.24-x86_64-apple-darwin.tar.gz"
      sha256 "1c4b639e9a9ad347fbbf0a742363af651777b3fd59665c2ed86c8aa590127127"
    end
  end

  def install
    bin.install "meowping"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meowping --help")
  end
end
