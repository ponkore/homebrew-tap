class Syake < Formula
  desc "Lightweight Emacs-style text editor for the terminal"
  homepage "https://github.com/ponkore/syake-editor"
  url "https://github.com/ponkore/syake-editor/releases/download/v0.6.1/syake-0.6.1-aarch64-apple-darwin.tar.gz"
  sha256 "cd14bb3f07a937f0a52b76cc366f027b399078273814d96a48e6e3de1755b752" # aarch64-apple-darwin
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
      url "https://github.com/ponkore/syake-editor/releases/download/v0.6.1/syake-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce808044c44e3113b8b7864b2dff99010f1d604b269ee95aecbc031451f392fa" # aarch64-unknown-linux-gnu
    end
    on_intel do
      url "https://github.com/ponkore/syake-editor/releases/download/v0.6.1/syake-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cd7ed2ce95558aae62cfa472e948b774cb5b21bdb92c3c54e73408f76cfaf3c" # x86_64-unknown-linux-gnu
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
