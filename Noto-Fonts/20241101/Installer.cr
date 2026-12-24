class Target < ISM::Software
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}")

        moveFile(   path:       "#{buildPath}/usr",
                    newPath: "#{stagedPath}/usr")
    end

end
