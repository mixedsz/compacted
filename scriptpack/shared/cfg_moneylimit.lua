cfg = {}

cfg.max = {
    ['bank'] = 200000000,
    ['money'] = 200000000,
    ['black_money'] = 200000000
}

cfg.whitelisted_groups = { 'admin' } -- Whitelisted group(s)
cfg.flag = 'kick' -- kick, wipe, log (Kick = Kick & Wipes players money | Wipe = Only wipe players money | Log = Only log to discord [cfg.webhook must be filled out]) [Both Kick & Wipe log if you have it filled out below]

cfg.checkTime = 5 -- Seconds
cfg.webhook = 'https://discordapp.com/api/webhooks/1392689035465723956/YwYGsUIZ-8FRCQeeylENj_98REl7QqWaXskYjbhJCJcvEznRI0y1lflGwLiFIv5_AMCF' -- The webhook the logs are sent to