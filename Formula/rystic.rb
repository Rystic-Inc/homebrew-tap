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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.182/rystic_0.0.182_darwin_arm64.tar.gz"
      sha256 "f1dac165726c55abbf1d3ec9ed0170da5c9a2e28d560697849c0109b9710f786"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.182/rystic_0.0.182_darwin_amd64.tar.gz"
      sha256 "32a58bd4b8abe593568debf8a06aadba92f90ce6606cb0cdcf53798e84932188"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.182/rystic_0.0.182_linux_arm64.tar.gz"
      sha256 "60b61c8ffdb6edc652fa2c180a7c273a96474729c5106c16dc207d3501b6cb1d"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.182/rystic_0.0.182_linux_amd64.tar.gz"
      sha256 "485ac471bbb3199ae40b9f53f03135ee6532cf8c90c2ed4c9e2d6b44b42ded7a"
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
