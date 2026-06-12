class YtDlpDirect< Formula

  desc "A youtube-dl fork with additional features and fixes"
  homepage "https://github.com/yt-dlp/yt-dlp"
  url "https://github.com/yt-dlp/yt-dlp/releases/download/2026.06.09/yt-dlp"
  sha256 "e5d57466682cfa9d61e9cf7c8a4f09b00f4a62af37d3bbdc4bcffdf63615feac"
  license "Unlicense"

  $ytldlp_binary = "yt-dlp"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yt-dlp/yt-dlp/releases/download/2026.06.09/yt-dlp_linux"
      sha256 "bf8aac79b72287a6d2043074415132558b43743a8f9461a22b0141e90f16ce66"
      $ytldlp_binary = "yt-dlp_linux"
    end

  end

  def install
    bin.install "#$ytldlp_binary" => "yt-dlp"
  end

  conflicts_with "yt-dlp", because: "you should try the version in homebrew-core first"

  test do
    # commit history of homebrew-core repo
    system "#{bin}/yt-dlp", "--simulate", "https://www.youtube.com/watch?v=pOtd1cbOP7k"
    # homebrew playlist
    system "#{bin}/yt-dlp", "--simulate", "--yes-playlist", "https://www.youtube.com/watch?v=pOtd1cbOP7k&list=PLMsZ739TZDoLj9u_nob8jBKSC-mZb0Nhj"
  end
end
