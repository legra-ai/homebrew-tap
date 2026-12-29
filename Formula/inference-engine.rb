class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.95"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.95/inference-engine-aarch64-apple-darwin.zip"
      sha256 "3e1e5eba18bd32b0d877072c79833caf9aba705b738b5c5bf93c90fc6877319d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.95/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "f3e5c30142f5647e3f07c13fda95ec772b00847944fc0f4b1c80286ed5c91c21"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.95/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "372a04eb509dda480811a79707d6c85ac51023d6287fc6f03fe83cb655c08988"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
