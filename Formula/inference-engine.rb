class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.32"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.32/inference-engine-aarch64-apple-darwin.zip"
      sha256 "2233a7cdd2d982d1c5ff9da5592c929d4825365b333ef09f54260433d38ce6f7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.32/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "627e20cb65d1e79addbcd1985b0186834c28240e13ec89cfb64e31733fbdef50"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.32/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "9663a68275f71a446965f5bc9b70192c033d4a90060f5bb636520be3b3f4a4dd"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
