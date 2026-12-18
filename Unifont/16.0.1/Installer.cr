class Target < ISM::Software

    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/fonts/unifont")

        copyFile(   "#{buildDirectoryPath}/Unifont-#{@information.version}.pcf",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/fonts/unifont/unifont.pcf")
    end

end
