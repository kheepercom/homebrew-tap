class Kheeper < Formula
  desc "Smart OCI registry client for bootable container images"
  homepage "https://kheeper.com"
  version "0.30.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.30.0/kheeper_v0.30.0_darwin_arm64.tar.gz"
      sha256 "708cfb9b7151002c04f7c47444ab134b7c7e1f939313c42f9702e85a37c0a8d0"
    else
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.30.0/kheeper_v0.30.0_darwin_amd64.tar.gz"
      sha256 "601267c9ad3385c7feef19dfcec16a7bde1840a2bef9bbac6f951ed18905c0f2"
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
