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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.148/rystic_0.0.148_darwin_arm64.tar.gz"
      sha256 "51243b5d4bbd56954330dc3550fc9687d9f5b0648188a79d7de8a5e284400aa9"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.148/rystic_0.0.148_darwin_amd64.tar.gz"
      sha256 "85d01e9508bf16c49d6dda410b6f3936724c48280faaf4f79e6c4a46d59cd07f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.148/rystic_0.0.148_linux_arm64.tar.gz"
      sha256 "011df4d263ced5ffafc582b51f9743933a63404ce9575c1807f8d361e6f23968"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.148/rystic_0.0.148_linux_amd64.tar.gz"
      sha256 "d957372924b8c80ea7261e3fdc4ea567d690a603a0487646ba2816ab6a2a0091"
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
