class Lethyn < Formula
  desc "Markdown vault editor for the terminal with a live, animated link graph"
  homepage "https://github.com/st1vc3/lethyn"
  version "0.2.2"
  license "MIT"

  # Prebuilt binaries from the GitHub release, so installing needs no Rust and no build.
  # packaging/homebrew/update-formula.sh rewrites the version and the four sums for a release.
  on_macos do
    on_arm do
      url "https://github.com/st1vc3/lethyn/releases/download/v0.2.2/lethyn-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "4613627cbb72b38efbd8aabbebb2dc4c97353abb761691826fafffd411f4e094"
    end
    on_intel do
      url "https://github.com/st1vc3/lethyn/releases/download/v0.2.2/lethyn-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "20f1de4341a2daabd067b03e7a605868872ae5c5539d1a9d3b1bf16f494ce125"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/st1vc3/lethyn/releases/download/v0.2.2/lethyn-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f32406a1c79fab4956f08d525d8ef177ea74946842f8a1c4457523f205d2889"
    end
    on_intel do
      url "https://github.com/st1vc3/lethyn/releases/download/v0.2.2/lethyn-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "386444c81b4d462abad76c28c417c7878d763f19f744c6a98342f87df2a2cc64"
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
