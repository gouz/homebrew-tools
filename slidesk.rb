class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.28.0"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "ea4f872cbff8bfda5c4eb6c2710e6513a6c07cb48cb2bc4ad18d98727a7047f6"
    MAC_AMD_SHA = "3f0fc6f5876202c52f52c65845f3c98690eb40520a7e9f5ea92ad2609d8bb36b"
    LINUX_ARM_SHA = "17e5888dab15f9853ab08d34d749909b34d6262c8232c7886a3bf27cb593773a"
    LINUX_AMD_SHA = "b68f168cc88ee183094d1fdb311fdb2ec78e19a3544a00f9673951c9514ca791"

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
