class Target < ISM::Software
    
    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}")

        moveFile(   path:       "#{buildDirectoryPath}/usr",
                    newPath: "#{builtSoftwareDirectoryPath}/#{rootPath}/usr")
    end

end
