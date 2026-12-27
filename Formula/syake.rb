class Syake < Formula
  desc "Lightweight Emacs-style text editor for the terminal"
  homepage "https://github.com/ponkore/syake-editor"
  url "https://github.com/ponkore/syake-editor/releases/download/v0.6.0/syake-0.6.0-aarch64-apple-darwin.tar.gz"
  sha256 "16213c636513381500104142942671cabe97bea40347768270487a07f71bb8c3" # aarch64-apple-darwin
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
      url "https://github.com/ponkore/syake-editor/releases/download/v0.6.0/syake-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "627d4866e49180dae2d4ce0c3ca038cec779aa168e27f0396a2476c63fcfe97e" # aarch64-unknown-linux-gnu
    end
    on_intel do
      url "https://github.com/ponkore/syake-editor/releases/download/v0.6.0/syake-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "306fefa5455703d49246bd3e110fdc173efd95c8c07ffc396155883d6756acb8" # x86_64-unknown-linux-gnu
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
