global.function_bridge =
{
    "SQRT" : function_ids.SQRT, 
    "ABS" : function_ids.ABS,
    "COS" : function_ids.COS,
    "SIN" : function_ids.SIN,
    "TAN" : function_ids.TAN,
    "MAX" : function_ids.MAX, 
    "MIN" : function_ids.MIN,
    "FLOOR" : function_ids.FLOOR,
    "CEIL" : function_ids.CEIL,
    "ROUND" : function_ids.ROUND,
    "SIGN" : function_ids.SIGN,
    "ARCTAN" : function_ids.ARCTAN,
    "ARCTAN2" : function_ids.ARCTAN2,
    "SQR" : function_ids.SQR,
    "RANDOM" : function_ids.RANDOM,
    "POW" : function_ids.POW,
    "LOG" : function_ids.LOG,
    "CLAMP" : function_ids.CLAMP,
    "LERP" : function_ids.LERP,
    "LENGTHDIRX" : function_ids.LENGTHDIRX, 
    "LENGTHDIRY" : function_ids.LENGTHDIRY, 
    "LENGTHDIRZ" : function_ids.LENGTHDIRZ,
    "POINTDIR" : function_ids.POINTDIR,
    "POINTDIST" : function_ids.POINTDIST,
    "POINTDIST3D" : function_ids.POINTDIST3D,
    "MOD" : function_ids.MOD,
    "DIV" : function_ids.DIV,
    "FRAC" : function_ids.FRAC,
    "RAD" : function_ids.RAD, 
    "DEG" : function_ids.DEG, 
    
    "MATRIXSETWORLD" : function_ids.MATRIXSETWORLD,
    "MATRIXSETVIEW" : function_ids.MATRIXSETVIEW,
    "MATRIXSETPROJ" : function_ids.MATRIXSETPROJ,
    "MATRIXBUILD" : function_ids.MATRIXBUILD,
    "MATRIXBUILDID" : function_ids.MATRIXBUILDID,
    "MATRIXBUILDLOOKAT" : function_ids.MATRIXBUILDLOOKAT,
    "MATRIXBUILDPROJORTHO" : function_ids.MATRIXBUILDPROJORTHO,
    "MATRIXBUILDPROJPERS" : function_ids.MATRIXBUILDPROJPERS,
    "MATRIXBUILDPROJPERSFOV" : function_ids.MATRIXBUILDPROJPERSFOV,
    
    "LINE" : function_ids.LINE,
    "TRI" : function_ids.TRI,
    "RECT" : function_ids.RECT,
    "CIRC" : function_ids.CIRC,
    "FTRI" : function_ids.FTRI,
    "FRECT" : function_ids.FRECT,
    "FCIRC" : function_ids.FCIRC,
    "DRAWSPRITE" : function_ids.DRAWSPRITE,
    "SETDRAWCOLOR" : function_ids.SETDRAWCOLOR,
    "MAKECOLORRGB" : function_ids.MAKECOLORRGB,
    
    "GETTIMER" : function_ids.GETTIMER,
    
    "KEYCHECK" : function_ids.KEYCHECK,
    "KEYCHECK_PRESSED" : function_ids.KEYCHECK_PRESSED,
    "KEYCHECK_RELEASED" : function_ids.KEYCHECK_RELEASED,
    
    "BUFF_CREATE" : function_ids.BUFF_CREATE,
    "BUFF_SEEK" : function_ids.BUFF_SEEK,
    "BUFF_PEEK" : function_ids.BUFF_PEEK,
    "BUFF_READ" : function_ids.BUFF_READ,
    "BUFF_WRITE" : function_ids.BUFF_WRITE,
    "BUFF_POKE" : function_ids.BUFF_POKE,
    "BUFF_DELETE" : function_ids.BUFF_DELETE,
    "BUFF_TELL" : function_ids.BUFF_TELL,
    "BUFF_CREATE_FROM_VERTEX_BUFF" : function_ids.BUFF_CREATE_FROM_VERTEX_BUFF,
    
    "FOPEN" : function_ids.FOPEN, 
    "FREAD_LINE_STRING" : function_ids.FREAD_LINE_STRING, 
    "FREAD_LINE_NUMBER" : function_ids.FREAD_LINE_NUMBER,
    "FWRITE_LINE_STRING" : function_ids.FWRITE_LINE_STRING,  
    "FWRITE_LINE_NUMBER" : function_ids.FREAD_LINE_NUMBER, 
    "FCLOSE" : function_ids.FCLOSE, 
    "BUFF_SAVE" : function_ids.BUFF_SAVE, 
    "BUFF_LOAD" : function_ids.BUFF_LOAD, 
    "HTTP_GET" : function_ids.HTTP_GET, 
    "HTTP_POST" : function_ids.HTTP_POST, 
    "HTTP_GET_FILE" : function_ids.HTTP_GET_FILE, 
    "FEXISTS" : function_ids.FEXISTS, 
    //more sprite funcs
    "DRAWSPRITE_EXT" : function_ids.DRAWSPRITE_EXT,
    "DRAWSPRITE_STRETCHED" : function_ids.DRAWSPRITE_STRETCHED,
    "DRAWPSRITE_POS" : function_ids.DRAWSPRITE_POS,
    "DRAWPSRITE_PART" : function_ids.DRAWSPRITE_PART,
    "DRAWPSRITE_GENERAL" : function_ids.DRAWSPRITE_GENERAL,
    ///ARRAYS
    "ARRAY_PUSH" : function_ids.ARRAY_PUSH,
    "ARRAY_POP" : function_ids.ARRAY_POP,
    "ARRAY_SHIFT" : function_ids.ARRAY_SHIFT,
    "ARRAY_SHUFFLE" : function_ids.ARRAY_SHUFFLE,
    
    //TEXTURE
    "SPRITE_GET_TEXTURE" : function_ids.SPRITE_GET_TEXTURE,
    
    //VERTEX BUFFS
    "VERTEX_BUFF_CREATE" : function_ids.VERTEX_BUFF_CREATE,
    "VERTEX_GET_BUFF_SIZE" : function_ids.VERTEX_GET_BUFF_SIZE,
    "VERTEX_BUFF_NUM" : function_ids.VERTEX_BUFF_NUM,
    "VERTEX_BUFF_DELETE" : function_ids.VERTEX_BUFF_DELETE,
    "VERTEX_BEGIN" : function_ids.VERTEX_BEGIN,
    "VERTEX_POSITION_3D" : function_ids.VERTEX_POSITION_3D,
    "VERTEX_COLOR" : function_ids.VERTEX_COLOR,
    "VERTEX_TEXCOORD" : function_ids.VERTEX_TEXCOORD,
    "VERTEX_END" : function_ids.VERTEX_END,
    "VERTEX_SUBMIT" : function_ids.VERTEX_SUBMIT,
    "VERTEX_BUFF_CREATE_FROM_BUFF" : function_ids.VERTEX_BUFF_CREATE_FROM_BUFF,
    "VERTEX_BUFF_SAVE" : function_ids.VERTEX_BUFF_SAVE,
    "VERTEX_BUFF_LOAD" : function_ids.VERTEX_BUFF_LOAD,
    
    ///sphere is vis
    "SPHERE_IS_VISIBLE" : function_ids.SPHERE_IS_VISIBLE,
    
    ///zip files?
    "ZIP_UNZIP" : function_ids.ZIP_UNZIP,
    
    //sounds
    "TONE" : function_ids.TONE,
    
    ///tetx funcs
    "DRAW_TEXT" : function_ids.DRAW_TEXT,
    
}





















