class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.56"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.56/dotenvage-aarch64-apple-darwin.zip"
      sha256 "ca590b25996752ad3509c67050a8653a6cf292ae00a26c7e62d311a0de8266b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.56/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "71dee8e2fe2c26df39034df5c19c8abf0797bd566d9251a7b4754ea342722b13"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.56/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "db57f5d695e78400ab89b155f174df654f475fc04622171fead150ac0e0b4a95"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
