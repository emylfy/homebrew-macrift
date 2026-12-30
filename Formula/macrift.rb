# Source-of-truth template for the macrift Homebrew formula.
# scripts/release-assets.sh renders this into the tap (emylfy/homebrew-macrift)
# on release with the published asset URL and SHA-256 checksum.
# Edit this template to change the generated formula.
class Macrift < Formula
  desc "Interactive macOS setup TUI with previewed, reversible changes"
  homepage "https://github.com/emylfy/macrift"
  url "https://github.com/emylfy/macrift/releases/download/v26.12/macrift-26.12.tar.gz"
  sha256 "1719c131e6ec6125e54b5230dc166fd7c43a5ce139e4693854fb3e7e742316f8"
  license "MIT"

  # bash 4.3+ is a hard requirement (macrift.sh exits on older); jq backs the
  # plugin subsystem; python3 backs the manifest/journal engine.
  depends_on "bash"
  depends_on "jq"
  depends_on :macos
  depends_on "python@3.13"

  def install
    # The whole tree must stay together — macrift.sh sources its siblings
    # relative to its own path (get_script_dir).
    libexec.install Dir["*"]
    # Wrapper puts Homebrew's bash 4+ first on PATH so `#!/usr/bin/env bash`
    # resolves to it, and keeps BASH_SOURCE pointing inside libexec.
    (bin/"macrift").write_env_script libexec/"macrift.sh",
                                     PATH: "#{formula_opt_bin("bash")}:$PATH"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/macrift --help")
  end
end
