class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.75"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.75/dotenvage-aarch64-apple-darwin.zip"
      sha256 "0155fa48680b15cd459c2339f4988892e80f0ccde6155c6f0a597ef09976d91f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.75/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "55e793fc843d8f30d652d86cbc0a83dbeaeb97eb8932239992879c8db986c095"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.75/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "3eed37b91372fabb89f8c9b2de0f2166738edf364e35b8c918d57361c522bc57"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
