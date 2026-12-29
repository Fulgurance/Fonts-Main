class Target < ISM::Software
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}")

        moveFile(   path:       "#{inSourceBuildPath}/usr",
                    newPath: "#{stagedPath}/usr")
    end

end
