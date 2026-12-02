draw_set_font(fntCQMono);

typed_text = "";
program_text = "";
running = false;
viewing = true;
position = 1;
cursor = "|";
on = true;

project = -1;

///matricies
proj_mat = camera_get_proj_mat(view_camera[0]);
view_mat = camera_get_view_mat(view_camera[0]);
world_mat = matrix_world;

original_proj_mat = camera_get_proj_mat(view_camera[0]);
original_view_mat = camera_get_view_mat(view_camera[0]);
original_world_mat = matrix_world;

program_scroll_y = 0;
program_scroll_speed = 36;

variables_scroll_y = 0;
variables_scroll_speed = 36;

errors_scroll_y = 0;
errors_scroll_speed = 36;

view_vars = true;
view_console = true;

///graphics api
graphics_color = c_white;

sprites = {};
sprite_info = {};

can_delete = true;
can_move = true;

last_highlight_line = 0;
show_highlight = true;

show_program = true;
///async stuff
async_callbacks = [];
async_holding = [];
zip_async_callbacks = [];

global.COLORS = [c_black, c_white, c_maroon, c_red, c_green, c_lime, c_blue, c_aqua, c_orange, c_yellow, c_purple, c_fuchsia, c_silver, c_gray, c_navy, c_teal];
///RESERVED SYSTEM VARIABLES
function SPECIAL() constructor 
{
    WORDS = 
    {
        "KLEFT" : keyboard_check(vk_left),
        "KRIGHT" : keyboard_check(vk_right),
        "KUP" : keyboard_check(vk_up),
        "KDOWN" : keyboard_check(vk_down),
        "KSPACE" : keyboard_check(vk_space),
        "MX" : mouse_x/(((window_get_width()/6)*4)/800) ,
        "MY" : mouse_y/(((window_get_height()/4)*3)/600),
        "MLEFT" : mouse_check_button(mb_left),
        "MRIGHT" : mouse_check_button(mb_right),
        "PI" : pi,
        "TAU" : pi * 2,
        "EUL" : 2.718281828459045,
        "BLACK": c_black,
        "WHITE": c_white,
        "MAROON": c_maroon,
        "RED": c_red,
        "GREEN": c_green,
        "LIME": c_lime,
        "BLUE": c_blue,
        "AQUA": c_aqua,
        "ORANGE": c_orange,
        "YELLOW": c_yellow,
        "PURPLE": c_purple,
        "FUCHSIA": c_fuchsia,
        "SILVER": c_silver,
        "GRAY" : c_gray,
        "NAVY" : c_navy,
        "TEAL" : c_teal,
        "BUFF_FIXED": buffer_fixed,
        "BUFF_GROW" : buffer_grow,
        "BUFF_WRAP" : buffer_wrap,
        "BUFF_FAST" : buffer_fast,
        "BUFF_U8" : buffer_u8,
        "BUFF_S8" : buffer_s8, 
        "BUFF_U16": buffer_u16,
        "BUFF_S16": buffer_s16,
        "BUFF_U32": buffer_u32,
        "BUFF_S32": buffer_s32,
        "BUFF_U64": buffer_u64,
        "BUFF_F16": buffer_f16,
        "BUFF_F32": buffer_f32,
        "BUFF_F64": buffer_f64,
        "BUFF_TEXT": buffer_text,
        "BUFF_STRING": buffer_string,
        "BUFF_BOOL" : buffer_bool,
        "VERTEX_FORMAT_DEFAULT" : global.default_vertex_format,
        "CULL_CLOCKWISE" : 1,
        "CULL_COUNTERCLOCKWISE" : 2,
        "DONT_CULL" : 0,
        "AUDIO1" : 0,
        "AUDIO2" : 1,
        "AUDIO3" : 2, 
        "AUDIO4" : 3,
        "AUDIO5" : 4,
        "AUDIO6" : 5,
        "AUDIO7" : 6, 
        "AUDIO8" : 7,
        "AUDIO9" : 8,
        "AUDIO10" : 9,
        "AUDIO11" : 10, 
        "AUDIO12" : 11,
        "AUDIO13" : 12,
        "AUDIO14" : 13,
        "AUDIO15" : 14, 
        "AUDIO16" : 15,
        "SQUARE_WF": WAVEFORMS.square,
        "SAW_WF": WAVEFORMS.sawtooth,
        "TRI_WF": WAVEFORMS.triangle,
        "NOISE_WF": WAVEFORMS.noise,
        
    }
    
    KEYWORDS = 
    [
        "LET",
        "PRINT",
        "IF",
        "THEN",
        "ELSE",
        "GOTO",
        "GOSUB",
        "RETURN",
        "DIM",
        "END",
        "INPUT",
        "CLS",
        "VSYNC"
    ]
}

RESERVED = new SPECIAL();

call_later(0.5, time_source_units_seconds, function()
{
    on = !on;
}, true);

tasks = [];
program = new SCRIPT();
program.add_line("10 'TYPE NEW TO BEGIN A NEW BASIC PROGRAM", false);
program.add_line("20 'TYPE RUN OR HIT F5 TO RUN THE PROGRAM ", false);
program.add_line("30 'AND HIT ESCAPE TO GO BACK TO EDIT MODE", false);
program.add_line("40 'GMBASIC v26.11.30.2");
program.start();
back_task = -1;

char_width = string_width("M");
row_length = char_width*80;
ini_open("prefs.ini");

text_color = ini_read_real("SETTINGS", "TEXT", c_white);
back_color = ini_read_real("SETTINGS", "BACK", c_blue);

ini_close();

game_surface = surface_create(800, 600);
back_buffer = surface_create(800, 600);

if(room == rmRunnerOnly && program.lines[0] == "10 TYPE NEW TO BEGIN A NEW BASIC PROGRAM")
{
    load_project(true);
}

_scissor = gpu_get_scissor();




surface_cam = camera_create();
main_cam = camera_create();

last_w = window_get_width();
last_h = window_get_height();


///AUDIO
chip = new SOUND_CHIP();


_display_lines = [];
_row_h = 24;
_margin = 10;
_text_w = 800;
