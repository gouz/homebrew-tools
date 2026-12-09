class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.27.2"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "53ac96d2101ece237d1bbc6efc4119cd3d1ac96e5d800cc4a07fbc5334903afb"
    MAC_AMD_SHA = "d0abcc3e8634f0df4fa6e33c440cdfce698df36eae11ec6af347d98711e0bf5d"
    LINUX_ARM_SHA = "1454af342c3cc38a16cb31fd961f16533286310de94233e9626f69ba59782d8b"
    LINUX_AMD_SHA = "304f30044292e7173d9892ccfa7647c18dc1419f27c46f82dd0235a94c97201b"

    on_macos do
        on_arm do
            @@file_name = "slidesk_mac"
            sha256 MAC_ARM_SHA
        end
        on_intel do
            @@file_name = "slidesk_mac_intel"
            sha256 MAC_AMD_SHA
        end
    end
    on_linux do
        on_arm do
            @@file_name = "slidesk_linux-arm"
            sha256 LINUX_ARM_SHA
        end
        on_intel do
            @@file_name = "slidesk_linux-amd"
            sha256 LINUX_AMD_SHA
        end
    end

    url "#{BASE_URL}/#{@@file_name}.tar.gz"

    def install
        bin.install "#{@@file_name}" => "slidesk"
    end
end
