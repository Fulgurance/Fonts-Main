class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand( arguments:  "otb",
                    path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install-otb install fontdir",
                    path:       buildPath)
    end

end
