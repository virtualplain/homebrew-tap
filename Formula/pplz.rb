class Pplz < Formula
  desc "Browse files and run readable commands in the terminal"
  homepage "https://github.com/virtualplain/pplz"
  version "0.2.0"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/virtualplain/pplz/releases/download/v#{version}/pplz-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "2e8cde2125e988cf67efb356cf274707fe2aa921ede94095688841a26f5b51dd"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/virtualplain/pplz/releases/download/v#{version}/pplz-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "78816a49d9faf3676a2f04e6ce7706aabcdc26f9cb3909d27e7e1bad9e5aef14"
  end

  def install
    bin.install "pplz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pplz --version")
  end
end
