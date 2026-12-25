class Syake < Formula
  desc "Lightweight Emacs-style text editor for the terminal"
  homepage "https://github.com/ponkore/syake-editor"
  url "https://github.com/ponkore/syake-editor/releases/download/v0.4.0/syake-0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "5542700588afa837700b29259886bea6cea1d96e8b744a34ea5f7d61bf21cfcb" # aarch64-apple-darwin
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
      url "https://github.com/ponkore/syake-editor/releases/download/v0.4.0/syake-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92b03ebd986f04cc84ce589f38fb7f7c47c2daa74620922d68c9c9166ec20f33" # aarch64-unknown-linux-gnu
    end
    on_intel do
      url "https://github.com/ponkore/syake-editor/releases/download/v0.4.0/syake-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a066834a445680e40a2da4e7aba79caab86ab57619c97dc865ce4f43456a2d28" # x86_64-unknown-linux-gnu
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
