class Target < ISM::Software

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}usr/share/fonts/dejavu")

        copyFile(   path: "#{buildPath}/ttf/*.ttf",
                    targetPath: "#{stagedPath}usr/share/fonts/dejavu/")
    end

end
