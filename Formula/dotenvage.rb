class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.67"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.67/dotenvage-aarch64-apple-darwin.zip"
      sha256 "33e9e523ec2aa80dde83eb98508298d2de6f3bb397ef83bc60cdeb1e04231227"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.67/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "6d03f18f0675e35ca6494ee23f00dbe3e947fb5236c3b8933a700f5637a964e9"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.67/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "2e53603832480e39734d1cdcbabaa56710e6ca93a74ef358ac97e4b6b4611f37"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
