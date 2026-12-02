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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.128/rystic_0.0.128_darwin_arm64.tar.gz"
      sha256 "645fb9b9d14e440e32f259a1d40a1cba08c49ca05608ff6f0bb4a1cdea0037e2"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.128/rystic_0.0.128_darwin_amd64.tar.gz"
      sha256 "f5f4013a9fd5a148ec13c80524e8295c62361d8d70ffbfd0fdd3f640d5777dba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.128/rystic_0.0.128_linux_arm64.tar.gz"
      sha256 "72c793bc81b80375c9646af5031cca61c5ec7d27ae3adde07099af621a813423"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.128/rystic_0.0.128_linux_amd64.tar.gz"
      sha256 "64aae4f86a15295d3ebe4e72ace7d33bd150e7a51258fa4ccf7da81782f09e33"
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
