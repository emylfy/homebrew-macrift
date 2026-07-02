# Source-of-truth template for the macrift Homebrew formula.
# scripts/release-assets.sh renders this into the tap (emylfy/homebrew-macrift)
# on release: https://github.com/emylfy/macrift/releases/download/v26.07/macrift-26.07.tar.gz and 5b7844ec26f6a1c7a6298da252c6609003f71db960493d48ab38f951ef6efc03 are substituted with the published asset URL and
# its sha256. Do not hand-edit Formula/macrift.rb in the tap — edit this instead.
class Macrift < Formula
  desc "Interactive macOS setup TUI with previewed, reversible changes"
  homepage "https://github.com/emylfy/macrift"
  url "https://github.com/emylfy/macrift/releases/download/v26.07/macrift-26.07.tar.gz"
  sha256 "5b7844ec26f6a1c7a6298da252c6609003f71db960493d48ab38f951ef6efc03"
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
