class Target < ISM::Software
    
    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/fonts/")

        moveFile("#{mainWorkDirectoryPath}/fonts/*","#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/fonts/")
    end

end
