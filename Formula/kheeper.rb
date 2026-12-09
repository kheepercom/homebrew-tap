class Kheeper < Formula
  desc "Smart OCI registry client for bootable container images"
  homepage "https://kheeper.com"
  version "0.29.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.29.0/kheeper_v0.29.0_darwin_arm64.tar.gz"
      sha256 "d5c19d835b7ef3a9c908a8278df6884baac94894fda6f395e886d4c35ee7cafb"
    else
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.29.0/kheeper_v0.29.0_darwin_amd64.tar.gz"
      sha256 "9aff96d24e0d79f96dcd9814086fb34222c306fabc8bf6aa44ae6a939d6d0a0e"
    end
  end

  def install
    bin.install "kheeper"
    bin.install "docker-credential-kheeper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kheeper --version")
  end
end
