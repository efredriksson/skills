-- Canonical single-concept Teal module.
-- Filename matches the module name (lowercase). Caller does:
--     local worker = require("worker")
--     local type Worker = worker.Worker
--
--     local w = worker.new(1, "alpha")
--     w:tick()

-- Requires would go here, e.g.:
-- local logger = require("logger")

local record Worker
    id: integer
    label: string
    _ticks: integer

    tick: function(Worker)
    _log_tick: function(Worker)
end

local worker = { Worker = Worker }

function worker.new(id: integer, label: string): Worker
    local self: Worker = setmetatable({}, { __index = Worker })
    self.id = id
    self.label = label
    self._ticks = 0
    return self
end

function Worker:tick()
    self._ticks = self._ticks + 1
    self:_log_tick()
end

function Worker:_log_tick()
    -- private helper; leading underscore marks it as internal
end

return worker
