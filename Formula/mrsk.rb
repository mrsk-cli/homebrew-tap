class Mrsk < Formula
  desc "Manage Git worktrees beside a configured main checkout"
  homepage "https://github.com/mrsk-cli/mrsk"
  url "https://github.com/mrsk-cli/mrsk/archive/refs/tags/v0.1.6.tar.gz"
  sha256 "dd1252cc3d262c8668b6bb3fbb29df903ec3f9024b2ad51fb7fd4aa56a8d190a"
  license "MIT"

  depends_on "open-code-review"
  uses_from_macos "git"
  uses_from_macos "ruby"
  uses_from_macos "zsh"

  def install
    system "make", "mrsk", "MRSK_VERSION=#{version}"
    bin.install "mrsk"

    if OS.mac?
      system "make", "macos-app"
      libexec.install "dist/Worktree Target Branch Updater.app"
      updater = libexec/"Worktree Target Branch Updater.app"/"Contents/Resources/worktree-target-branch-updater"
      bin.install_symlink updater
    else
      bin.install "worktree-target-branch-updater"
    end
  end

  test do
    assert_match "mrsk #{version}", shell_output("#{bin}/mrsk --version")
    assert_match "mrsk()", shell_output("#{bin}/mrsk shell-init")
    assert_match "ocr review", shell_output("#{bin}/mrsk review --help")
  end
end
