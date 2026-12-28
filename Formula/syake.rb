class Syake < Formula
  desc "Lightweight Emacs-style text editor for the terminal"
  homepage "https://github.com/ponkore/syake-editor"
  url "https://github.com/ponkore/syake-editor/releases/download/v0.6.2/syake-0.6.2-aarch64-apple-darwin.tar.gz"
  sha256 "ec80ad744bff7a53105aeb2ee85757ce4e9a30a51ff8b69e4a82cb9b041d3194" # aarch64-apple-darwin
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
      url "https://github.com/ponkore/syake-editor/releases/download/v0.6.2/syake-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5679272d3148109f167ad592b9a27d26db65b9f145e51a75b31a494c9bf5e8bd" # aarch64-unknown-linux-gnu
    end
    on_intel do
      url "https://github.com/ponkore/syake-editor/releases/download/v0.6.2/syake-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "807e57046823e72d4ec4a3ff773a4e13c08f78586e48c5446b3a51d7b1f8eb0c" # x86_64-unknown-linux-gnu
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
