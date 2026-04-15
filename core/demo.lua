-- 定义模块表 M
local M = {}

-- 创建一个新的复数（内部辅助函数，挂载到模块后就不会警告了）
local function new(r, i)
	return { r = r, i = i }
end

-- 复数加法
function M.add(a, b)
	return new(a.r + b.r, a.i + b.i)
end
---------
-- 复数减法
function M.sub(a, b)
	return new(a.r - b.r, a.i - b.i)
end

-- 复数打印（方便调试）
function M.tostring(z)
	return string.format("%.1f + %.1fi", z.r, z.i)
end
----
-- 把 new 函数作为模块的构造方法导出
M.new = new
--<<<<<<< Updated upstream
---sdfasdf
--=======

-->>>>>>> Stashed changes
-- 导出模块  git add → git commit → git push
return M
--
