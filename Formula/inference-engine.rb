class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.16"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.16/inference-engine-aarch64-apple-darwin.zip"
      sha256 "7bf9c11c3135eb322bc8933d64eeea43253f9a75ce34214dda0fdf06697d311e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.16/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "d5a62cc657a45c9b4e1f1a0d6886c5465768e8007a3f99b93972f374c19c5ffd"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.16/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "a1f50568368657f293a644dcfaf2406e484b471a12046bf8b2551aeae4be5ac1"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
