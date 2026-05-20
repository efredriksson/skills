-- Record shape: typed fields, .new() constructor,
-- setmetatable for method dispatch, one public method, one private method.

local record Worker
    id: integer
    label: string
    _ticks: integer

    new: function(integer, string): Worker
    tick: function(Worker)
    _log_tick: function(Worker)
end

function Worker.new(id: integer, label: string): Worker
    local self: Worker = setmetatable({}, {__index = Worker})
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
