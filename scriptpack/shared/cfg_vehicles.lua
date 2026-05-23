Config = Config or {}

-- Jobs considered faction jobs (used by isFactionJob())
Config.FactionJobs = {
    'police',
    'ambulance',
    'fire',
    'mechanic',
    'bcso',
    'sasp',
    'doc',
}

-- Vehicles available per job name. minGrade is the minimum job grade required.
Config.Vehicle = {
    ['police'] = {
        { name = 'Police Cruiser',      model = 'police',    minGrade = 0 },
        { name = 'Police Cruiser 2',    model = 'police2',   minGrade = 0 },
        { name = 'Police Cruiser 3',    model = 'police3',   minGrade = 1 },
        { name = 'Police Rancher',      model = 'policeold1',minGrade = 2 },
        { name = 'Police SUV',          model = 'policet',   minGrade = 2 },
        { name = 'Police Bike',         model = 'policeb',   minGrade = 3 },
        { name = 'Police Unmarked',     model = 'police4',   minGrade = 4 },
        { name = 'Police Helicopter',   model = 'polmav',    minGrade = 5 },
    },
    ['ambulance'] = {
        { name = 'Ambulance',           model = 'ambulance', minGrade = 0 },
        { name = 'Ambulance Bike',      model = 'ambcar',    minGrade = 1 },
        { name = 'Fire Truck',          model = 'firetruk',  minGrade = 2 },
    },
    ['fire'] = {
        { name = 'Fire Truck',          model = 'firetruk',  minGrade = 0 },
        { name = 'Fire SUV',            model = 'fbi',       minGrade = 2 },
    },
    ['mechanic'] = {
        { name = 'Mechanic Van',        model = 'burrito3',  minGrade = 0 },
        { name = 'Flatbed',             model = 'flatbed',   minGrade = 1 },
        { name = 'Tow Truck',           model = 'towtruck',  minGrade = 2 },
    },
    ['bcso'] = {
        { name = 'Sheriff Cruiser',     model = 'sheriff',   minGrade = 0 },
        { name = 'Sheriff SUV',         model = 'sheriff2',  minGrade = 1 },
        { name = 'Sheriff Bike',        model = 'sheriffb',  minGrade = 3 },
    },
    ['sasp'] = {
        { name = 'SASP Cruiser',        model = 'policeb',   minGrade = 0 },
        { name = 'SASP SUV',            model = 'fbi2',      minGrade = 2 },
    },
    ['doc'] = {
        { name = 'Prison Bus',          model = 'pbus',      minGrade = 0 },
        { name = 'Prison Van',          model = 'riot',      minGrade = 2 },
    },
}
