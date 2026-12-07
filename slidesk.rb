class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.26.1"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "876613f721037202a7b4d0fe0deae53b3941c8e8f48d59e58b373e301331c8ec"
    MAC_AMD_SHA = "1131b3a7564426190ca201fcf9ab6148ca6b99ea92c860a4fe67e7a22ffbfc91"
    LINUX_ARM_SHA = "835d5f7633d2560b992e355586b9be701dbe85d336266df5c7e8dc75f1740656"
    LINUX_AMD_SHA = "a3ed25e7e4b7d0c3fd15f8f4916cf1837a77d5c81c26ae45792e9c1605645034"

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
