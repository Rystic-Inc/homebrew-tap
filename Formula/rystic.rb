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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.175/rystic_0.0.175_darwin_arm64.tar.gz"
      sha256 "067c955fbf53cf90f8d31a78e731f626817ea96386df02c0ae9ce9a2b4cda33d"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.175/rystic_0.0.175_darwin_amd64.tar.gz"
      sha256 "7e0a604317a8fb9cde1103e0450ef5a9b38815364fa9e9b9e351316e8451993a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.175/rystic_0.0.175_linux_arm64.tar.gz"
      sha256 "466066d6ffa95d4f99892710a088028fb7b4d22167b84098df2d87f989adc5b7"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.175/rystic_0.0.175_linux_amd64.tar.gz"
      sha256 "88cec44f11f9d16a042687e0ef5137e73071d657860c732c1bf42d709a52be0c"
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
