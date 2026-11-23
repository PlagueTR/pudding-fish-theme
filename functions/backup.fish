# from CachyOS fish config
function backup --argument-names filename --description 'Copy FILE to FILE.bak'
    cp $filename $filename.bak
end
