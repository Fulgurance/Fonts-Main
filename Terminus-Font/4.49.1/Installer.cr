class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand( arguments:  "otb",
                    path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install-otb install fontdir",
                    path:       inSourceBuildPath)
    end

end
