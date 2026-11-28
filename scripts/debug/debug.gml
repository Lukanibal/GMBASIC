global.debug = new SCRIPT();

global.debug.add_line("10 LET A = 6", false);
global.debug.add_line("20 LET B = 7", false);
global.debug.add_line("30 LET C = 0", false);
global.debug.add_line("40 IF B = 0 THEN GOTO 80 ELSE GOTO 50", false);
global.debug.add_line("50 LET C = C + A", false);
global.debug.add_line("60 LET B = B - 1", false);
global.debug.add_line("70 GOTO 40", false);
global.debug.add_line("80 PRINT C", false);
global.debug.add_line("90 END", false);