global.default_theme =
{
    "KEYWORDS" : c_orange,
    "RESERVED" : c_aqua,
    "VARIABLES": c_red,
    "FUNCTIONS": c_fuchsia,
    "STRINGS"  : c_yellow,
    "NUMBER"   : c_lime,
    "LINE_NUMBER": c_gray,
    "TEXT"     : c_white,
    "BACKGROUND" : c_black,
    "CURRENT_LINE" : c_silver,
    "COMMENTS" : c_teal
};

global.theme = {};



function load_theme(_file_name)
{
    var _fi = file_text_open_read(_file_name);
    var _data = "";
    while (!file_text_eof(_fi))
    {
        _data += file_text_read_string(_fi);
        file_text_readln(_fi);
    }
    file_text_close(_fi);
    global.theme = json_parse(_data);
    
    var _keys = variable_struct_get_names(global.theme);
    for (var _k = 0; _k < array_length(_keys); _k++)
    {
        var _key = _keys[_k];
        var _val = global.theme[$ _key];
        
        if (is_string(_val))
        {
            var _col = hex_to_color(_val);
            if (is_undefined(_col))
            {
                _col = struct_exists(global.default_theme, _key) ? global.default_theme[$ _key] : c_white;
            }
            global.theme[$ _key] = _col;
        }
    }
    
    var _fi = file_text_open_write(program_directory+"theme.json");
    var _data = file_text_write_string(_fi, json_stringify(global.theme));
    file_text_writeln(_fi);
    file_text_close(_fi);
}

if(file_exists(program_directory+"theme.json"))
load_theme(program_directory+"theme.json");

if(!struct_exists(global.theme, "COMMENTS"))
{
    global.theme = global.default_theme;
    
    var _fi = file_text_open_write(program_directory+"theme.json");
    var _data = file_text_write_string(_fi, json_stringify(global.default_theme));
    file_text_writeln(_fi);
    file_text_close(_fi);
}

///load hex from file because GM hates me and won't load a hex value from JSON
function hex_to_color(_hex)
{
    var _s = string_upper(string_replace(_hex, "#", ""));
    
    if (string_length(_s) == 3)
    {
        _s = string_char_at(_s, 1) + string_char_at(_s, 1) + string_char_at(_s, 2) + string_char_at(_s, 2) + string_char_at(_s, 3) + string_char_at(_s, 3);
    }
    
    if (string_length(_s) != 6)
    {
        return undefined;
    }
    
    
    var _digits = "0123456789ABCDEF";
    var _v = [];
    for (var _i = 1; _i <= 6; _i++)
    {
        var _p = string_pos(string_char_at(_s, _i), _digits);
        if (_p == 0)
        {
            return undefined;
        }
        array_push(_v, _p - 1);
    }
    
    return make_colour_rgb(_v[0] * 16 + _v[1], _v[2] * 16 + _v[3], _v[4] * 16 + _v[5]);
}