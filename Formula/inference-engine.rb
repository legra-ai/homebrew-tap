class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.28"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.28/inference-engine-aarch64-apple-darwin.zip"
      sha256 "f8e9b03a20784d75914063c6fcf48f386ef6303318e062df844eaf271589def9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.28/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "0b98bf0a7433442a78562cfcf7dc9066a92664af005df437ba655ae5c9344bb3"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.28/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "5178ee8146d72b927a87cb78ec474e9c8887144ee88c81562e0b752e17ddda87"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
