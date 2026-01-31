--------------------------------------------------------------------------------
-- Utility Functions
--------------------------------------------------------------------------------

function _(str, ...)
    local locale = Config.Locales[Config.Locale] or Config.Locales['en']
    if locale and locale[str] then
        return string.format(locale[str], ...)
    end
    return str
end
