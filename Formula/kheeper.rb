class Kheeper < Formula
  desc "Smart OCI registry client for bootable container images"
  homepage "https://kheeper.com"
  version "0.33.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.33.0/kheeper_v0.33.0_darwin_arm64.tar.gz"
      sha256 "255187eebaaa3e9163cafe7e2431a8c7e7dff6d0147554e84d300a088f39f385"
    else
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.33.0/kheeper_v0.33.0_darwin_amd64.tar.gz"
      sha256 "45db0605b883813a2370d4db6f33d0d6eaec7598bcbca5273c7596838d7407a9"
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
