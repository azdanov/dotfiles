if status is-interactive

    function __load_secret --argument-names name file
        test -r $file; or return 0 # missing file: skip silently
        read -l value <$file # first line only, no trailing newline
        test -n "$value"; or return 0 # empty file: skip
        set -gx $name $value
    end

    __load_secret GITHUB_API_KEY ~/.secrets/github
    __load_secret KAGI_API_KEY ~/.secrets/kagi
    __load_secret CDN77_TOKEN ~/.secrets/cdn77
    __load_secret HF_TOKEN ~/.secrets/hf_token
    __load_secret SEAFOAM_OBS_BASIC_AUTH ~/.secrets/seafoam-obs-basic-auth

    functions -e __load_secret # don't leave the helper defined

end
