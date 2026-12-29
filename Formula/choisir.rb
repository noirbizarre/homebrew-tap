# Homebrew formula template.
#
# `0.5.0` and the `@SHA256_*@` placeholders are substituted by
# .github/workflows/homebrew.yaml from the published release assets, and the
# result is pushed to noirbizarre/homebrew-tap as Formula/choisir.rb.
class Choisir < Formula
  desc "A toolkit for interactive terminal choices, built on Dialoguer."
  homepage "https://github.com/noirbizarre/choisir"
  version "0.5.0"
  license "MIT"

  # The release archive, not the raw executable: it carries the man pages and
  # completions the bare binary cannot. Homebrew strips the archive's single
  # top-level directory, so the paths in `install` start at `bin/`.
  #
  # This project tags without a `v` prefix, so the tag is `#{version}` as-is.
  on_macos do
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-arm64.tar.gz"
      sha256 "a566cf233328b83339c0587f140fe9a85b0a7319507dfa06aa1611cb9256884e"
    end
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-amd64.tar.gz"
      sha256 "77b5b6cfe0993ed47ea9c5428262fc2cb92371c85acd3a6d6c83cdd5b10e994f"
    end
  end

  # musl rather than gnu: the binary is statically linked, so it runs on any
  # distribution Homebrew supports regardless of its glibc.
  on_linux do
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-amd64-musl.tar.gz"
      sha256 "1420d15fd9bf05893fefa8f6df889ea3b9b73304e6c17b57b30e75067c9d6bf3"
    end
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-arm64-musl.tar.gz"
      sha256 "babc21b071436d366b8207f1666249665a12b137efd4559f645b99792055ceda"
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
