global.default_theme =
{
    "KEYWORDS" : c_orange,
    "RESERVED" : c_aqua,
    "VARIABLES": c_red,
    "FUNCTIONS": c_fuchsia,
    "STRINGS"  : c_yellow,
    "NUMBER"   : c_lime,
    "LINE_NUMBER": c_gray,
    "TEXT"     : c_white
};

global.theme = {};

if(file_exists("theme.json"))
{
    var _fi = file_text_open_read("theme.json");
    var _data = file_text_read_string(_fi);
    file_text_readln(_fi);
    file_text_close(_fi);
    global.theme  = json_parse(_data);
}



if(!struct_exists(global.theme, "TEXT"))
{
    global.theme = global.default_theme;
    
    var _fi = file_text_open_write("theme.json");
    var _data = file_text_write_string(_fi, json_stringify(global.default_theme));
    file_text_writeln(_fi);
    file_text_close(_fi);
}
