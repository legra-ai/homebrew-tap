class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.63"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.63/dotenvage-aarch64-apple-darwin.zip"
      sha256 "5efa01e7f5cb41f9a6b441044e31393bdd3999b2c956336b24429f64579fc7c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.63/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "3682b95226c9b4346fa893ddd186e5a5aa6eb854a154143ded722e1eaf4ad7e5"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.63/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "4d8413b0ab3a38157b2cfe745d70606cab3f0c7c305e8fb7d6e92217555c10ad"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
