class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.26.3"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "4f8c7f0825ca9ac238656842af86d926776667d92e8bac2a43d4f608dc0dbd62"
    MAC_AMD_SHA = "31c8e4b970107f3ee3926645ad8cbf700559f608c5a213f0b310bce4ec499d6c"
    LINUX_ARM_SHA = "fb80f4fc20394abcb1a27bfc21643a81e7034cf6b8a62ea2369ed24b39c630b9"
    LINUX_AMD_SHA = "20572ae1f70f4b062723ad3624021989662a9cb0e2488f7a0ad758e0d0d0f3d8"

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
