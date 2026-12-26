class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.73"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.73/dotenvage-aarch64-apple-darwin.zip"
      sha256 "ee09ea9b0999d021358403f5a62d67eefe85397b7a16c54ee53cacbcfab66327"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.73/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "c41c942bd202b4ea68c69891a065606a4081bbce43370f59355b4ac6867aaef6"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.73/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "efac45492e56a8c64a880c311204c475e2518fbc45ec448e05cc389cdd7524ea"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
