class Syake < Formula
  desc "Lightweight Emacs-style text editor for the terminal"
  homepage "https://github.com/ponkore/syake-editor"
  url "https://github.com/ponkore/syake-editor/releases/download/v0.6.3/syake-0.6.3-aarch64-apple-darwin.tar.gz"
  sha256 "9b55534d8fcf94305743b235e6f17c8a77309c8d7163d3340072406b2f6e11af" # aarch64-apple-darwin
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ponkore/syake-editor/releases/download/v0.6.3/syake-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ff0c6540b8b934fff398d744103a401c8f02094f33af985289b167d67b60cad" # aarch64-unknown-linux-gnu
    end
    on_intel do
      url "https://github.com/ponkore/syake-editor/releases/download/v0.6.3/syake-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b449e525c568ae7b2945d66a76886857971ba21fc2f9bd2a800a4e90927e700" # x86_64-unknown-linux-gnu
    end
  end

  def install
    # 文法のライブラリ（grammars/）は、実行ファイルの隣から読み込む
    libexec.install Dir["*"]
    bin.install_symlink libexec/"syake"
  end

  def caveats
    <<~EOS
      After upgrading, save your work and stop the old backends:
        syake kill-all
      Bundled extensions, themes and a sample config are in:
        #{opt_libexec}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/syake --version")
  end
end
