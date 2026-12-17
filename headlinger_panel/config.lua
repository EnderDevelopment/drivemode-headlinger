Config = {}

-- Who can open the panel. Put the identifiers of the owner and developers here.
-- You can find your identifiers with: `status` in the server console, or from the database (users table / identifiers).
Config.Authorized = {
    owners = {
        -- 'license2:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx',
    },
    developers = {
        -- 'discord:123456789012345678',
        -- 'steam:1100001xxxxxxxxx',
    }
}

-- Chat/command word that opens the panel while sitting in a vehicle
Config.Command = 'headlinger'

-- Key hint shown in the panel (ESC closes)
Config.AllowPassengers = false -- true = front passenger can open it too, otherwise only the driver
