class QdigDirect < Formula
  desc "A tiny command line DNS client with support for UDP, TCP, DoT, DoH, DoQ and ODoH."
  homepage "https://github.com/natesales/q"
  version "0.19.12"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/natesales/q/releases/download/v0.19.12/q_0.19.12_darwin_arm64.tar.gz"
      sha256 "4ac106c317d96199c9b684b1093d7ed0e5bc4e008081cd86d3f017826b437faa"
    end

    if Hardware::CPU.intel?
      url "https://github.com/natesales/q/releases/download/v0.19.12/q_0.19.12_darwin_amd64.tar.gz"
      sha256 "ddab1798213840510556558d5f7e66fe66dd2b239bc7cd4c3d5fc5b916b6ec15"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/natesales/q/releases/download/v0.19.12/q_0.19.12_linux_amd64.tar.gz"
      sha256 "4adfaa55594a68d8aec60348aaa6345d5232701a1c05ac144ad3fd12dc291f7a"
    end
  end


  conflicts_with "q", because: "you should try the version in homebrew-core first"

  # conflicts with existing but deprecated "q" package, so rename binary
  def install
    bin.install "q"  => "qdig"
  end

end
