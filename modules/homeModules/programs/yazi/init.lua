---@diagnostic disable: undefined-global

th.git = th.git or {}
th.git.modified_sign = " "
th.git.added_sign = " "
th.git.untracked_sign = "? "
th.git.ignored_sign = " "
th.git.deleted_sign = " "
th.git.updated_sign = " "

require("git"):setup()

Status:children_add(function(self)
    local h = self._current.hovered
    if h and h.link_to then
        return " -> " .. tostring(h.link_to)
    else
        return ""
    end
end, 3300, Status.LEFT)
