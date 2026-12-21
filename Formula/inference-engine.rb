class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.22"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.22/inference-engine-aarch64-apple-darwin.zip"
      sha256 "73244807bee5028cfe3796560c090b1e103f89823a38b237acd5a4edea6301ea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.22/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "62b2bfd3c2ed2aa6ee094d062f01b33da5c70a934ad3a26df828a6dada8298fb"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.22/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "dbd8f16f040caf243e012e76787a3e5199c3dca3bd313781c620b7e87b91f19e"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
