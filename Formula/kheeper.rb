class Kheeper < Formula
  desc "Smart OCI registry client for bootable container images"
  homepage "https://kheeper.com"
  version "0.32.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.32.0/kheeper_v0.32.0_darwin_arm64.tar.gz"
      sha256 "976fbdb021af9f81fca807d1886b2d98b2a7e7f1798cff74be01bf43da82df5b"
    else
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.32.0/kheeper_v0.32.0_darwin_amd64.tar.gz"
      sha256 "5ce96b52d1ec7408fa29f604bb326b837129d99aa0060b5db41e4a3e5e0772a8"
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
