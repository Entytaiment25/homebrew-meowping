class Meowping < Formula
  desc "Ping utility written in Rust, focused on being size efficient and fast"
  homepage "https://github.com/Entytaiment25/meowping"
  version "2.0.27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Entytaiment25/meowping/releases/download/2.0.27/meowping-2.0.27-aarch64-apple-darwin.tar.gz"
      sha256 "8a2493c40e47635137740f2f3e70b5c5a63a7e5116c320d7a7fcc6b4b5d70a48"
    end
    on_intel do
      url "https://github.com/Entytaiment25/meowping/releases/download/2.0.27/meowping-2.0.27-x86_64-apple-darwin.tar.gz"
      sha256 "891ed8a12e91babeaee279d2db7c25aaca7c61a470380a4d3749ed968f9d4cd7"
    end
  end

  def install
    bin.install "meowping"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meowping --help")
  end
end
