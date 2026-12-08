function onupdate
    set -l cmd
    set -l files
    set -l target files
    for arg in $argv
        switch $arg
            case --
                set target cmd
            case '*'
                set $target $$target $arg
        end
    end
    set -l main
    if not set -q cmd[1]
        set cmd $files[1]
    else
        set main $files[1]
    end
    while inotifywait $files
        $cmd $main
    end
end
