# from CachyOS fish config
function mirror --description 'alias mirror sudo systemctl start reflector.service'
    sudo systemctl start reflector.service
end
