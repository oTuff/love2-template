local push = require("vendor.push")
local loader = require("src.loader")
local player = require("src.models.player")
local enemy = require("src.models.enemy")

---@class Object
---@field x integer
---@field y integer
---@field sprite love.Image
---@field update? fun(self, dt:number)

function love.load()
	--[[ Constants(not supposed to change): denoted with CAPITALIZED snake_case ]]
	TILE_SIZE = 20
	GAME_WIDTH, GAME_HEIGHT = 800, 600

	-- Reading environment variable DEBUG and load the dbg tool
	Debug = nil
	if os.getenv("DEBUG") then
		Debug = require("tools.debugger")
	else
		Debug = setmetatable({}, { __index = function() return function() end end })
	end

	push.setupScreen(GAME_WIDTH, GAME_HEIGHT)
	love.graphics.setDefaultFilter("nearest", "nearest")
	love.graphics.setNewFont(36)

	--- A set of named values that represent the possible game states
	---@enum Gamestate
	GameState = {
		menu = 1,
		playing = 2,
		paused = 3,
		gameOver = 4,
	}

	-- Global `game` object
	Game = {
		--- @type Gamestate
		currentGameState = GameState.menu,
		assets = loader.load(),
	}
	-- The latest objects gets drawn on top
	--- @type Object[]
	Game.objects = {
		-- Static game objects
		{ x = 300, y = 300, sprite = Game.assets.images.test },
		{ x = 350, y = 400, sprite = Game.assets.images.test },

		-- Enemies
		enemy.new(400, 100),
		enemy.new(500, 150),
		enemy.new(600, 120),

		-- Player
		player.new(100, 100),
	}
end

---@param dt number
function love.update(dt)
	for _, obj in ipairs(Game.objects) do
		if obj.update then obj:update(dt) end
	end
end

function love.draw()
	if not Debug.__index then
		love.graphics.setColor(1, 1, 1)
		love.graphics.print(("FPS: %d"):format(love.timer.getFPS()), 8, 8)
		-- print(Debug.pp(Game))
		-- print(Debug.pp(Game.objects[1]))
	end

	push.start()
	love.graphics.clear(0, 0, 0.3) -- background

	for _, obj in ipairs(Game.objects) do
		-- print(Debug.pp(obj.sprite))
		love.graphics.draw(obj.sprite, obj.x, obj.y)
	end

	push.finish()
end

function love.resize()
	return push.resize()
end
