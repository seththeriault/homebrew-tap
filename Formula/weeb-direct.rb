class WeebDirect < Formula
  desc "A colorful terminal HTTP client"
  homepage "https://github.com/klobucar/weeb"
  version "0.8.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/klobucar/weeb/releases/download/v0.8.0/weeb_0.8.0_darwin_amd64.tar.gz"
      sha256 "b872e7e1630fbf75d6960b2b69160e52a8abb6f8d170d39bb4510c993fa7e089"

    end
    if Hardware::CPU.arm?
      url "https://github.com/klobucar/weeb/releases/download/v0.8.0/weeb_0.8.0_darwin_arm64.tar.gz"
      sha256 "d0d8deab6a00f069a03678e06f7619ae66011e5fb86c32588a983207287034e4"

    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/klobucar/weeb/releases/download/v0.8.0/weeb_0.8.0_linux_amd64.tar.gz"
        sha256 "4e6a766e3583d4d4e20d671bfe176892594f8be13c4986397b64c26617abaa5a"

      end
    end
    if Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/klobucar/weeb/releases/download/v0.8.0/weeb_0.8.0_linux_arm64.tar.gz"
        sha256 "de5f280660e14736503d26304e5ccd1c0021e29781dc9aa078b81bbf14a4433c"

      end
    end
  end

  def install
    bin.install "weeb"
  end

  test do
    system bin/"weeb", "--version"
  end
end
