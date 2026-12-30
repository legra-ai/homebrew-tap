class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.117"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.117/inference-engine-aarch64-apple-darwin.zip"
      sha256 "ed3d41039c387d474ed72bab8089402452321cfbe28249c4d8acea3e5294acd3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.117/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "866acc281dc5cd19f7786613fcc9ce6ea5b6a291074f6ef1f05338cff5af1ba5"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.117/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "7b07b99ebe75204f729be9f8c9e4f9703cf813bb8234351e6057d69716ae5ea5"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
