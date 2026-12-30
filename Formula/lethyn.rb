class Lethyn < Formula
  desc "Markdown vault editor for the terminal with a live, animated link graph"
  homepage "https://github.com/st1vc3/lethyn"
  license "MIT"

  # Prebuilt binaries from the GitHub release, so installing needs no Rust and no build.
  # packaging/homebrew/update-formula.sh rewrites the urls and the four sums for a release; Homebrew
  # reads the version from the urls.
  on_macos do
    on_arm do
      url "https://github.com/st1vc3/lethyn/releases/download/v0.2.4/lethyn-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "34fb5879844202912be08d7c5a5bc39bb817feb60e1927bbbeac5bf0b382e1f0"
    end
    on_intel do
      url "https://github.com/st1vc3/lethyn/releases/download/v0.2.4/lethyn-0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "b31f8c848916b62971f80f1b5717c2be1cecb4f3dbb88680d2152dff55af6f3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/st1vc3/lethyn/releases/download/v0.2.4/lethyn-0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7e3212179fad2952c1eb41d3234500e5a7087060fc74152198ac59638c23b47"
    end
    on_intel do
      url "https://github.com/st1vc3/lethyn/releases/download/v0.2.4/lethyn-0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9cd381ed5c1103fad4a03b6db94c53b38878d580a6119a06ec92d0ced5c108cc"
    end
  end

  def install
    bin.install "lethyn"
  end

  def caveats
    <<~EOS
      lethyn draws its graph with the Kitty graphics protocol. Run it in kitty, Ghostty
      or WezTerm (not inside tmux/screen):
        lethyn ~/path/to/vault
      Without a vault it opens a generated demo vault. Hold Esc inside for all keys.
      Settings: `lethyn --init-config` writes $XDG_CONFIG_HOME/lethyn/lethyn.yml
      (~/.config/lethyn/lethyn.yml when XDG_CONFIG_HOME isn't set).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lethyn --version")
    (testpath/"vault/Home.md").write "# Home\n\nSee [[Other]].\n"
    system bin/"lethyn", testpath/"vault", "--snapshot", testpath/"graph.png", "--size", "320x240", "--ticks", "30"
    assert_path_exists testpath/"graph.png"
  end
end
