class Rystic < Formula
  desc "Run stateful simulators of real APIs for agent testing"
  homepage "https://www.rystic.ai/"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.140/rystic_0.0.140_darwin_arm64.tar.gz"
      sha256 "924077d8624cafee75ee3970425611a843c1f7975314f32184cc37a962a3302c"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.140/rystic_0.0.140_darwin_amd64.tar.gz"
      sha256 "e53f567b1533d8150220ef003909e4da237abef8595570695682ff99595eece8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.140/rystic_0.0.140_linux_arm64.tar.gz"
      sha256 "9517d1370018455328d0d69a27743919dca94b3202460d9613b2cf66e8b9cca5"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.140/rystic_0.0.140_linux_amd64.tar.gz"
      sha256 "fbf2e7b578f68014e4544ac7d291f3af306332293b05fed864a557b1b4ec20f0"
    end
  end

  def install
    bin.install "rystic"
  end

  def caveats
    <<~EOS
      Upgrade with `brew upgrade rystic`, not `rystic self-update`.

      If macOS says Apple could not verify rystic, clear the download
      quarantine after each install or upgrade, before running rystic:
        chmod u+w #{opt_bin}/rystic
        xattr -d com.apple.quarantine #{opt_bin}/rystic
      If macOS already moved rystic to the Trash, run `brew reinstall rystic`
      first.
    EOS
  end

  test do
    assert_match "rystic #{version}", shell_output("#{bin}/rystic --version")
  end
end
