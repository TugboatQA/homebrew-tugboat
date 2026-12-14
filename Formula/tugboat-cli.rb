class TugboatCli < Formula
  desc "Command-line interface for Tugboat"
  homepage "https://www.tugboatqa.com"
  version "2.26.50"
  if Hardware::CPU.arm?
    url "https://assets.tugboatqa.com/cli/macos-arm64/tugboat.tar.gz"
    sha256 "e9be121f0cb98757f7a44b5d1487b1ae98d44ab173524482da95753c1ab0341e"
  else
    url "https://assets.tugboatqa.com/cli/macos/tugboat.tar.gz"
    sha256 "d9fd8b112b5b72ebfcb97bd44d841a5f61bc8128ad1dd876e0b54283ec7fd41e"
  end
  def install
    bin.install "tugboat"
  end
  test do
    assert_equal version.to_s, shell_output("#{bin}/tugboat --version").strip
  end
end
