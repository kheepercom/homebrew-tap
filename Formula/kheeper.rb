class Kheeper < Formula
  desc "Smart OCI registry client for bootable container images"
  homepage "https://kheeper.com"
  version "0.27.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.27.0/kheeper_v0.27.0_darwin_arm64.tar.gz"
      sha256 "b09d06744016ee9405ceef3ef2fc7a52068e9d2c968eb57f98d314d91c387feb"
    else
      url "https://github.com/kheepercom/homebrew-tap/releases/download/v0.27.0/kheeper_v0.27.0_darwin_amd64.tar.gz"
      sha256 "ae000bbb7ded21ed8334bbac9acf49882c2eb9e9439e41668aecbac9fae210e5"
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
