class Pplz < Formula
  desc "Browse files and run readable commands in the terminal"
  homepage "https://github.com/virtualplain/pplz"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/virtualplain/pplz/releases/download/v#{version}/pplz-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "474a1bac91ab72d75f816e126139a6874191bad475cf348eba4d2228c869e10c"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/virtualplain/pplz/releases/download/v#{version}/pplz-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8531ce3cbb961fe0551fb6eee879ac5d0a4d81f2a3c7ddd872bc7b2657d46352"
  end

  def install
    bin.install "pplz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pplz --version")
  end
end
