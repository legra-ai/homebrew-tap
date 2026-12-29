class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.79"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.79/dotenvage-aarch64-apple-darwin.zip"
      sha256 "bde9f91fd8c40eeb57bd5e638c7e298a4db89cab22725f99b726ddc5ec522081"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.79/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "58ebbbef9d3d5c8018657083e8ea5c5783e2051cf468323fe0099bb7a961a826"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.79/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "89eff940a353e2ef6cd6429f24b20e93281f3cf1788996f0f4e9951f4d4860ec"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
