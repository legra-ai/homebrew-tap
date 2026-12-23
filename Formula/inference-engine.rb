class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.45"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.45/inference-engine-aarch64-apple-darwin.zip"
      sha256 "b4d85d3ea58b48dbd749c9c67da3bdbb8f6a50011f0f679d9164d8063ed37169"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.45/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "0cc6919b435516c7b7655d0ecb2bc61e19f95bd50927ce9d4dcd68e3b20cb0b2"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.45/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "367491b419fae30d8c32b039434ae31844e6eab23cba36b2bfa5a72f7990c2e4"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
