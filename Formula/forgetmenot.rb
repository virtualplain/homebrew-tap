class Forgetmenot < Formula
  desc "Save short notes and find them by meaning, offline"
  homepage "https://github.com/virtualplain/forgetmenot"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/virtualplain/forgetmenot/releases/download/v#{version}/fmn-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "341263240b0e78dc8c49fb3d159143093236c8ea697c76c4286536604c52c964"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/virtualplain/forgetmenot/releases/download/v#{version}/fmn-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "449b52d2cefb6a40023921dd8be4b77e885c45d37c38a361b4e18ed86e540272"
  end

  def install
    bin.install "fmn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fmn --version")
  end
end
