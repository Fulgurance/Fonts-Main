class Target < ISM::Software

    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}usr/share/fonts/dejavu")

        copyFile(   "#{buildDirectoryPath}/ttf/*.ttf",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/share/fonts/dejavu/")
    end

end
