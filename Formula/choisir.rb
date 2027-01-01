# Homebrew formula template.
#
# `0.7.0` and the `@SHA256_*@` placeholders are substituted by
# .github/workflows/homebrew.yaml from the published release assets, and the
# result is pushed to noirbizarre/homebrew-tap as Formula/choisir.rb.
class Choisir < Formula
  desc "A toolkit for interactive terminal choices, built on Dialoguer."
  homepage "https://github.com/noirbizarre/choisir"
  version "0.7.0"
  license "MIT"

  # The release archive, not the raw executable: it carries the man pages and
  # completions the bare binary cannot. Homebrew strips the archive's single
  # top-level directory, so the paths in `install` start at `bin/`.
  #
  # This project tags without a `v` prefix, so the tag is `#{version}` as-is.
  on_macos do
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-arm64.tar.gz"
      sha256 "a1f6e771b03022f0b8bdcb13780ba9dfee626289901dacbaf28f81a7c1dcaa91"
    end
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-amd64.tar.gz"
      sha256 "6efc77649e34001b0e0ce39369b642cc29c1a85a588dfd0b7d78f342fbf185a8"
    end
  end

  # musl rather than gnu: the binary is statically linked, so it runs on any
  # distribution Homebrew supports regardless of its glibc.
  on_linux do
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-amd64-musl.tar.gz"
      sha256 "5eacb3c3c1708e8beddf6442d9bb30bb16fa262abfbd92c794fef723a0df5043"
    end
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-arm64-musl.tar.gz"
      sha256 "d853af398ff3785739436fdfff47022603b9466c6ee4acac9012cb9b144acc52"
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
