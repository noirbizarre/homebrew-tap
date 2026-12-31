# Homebrew formula template.
#
# `0.6.0` and the `@SHA256_*@` placeholders are substituted by
# .github/workflows/homebrew.yaml from the published release assets, and the
# result is pushed to noirbizarre/homebrew-tap as Formula/choisir.rb.
class Choisir < Formula
  desc "A toolkit for interactive terminal choices, built on Dialoguer."
  homepage "https://github.com/noirbizarre/choisir"
  version "0.6.0"
  license "MIT"

  # The release archive, not the raw executable: it carries the man pages and
  # completions the bare binary cannot. Homebrew strips the archive's single
  # top-level directory, so the paths in `install` start at `bin/`.
  #
  # This project tags without a `v` prefix, so the tag is `#{version}` as-is.
  on_macos do
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-arm64.tar.gz"
      sha256 "4eda1cde3dd224de7a14099cec6c84de9ea419ed8b872cabd8545596d27584a8"
    end
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-amd64.tar.gz"
      sha256 "9d6c7f456221e3540482fdb46f7d71c838762846db2514d0dbbb97ab0a8ecbf5"
    end
  end

  # musl rather than gnu: the binary is statically linked, so it runs on any
  # distribution Homebrew supports regardless of its glibc.
  on_linux do
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-amd64-musl.tar.gz"
      sha256 "ed29e5eb0a3cd566b5a71837bc971624a3b4cf6d8c7f7398d8cba7d17616ab3c"
    end
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-arm64-musl.tar.gz"
      sha256 "3a6d7a5acba470fbe3d2590082e6f37e908e9dda019ee70ab685be73832c5bcf"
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
