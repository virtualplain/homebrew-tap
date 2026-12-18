class Forgetmenot < Formula
  desc "Remember notes and recall them by meaning, offline"
  homepage "https://github.com/virtualplain/forgetmenot"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/virtualplain/forgetmenot/releases/download/v#{version}/fmn-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e9eecef38c741f606cdb85b9d578a78d6cea24455bdc92607aca337fe89b8d5d"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/virtualplain/forgetmenot/releases/download/v#{version}/fmn-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1b166ddca44148c45ecd6644e9864e556cf82906f62959e07c2d29e4c0e7994d"
  end

  def install
    bin.install "fmn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fmn --version")
  end
end
