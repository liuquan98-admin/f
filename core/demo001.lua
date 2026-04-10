local M = {}
--内部私有，封装实现，只给模块内部用

local function new(x, y)
	return { x = x, y = y }
end
--模块公开，对外接口，给外部文件调用
function M.add(a, b)
	return new(a.x + a.y, b.x + b.y)
end

function M.sub(a, b)
	return new(a.x - a.y, b.x - b.y)
end

function M.xx(a, b)
	return new(a.x * a.y, b.x * b.y)
end

M.new = new
return M
