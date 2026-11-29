class Blockyard < Formula
  include Language::Python::Shebang

  desc "Run Minecraft Bedrock worlds in Docker and build mazes and houses in them"
  homepage "https://github.com/childish-sambino/blockyard"
  url "https://github.com/childish-sambino/blockyard/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0f891a7b7e1ce80e3d0a10b10dd728bc2e65942047349e9d76ef904b6d6b07e1"
  license "MIT"
  head "https://github.com/childish-sambino/blockyard.git", branch: "main"

  depends_on :macos
  depends_on "python@3.15"

  deny_network_access!

  def install
    libexec.install "blockyard", "mcworld", "examples"
    rewrite_shebang detected_python_shebang, libexec/"blockyard"
    bin.install_symlink libexec/"blockyard"
  end

  def caveats
    <<~EOS
      Blockyard runs each world in Docker: install OrbStack or Docker Desktop. On Apple silicon,
      Mojang's server runs under Rosetta: softwareupdate --install-rosetta --agree-to-license.

      Worlds, settings, and snapshots live in ~/.local/share/blockyard. Set BLOCKYARD_HOME to keep them elsewhere.

      To keep the world dashboard (http://localhost:8766/) running in the background:
        blockyard dashboard --install
      It records the current BLOCKYARD_HOME. Run it again after brew upgrade, and run
      blockyard dashboard --uninstall before brew uninstall blockyard.
    EOS
  end

  test do
    assert_match "blockyard #{version}", shell_output("#{bin}/blockyard --version")
    ENV["BLOCKYARD_HOME"] = (testpath/"data").to_s
    system bin/"blockyard", "preview", "cottage"
    assert_path_exists testpath/"data/tmp/preview/cottage/floor-1.png"
  end
end
