-- orp-daily settings
Config = {
    -- A new day starts at this hour (0-23), in the server's own clock
    ResetHour = 6,

    -- Minutes a character must be online in this session before /daily works (stops quick alt logins)
    MinOnlineMinutes = 10,

    -- Days you may skip without losing your streak (0 = you must claim every day)
    GraceDays = 0,

    -- The reward per day of the streak. Day 1 is the first day, after the last day the list starts
    -- again at day 1 when Cycle is true, or stays on the last day when Cycle is false.
    -- money: amount; account: 'cash' or 'bank'; items: { { name = '7DTD item name', count = n } }
    Rewards = {
        { money = 250,  account = 'bank' },
        { money = 300,  account = 'bank' },
        { money = 400,  account = 'bank' },
        { money = 500,  account = 'bank' },
        { money = 600,  account = 'bank' },
        { money = 750,  account = 'bank' },
        { money = 1500, account = 'bank', items = { { name = 'drinkJarBoiledWater', count = 3 }, { name = 'foodCanChili', count = 2 } } },
    },
    Cycle = true,

    -- Remind a player in chat when /daily can be claimed
    Remind = true,

    -- /daily opens a screen with the week and a claim button; false claims straight away from chat
    UseNui = true,
}
