class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.57"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.57/dotenvage-aarch64-apple-darwin.zip"
      sha256 "a28597882e5c102b90ce079aabe4aea021a7e803d3fd758200eabff7352f5bac"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.57/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "48146b82a6412dcfdb90f2872ce50224381fc4829e3e122d115e37526737c271"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.57/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "a81375eed0ab05b4aede8314842f4a5e63737ba57b53063b616a77331dc642c9"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
