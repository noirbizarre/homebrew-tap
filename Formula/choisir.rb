# Homebrew formula template.
#
# `0.5.1` and the `@SHA256_*@` placeholders are substituted by
# .github/workflows/homebrew.yaml from the published release assets, and the
# result is pushed to noirbizarre/homebrew-tap as Formula/choisir.rb.
class Choisir < Formula
  desc "A toolkit for interactive terminal choices, built on Dialoguer."
  homepage "https://github.com/noirbizarre/choisir"
  version "0.5.1"
  license "MIT"

  # The release archive, not the raw executable: it carries the man pages and
  # completions the bare binary cannot. Homebrew strips the archive's single
  # top-level directory, so the paths in `install` start at `bin/`.
  #
  # This project tags without a `v` prefix, so the tag is `#{version}` as-is.
  on_macos do
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-arm64.tar.gz"
      sha256 "c453c3a13eccd45282294f24181c9a4915f38d35f292f10dc71201b5f6e5c9bb"
    end
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_darwin-amd64.tar.gz"
      sha256 "56541cee21f8b85f6abf84ad40cb17fabfe4adfed58aeefc92cbc6b3a3983c10"
    end
  end

  # musl rather than gnu: the binary is statically linked, so it runs on any
  # distribution Homebrew supports regardless of its glibc.
  on_linux do
    on_intel do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-amd64-musl.tar.gz"
      sha256 "a1511dc73de4f0fb2e3f1028d9ebaf644f569b4ebdbc536f0e99f67fb839938d"
    end
    on_arm do
      url "https://github.com/noirbizarre/choisir/releases/download/#{version}/choisir_#{version}_linux-arm64-musl.tar.gz"
      sha256 "a46bc09a92d2dc2f8edcea72fe57d9ccc4b726e2edabc1e66e6fbe04413aa38e"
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
