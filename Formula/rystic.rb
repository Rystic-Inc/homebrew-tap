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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.137/rystic_0.0.137_darwin_arm64.tar.gz"
      sha256 "05137828596166e92a8bfe0e094409d4852e7f34e17dc1599e01e7cc668087f4"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.137/rystic_0.0.137_darwin_amd64.tar.gz"
      sha256 "0d4df93c715d31550d66dc52e1e289fda3b77663de8616a99854190b78c38b70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.137/rystic_0.0.137_linux_arm64.tar.gz"
      sha256 "f27a09f3f3cab8c2bfdb198faab6e180c83ad71b36ebd9a35c90502069c7c380"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.137/rystic_0.0.137_linux_amd64.tar.gz"
      sha256 "657d2f95dea479ce50b8fa9c40e68e4c82c1c57459bf0073e76243c7709a5b2f"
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
