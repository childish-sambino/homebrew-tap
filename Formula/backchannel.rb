class Backchannel < Formula
  include Language::Python::Shebang

  desc "Transcribe iPhone call recordings from Apple Notes with a speaker per side"
  homepage "https://github.com/childish-sambino/backchannel"
  url "https://github.com/childish-sambino/backchannel/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "75ef9c8da7453823f7803ae0f3426892203d73f1d4f7c5fd19530c126bb1adcb"
  license "MIT"
  head "https://github.com/childish-sambino/backchannel.git", branch: "main"

  depends_on :macos
  depends_on "ffmpeg"
  depends_on "python@3.15"
  depends_on "whisper.cpp"

  deny_network_access!

  def install
    bin.install "backchannel.py" => "backchannel"
    rewrite_shebang detected_python_shebang, bin/"backchannel"
  end

  def caveats
    <<~EOS
      Download the Whisper and voice activity models (about 550 MB) to ~/.cache/whisper:
        backchannel setup

      Backchannel reads the Apple Notes database, so the app you run it from (Terminal,
      iTerm, your editor) needs Full Disk Access: System Settings > Privacy & Security >
      Full Disk Access. Quit and reopen that app after turning it on.
    EOS
  end

  test do
    assert_match "backchannel #{version}", shell_output("#{bin}/backchannel --version")
    ENV["HOME"] = testpath
    assert_match "No Apple Notes database", shell_output("#{bin}/backchannel list 2>&1", 1)
  end
end
