class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.82"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.82/dotenvage-aarch64-apple-darwin.zip"
      sha256 "c23f4a69bc1a419928a3d2ec1f6994864d5e695a052b4cb30c289c9ad4e51e2b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.82/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "7d1df7f77cab0e675116298287ffa5969bb86488c13a44119790c3d64e6cbe72"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.82/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "c8eb46d5cdc144c5b2e7a7bbc4d9b4f6c30aa306f099edf51997dc68261de013"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
