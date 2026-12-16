class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.60"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.60/dotenvage-aarch64-apple-darwin.zip"
      sha256 "d9f2f8a3a9cf1da4f2d602c4fb58bbb7cc6314b2582049fb241d3ca3d6c144c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.60/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "788baf24866bd70b8695f9fd374821ff81348b350467e0b689ce40425cc34ed8"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.60/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "1421e4e77cb10be42f4544513bb90bf4c7afe605d9e0456ae059616f8270c3db"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
