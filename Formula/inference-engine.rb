class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.135"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.135/inference-engine-aarch64-apple-darwin.zip"
      sha256 "bc2d729db558be330143f4f90fecf32cc7e950c1465be825c8028e9bef17a0e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.135/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "beb4f1aa8b1aab72d8d8467de2e241f3dfcbf2fef94a617d071a1dc8c22492de"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.135/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "238c6eb57b52444d49d1537d5c91396b1fc9217debee800795aaec3b5434bd97"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
