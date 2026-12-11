class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.34"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.34/inference-engine-aarch64-apple-darwin.zip"
      sha256 "eb2432c9efcc92647b33f91369dbfd9319ad8dbfb271facd9d93792bdfa20a3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.34/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "31ddbc703d25b10d197baa3855a0b03a47b499b80229502579b01b65bfe78ced"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.34/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "4671f7779b6ceed485b4e050bc045d1b19c96e4b75197098d2ac82bec15342dc"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
