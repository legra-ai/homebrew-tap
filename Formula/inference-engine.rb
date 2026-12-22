class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.40"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.40/inference-engine-aarch64-apple-darwin.zip"
      sha256 "d8126b9733d740be90c0a80286bc4a2341f03efd1558d5809dca6f5d0857ad34"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.40/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "2ae630c230f1f22a323b69e48405790d2c2417cbc6b60280920ba7573810133a"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.40/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "7a9763d444ca3a17dc2a9969cc38e07f161657bfd3e8e5e052cab19ea9dacaaf"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
