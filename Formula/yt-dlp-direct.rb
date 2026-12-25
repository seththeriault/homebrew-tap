class YtDlpDirect< Formula

  desc "A youtube-dl fork with additional features and fixes"
  homepage "https://github.com/yt-dlp/yt-dlp"
  url "https://github.com/yt-dlp/yt-dlp/releases/download/2026.12.12/yt-dlp"
  sha256 "64dc23fcd1838b1c085d20b4e60c63add7d8847f93348f58f28dc91ddf9a07cf"
  license "Unlicense"

  $ytldlp_binary = "yt-dlp"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yt-dlp/yt-dlp/releases/download/2026.12.12/yt-dlp_linux"
      sha256 "57fb976d662123be366065e364f0f4a8924007c2988c7b1ca3b309201333cc7a"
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
