
display_set_gui_maximise();

///get some measurements for the GUI!
var _width = window_get_width();
var _height = window_get_height();
//I like to break my UI into sections, so I also store the "section" widths and heigths
var _seg_width = _width/6;
var _seg_height = _height/4;
camera_set_view_size(view_camera[0], _width, _height);

if(_width != last_w || _height != last_h)
{
    last_h = _height;
    last_w = _width;
    view_wport[0] = _width;
    view_hport[0] = _height;
    surface_resize(application_surface, _width, _height);
}



//draw system background
draw_set_color(global.theme[$ "BACKGROUND"]);
draw_rectangle(0, 0, _width, _height, false);

if (!surface_exists(back_buffer))
{
    back_buffer = surface_create(800, 600);
}

var _old_world = matrix_get(matrix_world);
var _old_view = matrix_get(matrix_view);
var _old_proj = matrix_get(matrix_projection);


if(!array_equals(program.graphics_last, program.graphics_build))
{
    surface_set_target(back_buffer);
    draw_clear_alpha(c_black, 0);
    
    var _graphics = objSystem.program.graphics;
    var _len = array_length(_graphics);
    
    for (var _i = 0; _i < _len; _i++)
    {
        var _item = _graphics[_i];
        
        if (_item.kind == "MATRIXSETWORLD")
        {
            matrix_set(matrix_world, _item.matrix);
            world_mat = matrix_get(matrix_world)
        }
        if (_item.kind == "MATRIXSETPROJ")
        {
            matrix_set(matrix_projection, _item.matrix);
            proj_mat = matrix_get(matrix_projection);
        }
        if (_item.kind == "MATRIXSETVIEW")
        {
            matrix_set(matrix_view, _item.matrix);
            view_mat = matrix_get(matrix_view);
        }
        if (_item.kind == "LINE")
        {
            draw_line_color(_item.x1, _item.y1, _item.x2, _item.y2, graphics_color, graphics_color);
        }
        else if (_item.kind == "TRI")
        {
            draw_triangle_color(_item.x1, _item.y1, _item.x2, _item.y2,_item.x3, _item.y3, graphics_color, graphics_color, graphics_color, true);
        }
        else if (_item.kind == "FTRI")
        {
            draw_triangle_color(_item.x1, _item.y1, _item.x2, _item.y2,_item.x3, _item.y3, graphics_color, graphics_color, graphics_color, false);
        }
        else if (_item.kind == "RECT")
        {
            draw_rectangle_color(_item.x1, _item.y1, _item.x2, _item.y2, graphics_color, graphics_color, graphics_color, graphics_color, true);
        }
        else if (_item.kind == "CIRC")
        {
            draw_circle_color(_item.x1, _item.y1, _item.x2, graphics_color, graphics_color, true);
        }
        else if (_item.kind == "FCIRC")
        {
            draw_circle_color(_item.x1, _item.y1, _item.x2, graphics_color, graphics_color, false);
        }
        else if (_item.kind == "FRECT")
        {
            draw_rectangle_color(_item.x1, _item.y1, _item.x2, _item.y2, graphics_color, graphics_color, graphics_color, graphics_color, false);
        }
        else if (_item.kind == "SETDRAWCOLOR")
        {
            graphics_color = _item.col;
        }
        else if (_item.kind == "DRAWSPRITE")
        {
            draw_sprite_ext(_item.sprite, _item.frame, _item.x, _item.y, 1, 1, 0, graphics_color, 1.0);
        }
        else if (_item.kind == "DRAWSPRITE_EXT")
        {
            draw_sprite_ext(_item.sprite, _item.frame, _item.x, _item.y, _item.xscale, _item.yscale, _item.rotation, _item.color, _item.alpha);
        }
        else if (_item.kind == "DRAWSPRITE_POS")
        {
            draw_sprite_pos(_item.sprite, _item.frame, _item.x1, _item.y1, _item.x2, _item.y2, _item.x3, _item.y3,_item.x4, _item.y4, _item.alpha);
        }
        else if (_item.kind == "DRAWSPRITE_STRETCHED")
        {
            draw_sprite_stretched(_item.sprite, _item.frame, _item.x1, _item.y1, _item.width, _item.height);
        }
        else if (_item.kind == "DRAW_TEXT")
        {
            draw_text(_item.x, _item.x, _item.text);
        }
        else if (_item.kind == "VERTEX_SUBMIT")
        {
            gpu_set_ztestenable(true);
            gpu_set_zwriteenable(true);
            gpu_set_cullmode(_item.cull);
            vertex_submit(_item.buffer, pr_trianglestrip, _item.tex);
            gpu_set_cullmode(cull_noculling);
            gpu_set_ztestenable(false);
            gpu_set_zwriteenable(false);
        }
    }
    surface_reset_target();
    program.graphics_last = program.graphics_build;
}



matrix_set(matrix_world, _old_world);
matrix_set(matrix_view, _old_view);
matrix_set(matrix_projection, _old_proj);


surface_set_target(back_buffer);
//draw text

draw_set_halign(fa_left);
draw_set_color(text_color);
var _display_string = "";
var _num = 0;
var _out = program.output;
var __len = string_length(_out);
for(var _i = 1; _i <= __len; _i++)
{
    var _c = string_char_at(_out, _i);
    
    if(_c == "\n" || _c == "\r")
    {
        _display_string += _c;
        _num = 0;
        continue;
    }
    
    if(_num == 80)
    {
        _display_string += "\r\n";
        _num = 0;
    }
    
    _display_string += _c;
    _num++;
}

