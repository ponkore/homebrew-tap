class Syake < Formula
  desc "Lightweight Emacs-style text editor for the terminal"
  homepage "https://github.com/ponkore/syake-editor"
  url "https://github.com/ponkore/syake-editor/releases/download/v0.5.0/syake-0.5.0-aarch64-apple-darwin.tar.gz"
  sha256 "72106a744bc6560d089858e3e6d134c817409dcdff7ffabc982bee1d367c2eb9" # aarch64-apple-darwin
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
      url "https://github.com/ponkore/syake-editor/releases/download/v0.5.0/syake-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8beb281b2120a028aeb04a70f1ab4e1702ac995f1d464c2bf08b6e02c0604cee" # aarch64-unknown-linux-gnu
    end
    on_intel do
      url "https://github.com/ponkore/syake-editor/releases/download/v0.5.0/syake-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c5624451cbb85b7e29d9ef80386c3f349031aeb09dbdbb26886a343b414d0f5c" # x86_64-unknown-linux-gnu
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
