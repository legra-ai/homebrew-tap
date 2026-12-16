class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.3/inference-engine-aarch64-apple-darwin.zip"
      sha256 "ed69f8fe85c0118594d3990142c0795875fc3e745e27bd2d1a07b1162a1c28ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.3/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "800fb9b8987c8568dde02262d9b5faa2391af8eac61cfd61e2e207dfd71355c7"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.3/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "f149ab4975be760a0c087a61bb343fddec1a5e4f499418118e625628dc5f1cbe"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
