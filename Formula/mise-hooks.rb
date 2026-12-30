# Homebrew formula template.
#
# `0.1.0` and the `@SHA256_*@` placeholders are substituted by
# .github/workflows/homebrew.yaml from the published release assets, and the
# result is pushed to noirbizarre/homebrew-tap as Formula/mise-hooks.rb.
class MiseHooks < Formula
  desc "A lightweight version-control hooks adapter for Mise tasks"
  homepage "https://github.com/noirbizarre/mise-hooks"
  version "0.1.0"
  license "MIT"

  # The release archive, not the raw executable: it carries the man pages and
  # completions the bare binary cannot. Homebrew strips the archive's single
  # top-level directory, so the paths in `install` start at `bin/`.
  #
  # This project tags without a `v` prefix, so the tag is `#{version}` as-is.
  on_macos do
    on_arm do
      url "https://github.com/noirbizarre/mise-hooks/releases/download/#{version}/mise-hooks_#{version}_darwin-arm64.tar.gz"
      sha256 "6a83af096a6e57678c5eb123087f56226e8da545f7a4b6cc4f752c38922bd681"
    end
    on_intel do
      url "https://github.com/noirbizarre/mise-hooks/releases/download/#{version}/mise-hooks_#{version}_darwin-amd64.tar.gz"
      sha256 "60290c83547b6a705c15f8d158b25f5db4128ff379deb9095f46d7a251ece7cc"
    end
  end

  # musl rather than gnu: the binary is statically linked, so it runs on any
  # distribution Homebrew supports regardless of its glibc.
  on_linux do
    on_intel do
      url "https://github.com/noirbizarre/mise-hooks/releases/download/#{version}/mise-hooks_#{version}_linux-amd64-musl.tar.gz"
      sha256 "6114c80e0271b870352329983749a580b85ff0b13637374610caaca0a7a4b1cc"
    end
    on_arm do
      url "https://github.com/noirbizarre/mise-hooks/releases/download/#{version}/mise-hooks_#{version}_linux-arm64-musl.tar.gz"
      sha256 "f2c69fc7469c615491d73208fc0868bae9c26bfd6baa157bc87e6b65640c0f54"
    end
  end

  def install
    bin.install "bin/mh"

    # Each is optional: the archive only carries what the project generates.
    man1.install Dir["share/man/man1/*.1"] unless Dir["share/man/man1/*.1"].empty?
    bash_completion.install "share/bash-completion/completions/mh" if File.exist?("share/bash-completion/completions/mh")
    zsh_completion.install "share/zsh/site-functions/_mh" if File.exist?("share/zsh/site-functions/_mh")
    fish_completion.install "share/fish/vendor_completions.d/mh.fish" if File.exist?("share/fish/vendor_completions.d/mh.fish")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mh --version")
  end
end
