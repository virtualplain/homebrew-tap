class Straddle < Formula
  desc "Run a coding agent in an isolated Linux microVM"
  homepage "https://virtualplain.cc/straddle/"
  version "0.5.0"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  on_macos do
    url "https://virtualplain.cc/straddle/download/v#{version}/straddle-v#{version}-macos-arm64.tar.gz"
    sha256 "c24111ef7e063d5ec6aaf1bfe7c614ca5d0db97f5548f09d46a922ef67284d97"
  end

  def install
    # The programs find each other and the guest files in one directory.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"straddle"
    generate_completions_from_executable(bin/"straddle", "completion")
  end

  def caveats
    <<~EOS
      Before you upgrade, stop your microVMs and run:
        straddle daemon stop
    EOS
  end

  test do
    assert_match "makes and runs MicroVMs", shell_output("#{bin}/straddle --help")
    entitlements = shell_output("codesign -d --entitlements - #{libexec}/straddleworker 2>&1")
    assert_match "com.apple.security.hypervisor", entitlements
    # With no arguments the worker stops at its argument check, after it loads libkrun.
    assert_match "invalid VM worker arguments", shell_output("#{libexec}/straddleworker 2>&1", 1)
  end
end
