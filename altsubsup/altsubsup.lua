--
-- This is file `altsubsup.lua',
-- generated with the docstrip utility.
--
-- The original source files were:
--
-- altsubsup.dtx  (with options: `lua,prefix')
-- 
-- This is a generated file.
-- 
-- Copyright (C) 2022-2026 by Julien Labbé <Julien.Labbe@univ-grenoble-alpes.fr>
-- 
-- This file may be distributed and/or modified under the conditions of the LaTeX
-- Project Public License (LPPL), either version 1.3c of this license or (at your
-- option) any later version. The latest version of this license is in the file
-- https://www.latex-project.org/lppl.txt
-- 
local SUB_CMD = [[\UseName{altsubsup_alt_subscript:w}[]]
local function dosub_subscript ( s )
   return ( s:gsub("_%[", SUB_CMD) )
end

local SUP_CMD = [[\UseName{altsubsup_alt_superscript:w}[]]
local function dosub_superscript ( s )
   return ( s:gsub("%^%[", SUP_CMD) )
end

local function enable_subscript ()
    if not luatexbase.in_callback ("process_input_buffer",
            "altsubsup subscript")
    then
        luatexbase.add_to_callback ( "process_input_buffer",
            dosub_subscript, "altsubsup subscript")
    end
end

local function enable_superscript ()
    if not luatexbase.in_callback ("process_input_buffer",
            "altsubsup superscript")
    then
        luatexbase.add_to_callback ( "process_input_buffer",
            dosub_superscript, "altsubsup superscript" )
    end
end

local function disable_subscript ()
    if luatexbase.in_callback ("process_input_buffer",
            "altsubsup subscript")
    then
        luatexbase.remove_from_callback("process_input_buffer",
            "altsubsup subscript")
    end
end

local function disable_superscript ()
    if luatexbase.in_callback ("process_input_buffer",
            "altsubsup superscript")
    then
        luatexbase.remove_from_callback("process_input_buffer",
            "altsubsup superscript")
    end
end

local funid = luatexbase.new_luafunction('__altsubsup_enable_subscript:')
lua.get_functions_table()[funid]=enable_subscript
token.set_lua('__altsubsup_enable_subscript:', funid)

local funid = luatexbase.new_luafunction('__altsubsup_enable_superscript:')
lua.get_functions_table()[funid]=enable_superscript
token.set_lua('__altsubsup_enable_superscript:', funid)

local funid = luatexbase.new_luafunction('__altsubsup_disable_subscript:')
lua.get_functions_table()[funid]=disable_subscript
token.set_lua('__altsubsup_disable_subscript:', funid)

local funid = luatexbase.new_luafunction('__altsubsup_disable_superscript:')
lua.get_functions_table()[funid]=disable_superscript
token.set_lua('__altsubsup_disable_superscript:', funid)

-- 
--
-- End of file `altsubsup.lua'.
