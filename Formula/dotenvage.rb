class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.68"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.68/dotenvage-aarch64-apple-darwin.zip"
      sha256 "ee201abe9abb57aacf6d240b37c61bdc1f3ba098ec796a4ba5556d06a678cdc8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.68/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "15c5b88ee09344dd192709d0708dc9f25933ba2611f06f617f8e0aa0e7f03ecf"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.68/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "dbae79e43b49b11d0cd649b5258bf55225a8d2fe50c8ab853f372a52eaf89da1"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
