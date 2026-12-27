class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.84"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.84/inference-engine-aarch64-apple-darwin.zip"
      sha256 "6d969395ec6fdf3eea6ee34c52aa384e422a5000da50fce095c885b88b4375bb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.84/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "22388bbf6d0b6379ec28f9205af1fc26e4667caa75634d23439a98a1b478c37c"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.84/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "0192d617ea64e9ef7d3b2cdb8fed2ea21de295fc97e5948fa149d305a49b7a7f"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
