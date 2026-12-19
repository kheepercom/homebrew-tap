class Kheeper < Formula
  desc "Smart OCI registry client for bootable container images"
  homepage "https://kheeper.com"
  version "0.31.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.31.0/kheeper_v0.31.0_darwin_arm64.tar.gz"
      sha256 "c1e790a130b898eeb019026d8517a3de22d951b0a00779e4fd708b8c752956e2"
    else
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.31.0/kheeper_v0.31.0_darwin_amd64.tar.gz"
      sha256 "82637777744e1c6d443e5a58eb8fbc4c8ed06ba14cbe57d26bb6ed36ccda8636"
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
