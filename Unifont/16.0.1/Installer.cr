class Target < ISM::Software

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/share/fonts/unifont")

        copyFile(   path: "#{inSourceBuildPath}/Unifont-#{version}.pcf",
                    targetPath: "#{stagedPath}/usr/share/fonts/unifont/unifont.pcf")
    end

end
