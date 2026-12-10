---@meta currencies

--- Currencies let you define custom money in your levels and episodes. In combination with Lakitu Shop, you can then pay for things with Dragon Coins, Star Coins, Mushrooms, Cherries or whatever else you want.
local currencies = {}


--- Returns a registered currency of the given name.
---@param name string
---@return Currency currency
function currencies.getCurrency(name) end

--- Registers a currency by name and with optional icon. The icon is used in the Lakitu Shop.
---@param name string
---@param icon Texture?
---@return Currency currency
function currencies.registerCurrency(name,icon) end

--- All coin types. Uses the basegame coin counter to track of increments.
---@type Currency
currencies.CURRENCY_COINS = nil

--- Star Coins. Tracks the basegame star coin counter.
---@type Currency
currencies.CURRENCY_STARCOINS = nil

--- The Dragon Coin NPC.
---@type Currency
currencies.CURRENCY_DRAGONCOINS = nil

---@class CurrencyLimit
---@field value number The most the currency can be
---@field func function The function that runs when the limit is exceeded
local climit

---@class Currency
---@field hijackDefaultCounter boolean True for CURRENCY_COINS. This indicates that a currency reads the default coin counter. If a currency doing this is registered, the default coin counter will always be 0, and the hijacking currency's counter will see changes to what would otherwise be the default coin counter instead.
---@field name string Name of the counter.
---@field icon Texture? Icon of the counter.
---@field _value number Internal value of currency
---@field _limit CurrencyLimit? Internal value of limit
---@field _cointypes table<integer,number> Internal map of NPC IDs to their value when collected
local currency = {}

--- Registers a coin to the currency. The value determines by how much the counter increases.
---@param id integer
---@param value number
function currency:registerCoin(id,value) end


--- Registers a limit to the currency. The first argument is the upper bound of the coin counter value. The second is an optional function that executes once the limit is hit. It gets the number of coins that could not be obtained passed. Use this function to, for example, clear the counter and give players a 1-up.
---@param limit number
---@param reactionFunction function?
function currency:registerLimit(limit,reactionFunction) end

--- Add money to the counter. Negative values subtract, but cannot go below 0.
---@param value number
function currency:addMoney(value) end

--- Sets the absolute value of the counter. Cannot go below 0 or exceed the limit.
---@param value number
function currency:setMoney(value) end

--- Returns the current value of the counter.
---@return number value
function currency:getMoney() end

--- Compares the counter value to another number. True if the counter value is greater. Returns the difference as a second arg.
---@param valueToCompareTo number
---@return boolean counterValueIsGreater
---@return number difference
function currency:compareMoney(valueToCompareTo) end

--- Draws the counter. This is a sample draw function. Override the draw function in your code to your liking to match the style of your hud.
---@param x number?
---@param y number?
---@param priority number?
---@param textOffsetX number?
function currency:draw(x,y,priority,textOffsetX) end

return currencies