var _row_h = 24;
var _max_rows = floor(_seg_height * 3 / _row_h);
var _rows = string_count("\n", _display_string) + 1;
if(_rows > _max_rows)
{
    repeat(_rows - _max_rows)
    {
        _display_string = string_delete(_display_string, 1, string_pos("\n", _display_string));
    }
}
draw_text_ext(10, 10, _display_string, _row_h, 800);
surface_reset_target();

if(room == rmConsole)
{
    draw_surface_stretched(back_buffer, 0, 0, _seg_width * 4, (_seg_height * 3));
}
else
{
    draw_surface_stretched(back_buffer, 0, 0, 800, 600);
}


if(program.waiting_for_input)
{
    draw_set_valign(fa_bottom);
    draw_text(10, _seg_height * 3, $">{program.input_text}");
    draw_set_valign(fa_top);
}


if(room == rmConsole)
{
    
    
    ///PROGRAM PANE
    var _pane_left = _seg_width * 4;
    if(viewing)
    {
        _pane_left = 0;
    }
    var _pane_top = 0;
    var _pane_width = _width - _pane_left;
    var _pane_height = _seg_height * 3; 
    var _line_h = 24;
    
    
    
    draw_set_color(global.theme[$ "BACKGROUND"]);
    draw_rectangle(_pane_left, _pane_top, _pane_left + _pane_width, _pane_top + _pane_height, false);
    var _ida_col = global.theme[$ "TEXT"];
    draw_set_color(_ida_col);
    
    draw_line_width_colour(_seg_width * 4, _seg_height * 3, _seg_width * 4,_height, 4, _ida_col, _ida_col);
    draw_line_width_colour(0, _seg_height * 3, _width, _seg_height * 3, 4, _ida_col, _ida_col);
    
    
    if(program.loaded && show_program)
    {
        var _display_text = typed_text;
        if(on)
        {
            _display_text = string_insert(cursor, _display_text, position);
        }
        draw_text(10, _height - 36, ">"+_display_text);
        
        gpu_set_scissor(_pane_left, _pane_top, _pane_width, _pane_height);
        
        
        var _line_count = array_length(program.lines);
        var _first_line = max(0, floor(program_scroll_y / _line_h));
        var _last_line = min(_line_count - 1, ceil((program_scroll_y + _pane_height) / _line_h));
        
        
        var _max_chars = 240;
        
        if (array_length(program.line_tokens) < _line_count)
        {
            array_resize(program.line_tokens, _line_count);
        }
        
        for (var _i = _first_line; _i <= _last_line; _i++)
        {
            var _y = _pane_top + (_i * _line_h) - program_scroll_y;
            var _line = program.lines[_i];
            
            if (_i == program.program_line && show_highlight)///highlighter
            {
                draw_set_color(global.theme[$ "CURRENT_LINE"]);///old inverter c_white - text_color
                draw_rectangle( _pane_left, _y, _pane_left + _pane_width, _y + _line_h, false );
            }
            
            var _entry = program.line_tokens[_i];
            if (!is_struct(_entry) || _entry.text != _line)
            {
                _entry = { text: _line, tokens: tokenizer(_line) };
                program.line_tokens[_i] = _entry;
            }
            
            var _tokens = _entry.tokens;
            var _count = array_length(_tokens);
            for (var _t = 0; _t < _count; _t++)
            {
                var _tok = _tokens[_t];
                if (_tok.start > _max_chars) break;
                
                draw_set_color(_tok.color);
                draw_text(_pane_left + (_tok.start - 1) * char_width, _y, string_copy(_line, _tok.start, min(_tok.length, _max_chars - _tok.start + 1)));
            }
            
            draw_set_color(text_color);
            
        }
       gpu_set_scissor(_scissor);
    }
        ///VARIABLES PANE
        _pane_left = _seg_width * 4;
        _pane_top = _seg_height * 3;
        _pane_width = _width - _pane_left;
        _pane_height = _height - _pane_top;  
        
        var _names = variable_struct_get_names(program.variables);
        var _count = array_length(_names);
        
        
        var _first = max(0, floor(variables_scroll_y / _line_h));
        var _last = min(_count - 1, ceil((variables_scroll_y + _pane_height) / _line_h));
        
        
        
        if(view_vars)
        {
            gpu_set_scissor(_pane_left, _pane_top, _pane_width, _pane_height);
            draw_set_color(global.theme[$ "TEXT"]);
            draw_text(_pane_left, _pane_top, "VARIABLES:");
    
            for (var _i = _first; _i <= _last; _i++)
            {
                var _y = _pane_top + _line_h + (_i * _line_h) - variables_scroll_y;
                
                var _name = _names[_i];
                var _value = variable_struct_get(program.variables, _name);
                
                draw_text(_pane_left, _y, _name + ": " + string(_value));
            }
            
            gpu_set_scissor(_scissor);
        }
        
         ///ERRORS PANE
        if(view_console)
        {
             _count = array_length(program.errors);
        
        
            _first = max(0, floor(errors_scroll_y / _line_h));
            _last = min(_count - 1, ceil((errors_scroll_y + _pane_height) / _line_h));
            
            
            gpu_set_scissor(_pane_left, _pane_top, _pane_width, _pane_height);
            draw_set_color(global.theme[$ "TEXT"]);
            draw_text(_pane_left, _pane_top, "CONSOLE:");
            
            for (var _i = _first; _i <= _last; _i++)
            {
                var _y = _pane_top + _line_h + (_i * _line_h) - errors_scroll_y;
                
                draw_text(_pane_left, _y, program.errors[_i]);
            }
            
            gpu_set_scissor(_scissor);
        }
    
}