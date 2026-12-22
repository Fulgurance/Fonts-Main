class Target < ISM::Software
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/share/fonts/")

        moveFile(path: "#{sourcePath}/fonts/*",newPath: "#{stagedPath}/usr/share/fonts/")
    end

end
