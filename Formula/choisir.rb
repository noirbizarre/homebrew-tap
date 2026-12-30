# Homebrew formula template.
#
# `0.5.2` and the `@SHA256_*@` placeholders are substituted by
# .github/workflows/homebrew.yaml from the published release assets, and the
# result is pushed to noirbizarre/homebrew-tap as Formula/choisir.rb.
class Choisir < Formula
  desc "A toolkit for interactive terminal choices, built on Dialoguer."
  homepage "https://github.com/noirbizarre/choisir"
  version "0.5.2"
  license "MIT"

  # The release archive, not the raw executable: it carries the man pages and
  # completions the bare binary cannot. Homebrew strips the archive's single
  # top-level directory, so the paths in `install` start at `bin/`.
  #
  # This project tags without a `v` prefix, so the tag is `#{version}` as-is.
  on_macos do
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-arm64.tar.gz"
      sha256 "c3443816be47b8a1d0e6be07f60972dd2193f760c226cb4162d3c19f8e7fe201"
    end
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-amd64.tar.gz"
      sha256 "c0f417f736a8af74eb61c306fec7b63d77e0f51c04c3a376c693efc036f645eb"
    end
  end

  # musl rather than gnu: the binary is statically linked, so it runs on any
  # distribution Homebrew supports regardless of its glibc.
  on_linux do
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-amd64-musl.tar.gz"
      sha256 "0a76c450de0c971363fd29cb26d0d3614001c19ad27d60a5cffb064ecbf7dcf3"
    end
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-arm64-musl.tar.gz"
      sha256 "db2ad1f4cc80fc5cb9a36b2af2c3aeb1f0a70f9d780e623b0ba4a6ff5957ffd9"
    end
  end

  def install
    bin.install "bin/choisir"

    # Each is optional: the archive only carries what the project generates.
    man1.install Dir["share/man/man1/*.1"] unless Dir["share/man/man1/*.1"].empty?
    bash_completion.install "share/bash-completion/completions/choisir" if File.exist?("share/bash-completion/completions/choisir")
    zsh_completion.install "share/zsh/site-functions/_choisir" if File.exist?("share/zsh/site-functions/_choisir")
    fish_completion.install "share/fish/vendor_completions.d/choisir.fish" if File.exist?("share/fish/vendor_completions.d/choisir.fish")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choisir --version")
  end
end
