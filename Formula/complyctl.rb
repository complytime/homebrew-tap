class Complyctl < Formula
  desc "CLI for streamlining end-to-end compliance workflows"
  homepage "https://github.com/complytime/complyctl"
  url "https://github.com/complytime/complyctl/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "d1c137cbdc09b5b8439988bdac6fd521adc44a81cac93c1d40598fb10119378c"
  license "Apache-2.0"
  head "https://github.com/complytime/complyctl.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -X github.com/complytime/complyctl/internal/version.version=#{version}
      -X github.com/complytime/complyctl/internal/version.buildDate=#{time.iso8601}
      -X github.com/complytime/complyctl/internal/version.gitTreeState=clean
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/complyctl"
    generate_completions_from_executable(bin/"complyctl", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/complyctl version")
  end
end
