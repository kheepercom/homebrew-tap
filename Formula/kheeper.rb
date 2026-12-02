class Kheeper < Formula
  desc "Smart OCI registry client for bootable container images"
  homepage "https://kheeper.com"
  version "0.28.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.28.0/kheeper_v0.28.0_darwin_arm64.tar.gz"
      sha256 "9a18f031f9e14b0881346a8875f008fe386d11c89fda0a1e3b54c9be7587d479"
    else
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.28.0/kheeper_v0.28.0_darwin_amd64.tar.gz"
      sha256 "e315bfe6f52dcbc06e254303d6077ee9ca33948f59ac2291996ce94c3c067dce"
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
