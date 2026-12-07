class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.26.0"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "d46ff01cbba382058f371b51a0d7d714495a547b38bcf48afc3ff0e7bf9753b1"
    MAC_AMD_SHA = "3b6e32287437b5a85e9c4488c20a87f676b4aaee034d684158992b4d4ce01fb0"
    LINUX_ARM_SHA = "bffd06f562a7189cae7686583d09abea65a257b42c08eea8037d0e40d91d3e78"
    LINUX_AMD_SHA = "420560f50bd72f8b29eac83be48ced9c3ffdc629180d10da3b7e9b1bb3090601"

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
