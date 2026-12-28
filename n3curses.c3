module n3curses;

// 1. Text attributes (A_*)
const int NCURSES_ATTR_SHIFT = 8;

fn int ncurses_bits(uint mask, int shift) @inline
{
    return (int)(mask << (shift + NCURSES_ATTR_SHIFT));
}

fn int color_pair(short n) @inline
{
    return ncurses_bits((uint)n, 0) & 0xff00;
}

const int A_NORMAL     = 0;
const int A_ATTRIBUTES = ~0xff;
const int A_CHARTEXT   = 0xff;
const int A_COLOR      = 0xff00;
const int A_STANDOUT   = 1 << 16;
const int A_UNDERLINE  = 1 << 17;
const int A_REVERSE    = 1 << 18;
const int A_BLINK      = 1 << 19;
const int A_DIM        = 1 << 20;
const int A_BOLD       = 1 << 21;
const int A_ALTCHARSET = 1 << 22;
const int A_INVIS      = 1 << 23;
const int A_PROTECT    = 1 << 24;

// 2. Window coordinates and dimensions (get*yx)
fn void get_yx(Window* win, int* y, int* x) @inline { *y = getcury(win); *x = getcurx(win); }
fn void get_max_yx(Window* win, int* y, int* x) @inline { *y = getmaxy(win); *x = getmaxx(win); }
fn void get_beg_yx(Window* win, int* y, int* x) @inline { *y = getbegy(win); *x = getbegx(win); }
fn void get_par_yx(Window* win, int* y, int* x) @inline { *y = getpary(win); *x = getparx(win); }

// 3. Auto-generated mvw* and mv* wrappers
fn int mvwaddstr(Window* win, int y, int x, char* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return waddstr(win, arg1);
}

fn int mvwinstr(Window* win, int y, int x, char* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winstr(win, arg1);
}

fn int mvwsetscrreg(Window* win, int y, int x, int arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wsetscrreg(win, arg1, arg2);
}

fn int mvsetscrreg(int y, int x, int arg1, int arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return setscrreg(arg1, arg2);
}

fn int mvwinsstr(Window* win, int y, int x, char* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winsstr(win, arg1);
}

fn int mvwinsnstr(Window* win, int y, int x, char* arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winsnstr(win, arg1, arg2);
}

fn int mvwattron(Window* win, int y, int x, int arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattron(win, arg1);
}

fn int mvattron(int y, int x, int arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attron(arg1);
}

fn int mvwresize(Window* win, int y, int x, int arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wresize(win, arg1, arg2);
}

fn int mvwechochar(Window* win, int y, int x, Chtype arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wechochar(win, arg1);
}

fn int mvechochar(int y, int x, Chtype arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return echochar(arg1);
}

fn int mvwtouchln(Window* win, int y, int x, int arg1, int arg2, int arg3) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wtouchln(win, arg1, arg2, arg3);
}

fn int mvwinchstr(Window* win, int y, int x, Chtype* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winchstr(win, arg1);
}

fn int mvwecho_wchar(Window* win, int y, int x, void* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wecho_wchar(win, arg1);
}

fn int mvecho_wchar(int y, int x, void* arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return echo_wchar(arg1);
}

fn int mvwgetnstr(Window* win, int y, int x, char* arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wgetnstr(win, arg1, arg2);
}

fn int mvwaddch(Window* win, int y, int x, Chtype arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return waddch(win, arg1);
}

fn int mvwredrawln(Window* win, int y, int x, int arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wredrawln(win, arg1, arg2);
}

fn int mvwattr_on(Window* win, int y, int x, AttrT arg1, void* arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattr_on(win, arg1, arg2);
}

fn int mvattr_on(int y, int x, AttrT arg1, void* arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attr_on(arg1, arg2);
}

fn int mvwstandend(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wstandend(win);
}

fn int mvstandend(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return standend();
}

fn int mvwhline_set(Window* win, int y, int x, void* arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return whline_set(win, arg1, arg2);
}

fn int mvwbkgd(Window* win, int y, int x, Chtype arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wbkgd(win, arg1);
}

fn int mvbkgd(int y, int x, Chtype arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return bkgd(arg1);
}

fn int mvwattr_set(Window* win, int y, int x, AttrT arg1, short arg2, void* arg3) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattr_set(win, arg1, arg2, arg3);
}

fn int mvattr_set(int y, int x, AttrT arg1, short arg2, void* arg3) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attr_set(arg1, arg2, arg3);
}

fn int mvwclrtoeol(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wclrtoeol(win);
}

fn int mvclrtoeol(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return clrtoeol();
}

fn int mvwinsertln(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winsertln(win);
}

fn int mvinsertln(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return insertln();
}

fn int mvwerase(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return werase(win);
}

fn int mverase(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return erase();
}

fn int mvwvline_set(Window* win, int y, int x, void* arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wvline_set(win, arg1, arg2);
}

fn int mvwclear(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wclear(win);
}

fn int mvclear(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return clear();
}

fn int mvwnoutrefresh(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wnoutrefresh(win);
}

fn int mvwdelch(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wdelch(win);
}

fn int mvwinsch(Window* win, int y, int x, Chtype arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winsch(win, arg1);
}

fn int mvwgetdelay(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wgetdelay(win);
}

fn int mvwborder_set(Window* win, int y, int x, void* arg1, void* arg2, void* arg3, void* arg4, void* arg5, void* arg6, void* arg7, void* arg8) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wborder_set(win, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
}

fn int mvborder_set(int y, int x, void* arg1, void* arg2, void* arg3, void* arg4, void* arg5, void* arg6, void* arg7, void* arg8) @inline
{
    if (move(y, x) == ERR) return ERR;
    return border_set(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
}

fn int mvwgetstr(Window* win, int y, int x, char* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wgetstr(win, arg1);
}

fn int mvwgetscrreg(Window* win, int y, int x, int* arg1, int* arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wgetscrreg(win, arg1, arg2);
}

fn int mvwscrl(Window* win, int y, int x, int arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wscrl(win, arg1);
}

fn int mvscrl(int y, int x, int arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return scrl(arg1);
}

fn int mvwclrtobot(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wclrtobot(win);
}

fn int mvclrtobot(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return clrtobot();
}

fn int mvwaddchstr(Window* win, int y, int x, Chtype* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return waddchstr(win, arg1);
}

fn int mvwaddnstr(Window* win, int y, int x, char* arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return waddnstr(win, arg1, arg2);
}

fn int mvwaddchnstr(Window* win, int y, int x, Chtype* arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return waddchnstr(win, arg1, arg2);
}

fn int mvwrefresh(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wrefresh(win);
}

fn int mvrefresh(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return refresh();
}

fn int mvwcolor_set(Window* win, int y, int x, short arg1, void* arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wcolor_set(win, arg1, arg2);
}

fn int mvcolor_set(int y, int x, short arg1, void* arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return color_set(arg1, arg2);
}

fn int mvwmove(Window* win, int y, int x, int arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wmove(win, arg1, arg2);
}

fn int mvmove(int y, int x, int arg1, int arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return move(arg1, arg2);
}

fn int mvwdeleteln(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wdeleteln(win);
}

fn int mvdeleteln(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return deleteln();
}

fn Chtype mvwinch(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return (Chtype)ERR;
    return winch(win);
}

fn int mvwattroff(Window* win, int y, int x, int arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattroff(win, arg1);
}

fn int mvattroff(int y, int x, int arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attroff(arg1);
}

fn int mvwgetch(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wgetch(win);
}

fn int mvwattr_get(Window* win, int y, int x, AttrT* arg1, short* arg2, void* arg3) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattr_get(win, arg1, arg2, arg3);
}

fn int mvattr_get(int y, int x, AttrT* arg1, short* arg2, void* arg3) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attr_get(arg1, arg2, arg3);
}

fn int mvwhline(Window* win, int y, int x, Chtype arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return whline(win, arg1, arg2);
}

fn int mvwinchnstr(Window* win, int y, int x, Chtype* arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winchnstr(win, arg1, arg2);
}

fn int mvwinnstr(Window* win, int y, int x, char* arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winnstr(win, arg1, arg2);
}

fn int mvwbkgrnd(Window* win, int y, int x, void* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wbkgrnd(win, arg1);
}

fn int mvbkgrnd(int y, int x, void* arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return bkgrnd(arg1);
}

fn int mvwgetbkgrnd(Window* win, int y, int x, void* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wgetbkgrnd(win, arg1);
}

fn int mvgetbkgrnd(int y, int x, void* arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return getbkgrnd(arg1);
}

fn int mvwinsdelln(Window* win, int y, int x, int arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winsdelln(win, arg1);
}

fn int mvinsdelln(int y, int x, int arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return insdelln(arg1);
}

fn int mvwattrset(Window* win, int y, int x, int arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattrset(win, arg1);
}

fn int mvattrset(int y, int x, int arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attrset(arg1);
}

fn int mvwstandout(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wstandout(win);
}

fn int mvstandout(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return standout();
}

fn int mvwattr_off(Window* win, int y, int x, AttrT arg1, void* arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattr_off(win, arg1, arg2);
}

fn int mvattr_off(int y, int x, AttrT arg1, void* arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attr_off(arg1, arg2);
}

fn int mvwvline(Window* win, int y, int x, Chtype arg1, int arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wvline(win, arg1, arg2);
}

fn int mvwborder(Window* win, int y, int x, Chtype arg1, Chtype arg2, Chtype arg3, Chtype arg4, Chtype arg5, Chtype arg6, Chtype arg7, Chtype arg8) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wborder(win, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
}

fn int mvborder(int y, int x, Chtype arg1, Chtype arg2, Chtype arg3, Chtype arg4, Chtype arg5, Chtype arg6, Chtype arg7, Chtype arg8) @inline
{
    if (move(y, x) == ERR) return ERR;
    return border(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
}

// 4. Box-drawing characters (ACS_*)
extern Chtype* acs_map;
fn Chtype acs_ulcorner() @inline { return acs_map['l']; }
fn Chtype acs_llcorner() @inline { return acs_map['m']; }
fn Chtype acs_urcorner() @inline { return acs_map['k']; }
fn Chtype acs_lrcorner() @inline { return acs_map['j']; }
fn Chtype acs_ltee() @inline { return acs_map['t']; }
fn Chtype acs_rtee() @inline { return acs_map['u']; }
fn Chtype acs_btee() @inline { return acs_map['v']; }
fn Chtype acs_ttee() @inline { return acs_map['w']; }
fn Chtype acs_hline() @inline { return acs_map['q']; }
fn Chtype acs_vline() @inline { return acs_map['x']; }
fn Chtype acs_plus() @inline { return acs_map['n']; }
fn Chtype acs_s1() @inline { return acs_map['o']; }
fn Chtype acs_s9() @inline { return acs_map['s']; }
fn Chtype acs_diamond() @inline { return acs_map['`']; }
fn Chtype acs_ckboard() @inline { return acs_map['a']; }
fn Chtype acs_degree() @inline { return acs_map['f']; }
fn Chtype acs_plminus() @inline { return acs_map['g']; }
fn Chtype acs_bullet() @inline { return acs_map['~']; }
fn Chtype acs_larrow() @inline { return acs_map[',']; }
fn Chtype acs_rarrow() @inline { return acs_map['+']; }
fn Chtype acs_darrow() @inline { return acs_map['.']; }
fn Chtype acs_uarrow() @inline { return acs_map['-']; }
fn Chtype acs_board() @inline { return acs_map['h']; }
fn Chtype acs_lantern() @inline { return acs_map['i']; }
fn Chtype acs_block() @inline { return acs_map['0']; }

// 5. Idiomatic C3 methods on Window*
extern fn int Window.printw(Window* self, char* fmt, ...) @cname("wprintw");
extern fn int Window.mvprintw(Window* self, int y, int x, char* fmt, ...) @cname("mvwprintw");
extern fn int Window.scanw(Window* self, char* fmt, ...) @cname("wscanw");
extern fn int Window.mvscanw(Window* self, int y, int x, char* fmt, ...) @cname("mvwscanw");

fn int Window.pecho_wchar(Window* self, void* arg1) @inline => pecho_wchar(self, arg1);
fn int Window.addstr(Window* self, char* arg1) @inline => waddstr(self, arg1);
fn int Window.mvaddstr(Window* self, int y, int x, char* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddstr(self, arg1); }
fn int Window.instr(Window* self, char* arg1) @inline => winstr(self, arg1);
fn int Window.mvinstr(Window* self, int y, int x, char* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winstr(self, arg1); }
fn int Window.leaveok(Window* self, bool arg1) @inline => leaveok(self, arg1);
fn int Window.pnoutrefresh(Window* self, int arg1, int arg2, int arg3, int arg4, int arg5, int arg6) @inline => pnoutrefresh(self, arg1, arg2, arg3, arg4, arg5, arg6);
fn int Window.setscrreg(Window* self, int arg1, int arg2) @inline => wsetscrreg(self, arg1, arg2);
fn int Window.mvsetscrreg(Window* self, int y, int x, int arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wsetscrreg(self, arg1, arg2); }
fn int Window.getn_wstr(Window* self, uint* arg1, int arg2) @inline => wgetn_wstr(self, arg1, arg2);
fn int Window.mvgetn_wstr(Window* self, int y, int x, uint* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetn_wstr(self, arg1, arg2); }
fn int Window.scrollok(Window* self, bool arg1) @inline => scrollok(self, arg1);
fn bool Window.mouse_trafo(Window* self, int* arg1, int* arg2, bool arg3) @inline => wmouse_trafo(self, arg1, arg2, arg3);
fn bool Window.is_pad(Window* self) @inline => is_pad(self);
fn int Window.mvwgetn_wstr(Window* self, int arg1, int arg2, uint* arg3, int arg4) @inline => mvwgetn_wstr(self, arg1, arg2, arg3, arg4);
fn Chtype Window.getbkgd(Window* self) @inline => getbkgd(self);
fn int Window.insstr(Window* self, char* arg1) @inline => winsstr(self, arg1);
fn int Window.mvinsstr(Window* self, int y, int x, char* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsstr(self, arg1); }
fn int Window.insnstr(Window* self, char* arg1, int arg2) @inline => winsnstr(self, arg1, arg2);
fn int Window.mvinsnstr(Window* self, int y, int x, char* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsnstr(self, arg1, arg2); }
fn int Window.attron(Window* self, int arg1) @inline => wattron(self, arg1);
fn int Window.mvattron(Window* self, int y, int x, int arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattron(self, arg1); }
fn int Window.wresize(Window* self, int arg1, int arg2) @inline => wresize(self, arg1, arg2);
fn int Window.mvwresize(Window* self, int y, int x, int arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wresize(self, arg1, arg2); }
fn int Window.echochar(Window* self, Chtype arg1) @inline => wechochar(self, arg1);
fn int Window.mvechochar(Window* self, int y, int x, Chtype arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wechochar(self, arg1); }
fn int Window.wtouchln(Window* self, int arg1, int arg2, int arg3) @inline => wtouchln(self, arg1, arg2, arg3);
fn int Window.mvwtouchln(Window* self, int y, int x, int arg1, int arg2, int arg3) @inline { if (wmove(self, y, x) == ERR) return ERR; return wtouchln(self, arg1, arg2, arg3); }
fn int Window.use_window(Window* self, NcursesWindowCb arg1, void* arg2) @inline => use_window(self, arg1, arg2);
fn int Window.inwstr(Window* self, int* arg1) @inline => winwstr(self, arg1);
fn int Window.mvinwstr(Window* self, int y, int x, int* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winwstr(self, arg1); }
fn int Window.inchstr(Window* self, Chtype* arg1) @inline => winchstr(self, arg1);
fn int Window.mvinchstr(Window* self, int y, int x, Chtype* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winchstr(self, arg1); }
fn int Window.echo_wchar(Window* self, void* arg1) @inline => wecho_wchar(self, arg1);
fn int Window.mvecho_wchar(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wecho_wchar(self, arg1); }
fn bool Window.is_subwin(Window* self) @inline => is_subwin(self);
fn Panel* Window.new_panel(Window* self) @inline => new_panel(self);
fn int Window.untouchwin(Window* self) @inline => untouchwin(self);
fn void Window.wsyncdown(Window* self) @inline => wsyncdown(self);
fn int Window.getnstr(Window* self, char* arg1, int arg2) @inline => wgetnstr(self, arg1, arg2);
fn int Window.mvgetnstr(Window* self, int y, int x, char* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetnstr(self, arg1, arg2); }
fn int Window.touchline(Window* self, int arg1, int arg2) @inline => touchline(self, arg1, arg2);
fn int Window.getattrs(Window* self) @inline => getattrs(self);
fn int Window.mvwchgat(Window* self, int arg1, int arg2, int arg3, AttrT arg4, short arg5, void* arg6) @inline => mvwchgat(self, arg1, arg2, arg3, arg4, arg5, arg6);
fn int Window.addch(Window* self, Chtype arg1) @inline => waddch(self, arg1);
fn int Window.mvaddch(Window* self, int y, int x, Chtype arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddch(self, arg1); }
fn int Window.mvwget_wstr(Window* self, int arg1, int arg2, uint* arg3) @inline => mvwget_wstr(self, arg1, arg2, arg3);
fn int Window.redrawwin(Window* self) @inline => redrawwin(self);
fn int Window.wredrawln(Window* self, int arg1, int arg2) @inline => wredrawln(self, arg1, arg2);
fn int Window.mvwredrawln(Window* self, int y, int x, int arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wredrawln(self, arg1, arg2); }
fn int Window.intrflush(Window* self, bool arg1) @inline => intrflush(self, arg1);
fn Window* Window.wgetparent(Window* self) @inline => wgetparent(self);
fn int Window.mvwin_wch(Window* self, int arg1, int arg2, void* arg3) @inline => mvwin_wch(self, arg1, arg2, arg3);
fn int Window.attr_on(Window* self, AttrT arg1, void* arg2) @inline => wattr_on(self, arg1, arg2);
fn int Window.mvattr_on(Window* self, int y, int x, AttrT arg1, void* arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattr_on(self, arg1, arg2); }
fn void Window.bkgdset(Window* self, Chtype arg1) @inline => wbkgdset(self, arg1);
fn int Window.standend(Window* self) @inline => wstandend(self);
fn int Window.mvstandend(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wstandend(self); }
fn int Window.syncok(Window* self, bool arg1) @inline => syncok(self, arg1);
fn int Window.mvwaddwstr(Window* self, int arg1, int arg2, int* arg3) @inline => mvwaddwstr(self, arg1, arg2, arg3);
fn int Window.hline_set(Window* self, void* arg1, int arg2) @inline => whline_set(self, arg1, arg2);
fn int Window.mvhline_set(Window* self, int y, int x, void* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return whline_set(self, arg1, arg2); }
fn bool Window.is_syncok(Window* self) @inline => is_syncok(self);
fn int Window.bkgd(Window* self, Chtype arg1) @inline => wbkgd(self, arg1);
fn int Window.mvbkgd(Window* self, int y, int x, Chtype arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wbkgd(self, arg1); }
fn int Window.prefresh(Window* self, int arg1, int arg2, int arg3, int arg4, int arg5, int arg6) @inline => prefresh(self, arg1, arg2, arg3, arg4, arg5, arg6);
fn int Window.overwrite(Window* self, Window* arg1) @inline => overwrite(self, arg1);
fn void Window.idcok(Window* self, bool arg1) @inline => idcok(self, arg1);
fn int Window.copywin(Window* self, Window* arg1, int arg2, int arg3, int arg4, int arg5, int arg6, int arg7, int arg8) @inline => copywin(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
fn int Window.attr_set(Window* self, AttrT arg1, short arg2, void* arg3) @inline => wattr_set(self, arg1, arg2, arg3);
fn int Window.mvattr_set(Window* self, int y, int x, AttrT arg1, short arg2, void* arg3) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattr_set(self, arg1, arg2, arg3); }
fn void Window.timeout(Window* self, int arg1) @inline => wtimeout(self, arg1);
fn Window* Window.subwin(Window* self, int arg1, int arg2, int arg3, int arg4) @inline => subwin(self, arg1, arg2, arg3, arg4);
fn bool Window.is_notimeout(Window* self) @inline => is_notimeout(self);
fn int Window.get_wch(Window* self, uint* arg1) @inline => wget_wch(self, arg1);
fn int Window.mvget_wch(Window* self, int y, int x, uint* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wget_wch(self, arg1); }
fn int Window.getbegx(Window* self) @inline => getbegx(self);
fn int Window.clrtoeol(Window* self) @inline => wclrtoeol(self);
fn int Window.mvclrtoeol(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wclrtoeol(self); }
fn bool Window.is_nodelay(Window* self) @inline => is_nodelay(self);
fn int Window.mvderwin(Window* self, int arg1, int arg2) @inline => mvderwin(self, arg1, arg2);
fn int Window.add_wchnstr(Window* self, void* arg1, int arg2) @inline => wadd_wchnstr(self, arg1, arg2);
fn int Window.mvadd_wchnstr(Window* self, int y, int x, void* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wadd_wchnstr(self, arg1, arg2); }
fn bool Window.is_linetouched(Window* self, int arg1) @inline => is_linetouched(self, arg1);
fn int Window.insertln(Window* self) @inline => winsertln(self);
fn int Window.mvinsertln(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsertln(self); }
fn bool Window.is_keypad(Window* self) @inline => is_keypad(self);
fn int Window.box_set(Window* self, void* arg1, void* arg2) @inline => box_set(self, arg1, arg2);
fn int Window.erase(Window* self) @inline => werase(self);
fn int Window.mverase(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return werase(self); }
fn Window* Window.subpad(Window* self, int arg1, int arg2, int arg3, int arg4) @inline => subpad(self, arg1, arg2, arg3, arg4);
fn int Window.getbegy(Window* self) @inline => getbegy(self);
fn int Window.vline_set(Window* self, void* arg1, int arg2) @inline => wvline_set(self, arg1, arg2);
fn int Window.mvvline_set(Window* self, int y, int x, void* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wvline_set(self, arg1, arg2); }
fn int Window.clear(Window* self) @inline => wclear(self);
fn int Window.mvclear(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wclear(self); }
fn void Window.immedok(Window* self, bool arg1) @inline => immedok(self, arg1);
fn int Window.add_wch(Window* self, void* arg1) @inline => wadd_wch(self, arg1);
fn int Window.mvadd_wch(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wadd_wch(self, arg1); }
fn bool Window.wenclose(Window* self, int arg1, int arg2) @inline => wenclose(self, arg1, arg2);
fn Window* Window.dupwin(Window* self) @inline => dupwin(self);
fn int Window.scroll(Window* self) @inline => scroll(self);
fn int Window.delwin(Window* self) @inline => delwin(self);
fn int Window.getparx(Window* self) @inline => getparx(self);
fn Window* Window.derwin(Window* self, int arg1, int arg2, int arg3, int arg4) @inline => derwin(self, arg1, arg2, arg3, arg4);
fn int Window.wnoutrefresh(Window* self) @inline => wnoutrefresh(self);
fn int Window.mvwnoutrefresh(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wnoutrefresh(self); }
fn int Window.delch(Window* self) @inline => wdelch(self);
fn int Window.mvdelch(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wdelch(self); }
fn int Window.ins_nwstr(Window* self, int* arg1, int arg2) @inline => wins_nwstr(self, arg1, arg2);
fn int Window.mvins_nwstr(Window* self, int y, int x, int* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wins_nwstr(self, arg1, arg2); }
fn int Window.getpary(Window* self) @inline => getpary(self);
fn bool Window.is_leaveok(Window* self) @inline => is_leaveok(self);
fn int Window.insch(Window* self, Chtype arg1) @inline => winsch(self, arg1);
fn int Window.mvinsch(Window* self, int y, int x, Chtype arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsch(self, arg1); }
fn int Window.notimeout(Window* self, bool arg1) @inline => notimeout(self, arg1);
fn int Window.in_wchstr(Window* self, void* arg1) @inline => win_wchstr(self, arg1);
fn int Window.mvin_wchstr(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return win_wchstr(self, arg1); }
fn void Window.wcursyncup(Window* self) @inline => wcursyncup(self);
fn int Window.wgetdelay(Window* self) @inline => wgetdelay(self);
fn int Window.mvwgetdelay(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetdelay(self); }
fn int Window.border_set(Window* self, void* arg1, void* arg2, void* arg3, void* arg4, void* arg5, void* arg6, void* arg7, void* arg8) @inline => wborder_set(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
fn int Window.mvborder_set(Window* self, int y, int x, void* arg1, void* arg2, void* arg3, void* arg4, void* arg5, void* arg6, void* arg7, void* arg8) @inline { if (wmove(self, y, x) == ERR) return ERR; return wborder_set(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8); }
fn int Window.getstr(Window* self, char* arg1) @inline => wgetstr(self, arg1);
fn int Window.mvgetstr(Window* self, int y, int x, char* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetstr(self, arg1); }
fn int Window.ins_wstr(Window* self, int* arg1) @inline => wins_wstr(self, arg1);
fn int Window.mvins_wstr(Window* self, int y, int x, int* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wins_wstr(self, arg1); }
fn int Window.wgetscrreg(Window* self, int* arg1, int* arg2) @inline => wgetscrreg(self, arg1, arg2);
fn int Window.mvwgetscrreg(Window* self, int y, int x, int* arg1, int* arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetscrreg(self, arg1, arg2); }
fn int Window.addnwstr(Window* self, int* arg1, int arg2) @inline => waddnwstr(self, arg1, arg2);
fn int Window.mvaddnwstr(Window* self, int y, int x, int* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddnwstr(self, arg1, arg2); }
fn int Window.scrl(Window* self, int arg1) @inline => wscrl(self, arg1);
fn int Window.mvscrl(Window* self, int y, int x, int arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wscrl(self, arg1); }
fn int Window.touchwin(Window* self) @inline => touchwin(self);
fn int Window.clrtobot(Window* self) @inline => wclrtobot(self);
fn int Window.mvclrtobot(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wclrtobot(self); }
fn int Window.addchstr(Window* self, Chtype* arg1) @inline => waddchstr(self, arg1);
fn int Window.mvaddchstr(Window* self, int y, int x, Chtype* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddchstr(self, arg1); }
fn int Window.addnstr(Window* self, char* arg1, int arg2) @inline => waddnstr(self, arg1, arg2);
fn int Window.mvaddnstr(Window* self, int y, int x, char* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddnstr(self, arg1, arg2); }
fn int Window.mvwinnwstr(Window* self, int arg1, int arg2, int* arg3, int arg4) @inline => mvwinnwstr(self, arg1, arg2, arg3, arg4);
fn int Window.getcurx(Window* self) @inline => getcurx(self);
fn int Window.addchnstr(Window* self, Chtype* arg1, int arg2) @inline => waddchnstr(self, arg1, arg2);
fn int Window.mvaddchnstr(Window* self, int y, int x, Chtype* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddchnstr(self, arg1, arg2); }
fn int Window.mvwadd_wch(Window* self, int arg1, int arg2, void* arg3) @inline => mvwadd_wch(self, arg1, arg2, arg3);
fn int Window.box(Window* self, Chtype arg1, Chtype arg2) @inline => box(self, arg1, arg2);
fn int Window.ins_wch(Window* self, void* arg1) @inline => wins_wch(self, arg1);
fn int Window.mvins_wch(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wins_wch(self, arg1); }
fn int Window.in_wch(Window* self, void* arg1) @inline => win_wch(self, arg1);
fn int Window.mvin_wch(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return win_wch(self, arg1); }
fn int Window.refresh(Window* self) @inline => wrefresh(self);
fn int Window.mvrefresh(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wrefresh(self); }
fn int Window.overlay(Window* self, Window* arg1) @inline => overlay(self, arg1);
fn bool Window.is_wintouched(Window* self) @inline => is_wintouched(self);
fn int Window.color_set(Window* self, short arg1, void* arg2) @inline => wcolor_set(self, arg1, arg2);
fn int Window.mvcolor_set(Window* self, int y, int x, short arg1, void* arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wcolor_set(self, arg1, arg2); }
fn int Window.move(Window* self, int arg1, int arg2) @inline => wmove(self, arg1, arg2);
fn int Window.mvmove(Window* self, int y, int x, int arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wmove(self, arg1, arg2); }
fn int Window.mvwinwstr(Window* self, int arg1, int arg2, int* arg3) @inline => mvwinwstr(self, arg1, arg2, arg3);
fn int Window.mvwadd_wchstr(Window* self, int arg1, int arg2, void* arg3) @inline => mvwadd_wchstr(self, arg1, arg2, arg3);
fn int Window.pechochar(Window* self, Chtype arg1) @inline => pechochar(self, arg1);
fn int Window.deleteln(Window* self) @inline => wdeleteln(self);
fn int Window.mvdeleteln(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wdeleteln(self); }
fn int Window.meta(Window* self, bool arg1) @inline => meta(self, arg1);
fn int Window.in_wchnstr(Window* self, void* arg1, int arg2) @inline => win_wchnstr(self, arg1, arg2);
fn int Window.mvin_wchnstr(Window* self, int y, int x, void* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return win_wchnstr(self, arg1, arg2); }
fn int Window.nodelay(Window* self, bool arg1) @inline => nodelay(self, arg1);
fn Chtype Window.inch(Window* self) @inline => winch(self);
fn Chtype Window.mvinch(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return (Chtype)ERR; return winch(self); }
fn bool Window.is_idcok(Window* self) @inline => is_idcok(self);
fn bool Window.is_idlok(Window* self) @inline => is_idlok(self);
fn int Window.innwstr(Window* self, int* arg1, int arg2) @inline => winnwstr(self, arg1, arg2);
fn int Window.mvinnwstr(Window* self, int y, int x, int* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return winnwstr(self, arg1, arg2); }
fn int Window.attroff(Window* self, int arg1) @inline => wattroff(self, arg1);
fn int Window.mvattroff(Window* self, int y, int x, int arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattroff(self, arg1); }
fn int Window.getmaxy(Window* self) @inline => getmaxy(self);
fn int Window.getch(Window* self) @inline => wgetch(self);
fn int Window.mvgetch(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetch(self); }
fn int Window.attr_get(Window* self, AttrT* arg1, short* arg2, void* arg3) @inline => wattr_get(self, arg1, arg2, arg3);
fn int Window.mvattr_get(Window* self, int y, int x, AttrT* arg1, short* arg2, void* arg3) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattr_get(self, arg1, arg2, arg3); }
fn void Window.wsyncup(Window* self) @inline => wsyncup(self);
fn int Window.add_wchstr(Window* self, void* arg1) @inline => wadd_wchstr(self, arg1);
fn int Window.mvadd_wchstr(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wadd_wchstr(self, arg1); }
fn int Window.mvwins_nwstr(Window* self, int arg1, int arg2, int* arg3, int arg4) @inline => mvwins_nwstr(self, arg1, arg2, arg3, arg4);
fn int Window.addwstr(Window* self, int* arg1) @inline => waddwstr(self, arg1);
fn int Window.mvaddwstr(Window* self, int y, int x, int* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddwstr(self, arg1); }
fn int Window.hline(Window* self, Chtype arg1, int arg2) @inline => whline(self, arg1, arg2);
fn int Window.mvhline(Window* self, int y, int x, Chtype arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return whline(self, arg1, arg2); }
fn bool Window.is_cleared(Window* self) @inline => is_cleared(self);
fn int Window.inchnstr(Window* self, Chtype* arg1, int arg2) @inline => winchnstr(self, arg1, arg2);
fn int Window.mvinchnstr(Window* self, int y, int x, Chtype* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return winchnstr(self, arg1, arg2); }
fn int Window.innstr(Window* self, char* arg1, int arg2) @inline => winnstr(self, arg1, arg2);
fn int Window.mvinnstr(Window* self, int y, int x, char* arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return winnstr(self, arg1, arg2); }
fn int Window.mvwins_wch(Window* self, int arg1, int arg2, void* arg3) @inline => mvwins_wch(self, arg1, arg2, arg3);
fn int Window.mvwins_wstr(Window* self, int arg1, int arg2, int* arg3) @inline => mvwins_wstr(self, arg1, arg2, arg3);
fn int Window.bkgrnd(Window* self, void* arg1) @inline => wbkgrnd(self, arg1);
fn int Window.mvbkgrnd(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wbkgrnd(self, arg1); }
fn bool Window.is_scrollok(Window* self) @inline => is_scrollok(self);
fn int Window.getmaxx(Window* self) @inline => getmaxx(self);
fn bool Window.is_immedok(Window* self) @inline => is_immedok(self);
fn int Window.getbkgrnd(Window* self, void* arg1) @inline => wgetbkgrnd(self, arg1);
fn int Window.mvgetbkgrnd(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetbkgrnd(self, arg1); }
fn int Window.putwin(Window* self, void* arg1) @inline => putwin(self, arg1);
fn int Window.mvwin_wchstr(Window* self, int arg1, int arg2, void* arg3) @inline => mvwin_wchstr(self, arg1, arg2, arg3);
fn int Window.chgat(Window* self, int arg1, AttrT arg2, short arg3, void* arg4) @inline => wchgat(self, arg1, arg2, arg3, arg4);
fn int Window.mvchgat(Window* self, int y, int x, int arg1, AttrT arg2, short arg3, void* arg4) @inline { if (wmove(self, y, x) == ERR) return ERR; return wchgat(self, arg1, arg2, arg3, arg4); }
fn int Window.getcury(Window* self) @inline => getcury(self);
fn int Window.insdelln(Window* self, int arg1) @inline => winsdelln(self, arg1);
fn int Window.mvinsdelln(Window* self, int y, int x, int arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsdelln(self, arg1); }
fn int Window.mvwadd_wchnstr(Window* self, int arg1, int arg2, void* arg3, int arg4) @inline => mvwadd_wchnstr(self, arg1, arg2, arg3, arg4);
fn int Window.attrset(Window* self, int arg1) @inline => wattrset(self, arg1);
fn int Window.mvattrset(Window* self, int y, int x, int arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattrset(self, arg1); }
fn int Window.standout(Window* self) @inline => wstandout(self);
fn int Window.mvstandout(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wstandout(self); }
fn int Window.keypad(Window* self, bool arg1) @inline => keypad(self, arg1);
fn int Window.attr_off(Window* self, AttrT arg1, void* arg2) @inline => wattr_off(self, arg1, arg2);
fn int Window.mvattr_off(Window* self, int y, int x, AttrT arg1, void* arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattr_off(self, arg1, arg2); }
fn void Window.bkgrndset(Window* self, void* arg1) @inline => wbkgrndset(self, arg1);
fn int Window.vline(Window* self, Chtype arg1, int arg2) @inline => wvline(self, arg1, arg2);
fn int Window.mvvline(Window* self, int y, int x, Chtype arg1, int arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wvline(self, arg1, arg2); }
fn int Window.mvwaddnwstr(Window* self, int arg1, int arg2, int* arg3, int arg4) @inline => mvwaddnwstr(self, arg1, arg2, arg3, arg4);
fn int Window.clearok(Window* self, bool arg1) @inline => clearok(self, arg1);
fn int Window.get_wstr(Window* self, uint* arg1) @inline => wget_wstr(self, arg1);
fn int Window.mvget_wstr(Window* self, int y, int x, uint* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wget_wstr(self, arg1); }
fn int Window.mvwin_wchnstr(Window* self, int arg1, int arg2, void* arg3, int arg4) @inline => mvwin_wchnstr(self, arg1, arg2, arg3, arg4);
fn int Window.mvwget_wch(Window* self, int arg1, int arg2, uint* arg3) @inline => mvwget_wch(self, arg1, arg2, arg3);
fn int Window.idlok(Window* self, bool arg1) @inline => idlok(self, arg1);
fn int Window.border(Window* self, Chtype arg1, Chtype arg2, Chtype arg3, Chtype arg4, Chtype arg5, Chtype arg6, Chtype arg7, Chtype arg8) @inline => wborder(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
fn int Window.mvborder(Window* self, int y, int x, Chtype arg1, Chtype arg2, Chtype arg3, Chtype arg4, Chtype arg5, Chtype arg6, Chtype arg7, Chtype arg8) @inline { if (wmove(self, y, x) == ERR) return ERR; return wborder(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8); }

// 6. Idiomatic C3 methods on Screen*
fn int Screen.slk_attroff(Screen* self, Chtype arg1) @inline => slk_attroff_sp(self, arg1);
fn bool Screen.can_change_color(Screen* self) @inline => can_change_color_sp(self);
fn Window* Screen.getwin(Screen* self, void* arg1) @inline => getwin_sp(self, arg1);
fn int Screen.use_screen(Screen* self, NcursesScreenCb arg1, void* arg2) @inline => use_screen(self, arg1, arg2);
fn AttrT Screen.term_attrs(Screen* self) @inline => term_attrs_sp(self);
fn int Screen.echo(Screen* self) @inline => echo_sp(self);
fn int Screen.assume_default_colors(Screen* self, int arg1, int arg2) @inline => assume_default_colors_sp(self, arg1, arg2);
fn bool Screen.isendwin(Screen* self) @inline => isendwin_sp(self);
fn void Screen.filter(Screen* self) @inline => filter_sp(self);
fn int Screen.slk_color(Screen* self, short arg1) @inline => slk_color_sp(self, arg1);
fn void Screen.update_panels(Screen* self) @inline => update_panels_sp(self);
fn int Screen.mvcur(Screen* self, int arg1, int arg2, int arg3, int arg4) @inline => mvcur_sp(self, arg1, arg2, arg3, arg4);
fn int Screen.killwchar(Screen* self, int* arg1) @inline => killwchar_sp(self, arg1);
fn int Screen.noecho(Screen* self) @inline => noecho_sp(self);
fn int Screen.pair_content(Screen* self, short arg1, short* arg2, short* arg3) @inline => pair_content_sp(self, arg1, arg2, arg3);
fn int Screen.keyok(Screen* self, int arg1, bool arg2) @inline => keyok_sp(self, arg1, arg2);
fn char* Screen.keyname(Screen* self, int arg1) @inline => keyname_sp(self, arg1);
fn int Screen.unget_wch(Screen* self, int arg1) @inline => unget_wch_sp(self, arg1);
fn int Screen.nocbreak(Screen* self) @inline => nocbreak_sp(self);
fn int Screen.use_default_colors(Screen* self) @inline => use_default_colors_sp(self);
fn int Screen.curs_set(Screen* self, int arg1) @inline => curs_set_sp(self, arg1);
fn int Screen.ungetch(Screen* self, int arg1) @inline => ungetch_sp(self, arg1);
fn int Screen.erasewchar(Screen* self, int* arg1) @inline => erasewchar_sp(self, arg1);
fn int Screen.slk_attrset(Screen* self, Chtype arg1) @inline => slk_attrset_sp(self, arg1);
fn int Screen.raw(Screen* self) @inline => raw_sp(self);
fn int Screen.baudrate(Screen* self) @inline => baudrate_sp(self);
fn int Screen.doupdate(Screen* self) @inline => doupdate_sp(self);
fn int Screen.delay_output(Screen* self, int arg1) @inline => delay_output_sp(self, arg1);
fn int Screen.beep(Screen* self) @inline => beep_sp(self);
fn Chtype Screen.termattrs(Screen* self) @inline => termattrs_sp(self);
fn int Screen.free_pair(Screen* self, int arg1) @inline => free_pair_sp(self, arg1);
fn int Screen.vid_puts(Screen* self, AttrT arg1, short arg2, void* arg3, void* arg4) @inline => vid_puts_sp(self, arg1, arg2, arg3, arg4);
fn void Screen.qiflush(Screen* self) @inline => qiflush_sp(self);
fn int Screen.slk_set(Screen* self, int arg1, char* arg2, int arg3) @inline => slk_set_sp(self, arg1, arg2, arg3);
fn int Screen.ungetmouse(Screen* self, Mevent* arg1) @inline => ungetmouse_sp(self, arg1);
fn bool Screen.is_term_resized(Screen* self, int arg1, int arg2) @inline => is_term_resized_sp(self, arg1, arg2);
fn void Screen.use_tioctl(Screen* self, bool arg1) @inline => use_tioctl_sp(self, arg1);
fn int Screen.define_key(Screen* self, char* arg1, int arg2) @inline => define_key_sp(self, arg1, arg2);
fn int Screen.resetty(Screen* self) @inline => resetty_sp(self);
fn int Screen.start_color(Screen* self) @inline => start_color_sp(self);
fn Screen* Screen.set_term(Screen* self) @inline => set_term(self);
fn int Screen.endwin(Screen* self) @inline => endwin_sp(self);
fn int Screen.slk_attr_set(Screen* self, AttrT arg1, short arg2, void* arg3) @inline => slk_attr_set_sp(self, arg1, arg2, arg3);
fn int Screen.reset_shell_mode(Screen* self) @inline => reset_shell_mode_sp(self);
fn int Screen.extended_color_content(Screen* self, int arg1, int* arg2, int* arg3, int* arg4) @inline => extended_color_content_sp(self, arg1, arg2, arg3, arg4);
fn char* Screen.keybound(Screen* self, int arg1, int arg2) @inline => keybound_sp(self, arg1, arg2);
fn int Screen.nonl(Screen* self) @inline => nonl_sp(self);
fn bool Screen.has_mouse(Screen* self) @inline => has_mouse_sp(self);
fn int Screen.cbreak(Screen* self) @inline => cbreak_sp(self);
fn int Screen.slk_attron(Screen* self, Chtype arg1) @inline => slk_attron_sp(self, arg1);
fn int Screen.slk_clear(Screen* self) @inline => slk_clear_sp(self);
fn int Screen.typeahead(Screen* self, int arg1) @inline => typeahead_sp(self, arg1);
fn int Screen.set_tabsize(Screen* self, int arg1) @inline => set_tabsize_sp(self, arg1);
fn int* Screen.wunctrl(Screen* self, void* arg1) @inline => wunctrl_sp(self, arg1);
fn Screen* Screen.newterm(Screen* self, char* arg1, void* arg2, void* arg3) @inline => newterm_sp(self, arg1, arg2, arg3);
fn int Screen.flushinp(Screen* self) @inline => flushinp_sp(self);
fn int Screen.getmouse(Screen* self, Mevent* arg1) @inline => getmouse_sp(self, arg1);
fn void Screen.delscreen(Screen* self) @inline => delscreen(self);
fn int Screen.resizeterm(Screen* self, int arg1, int arg2) @inline => resizeterm_sp(self, arg1, arg2);
fn int Screen.set_escdelay(Screen* self, int arg1) @inline => set_escdelay_sp(self, arg1);
fn int Screen.slk_restore(Screen* self) @inline => slk_restore_sp(self);
fn char* Screen.termname(Screen* self) @inline => termname_sp(self);
fn int Screen.savetty(Screen* self) @inline => savetty_sp(self);
fn int Screen.flash(Screen* self) @inline => flash_sp(self);
fn int Screen.slk_touch(Screen* self) @inline => slk_touch_sp(self);
fn void Screen.reset_color_pairs(Screen* self) @inline => reset_color_pairs_sp(self);
fn void Screen.use_env(Screen* self, bool arg1) @inline => use_env_sp(self, arg1);
fn void Screen.noqiflush(Screen* self) @inline => noqiflush_sp(self);
fn int Screen.color_content(Screen* self, short arg1, short* arg2, short* arg3, short* arg4) @inline => color_content_sp(self, arg1, arg2, arg3, arg4);
fn bool Screen.has_il(Screen* self) @inline => has_il_sp(self);
fn int Screen.scr_init(Screen* self, char* arg1) @inline => scr_init_sp(self, arg1);
fn int Screen.vid_attr(Screen* self, AttrT arg1, short arg2, void* arg3) @inline => vid_attr_sp(self, arg1, arg2, arg3);
fn int Screen.slk_refresh(Screen* self) @inline => slk_refresh_sp(self);
fn char Screen.erasechar(Screen* self) @inline => erasechar_sp(self);
fn bool Screen.has_colors(Screen* self) @inline => has_colors_sp(self);
fn int Screen.init_extended_pair(Screen* self, int arg1, int arg2, int arg3) @inline => init_extended_pair_sp(self, arg1, arg2, arg3);
fn bool Screen.has_ic(Screen* self) @inline => has_ic_sp(self);
fn Window* Screen.newwin(Screen* self, int arg1, int arg2, int arg3, int arg4) @inline => newwin_sp(self, arg1, arg2, arg3, arg4);
fn int Screen.scr_set(Screen* self, char* arg1) @inline => scr_set_sp(self, arg1);
fn int Screen.mcprint(Screen* self, char* arg1, int arg2) @inline => mcprint_sp(self, arg1, arg2);
fn int Screen.alloc_pair(Screen* self, int arg1, int arg2) @inline => alloc_pair_sp(self, arg1, arg2);
fn int Screen.scr_restore(Screen* self, char* arg1) @inline => scr_restore_sp(self, arg1);
fn int Screen.has_key(Screen* self, int arg1) @inline => has_key_sp(self, arg1);
fn int Screen.key_defined(Screen* self, char* arg1) @inline => key_defined_sp(self, arg1);
fn Panel* Screen.ceiling_panel(Screen* self) @inline => ceiling_panel(self);
fn int Screen.def_shell_mode(Screen* self) @inline => def_shell_mode_sp(self);
fn int Screen.slk_init(Screen* self, int arg1) @inline => slk_init_sp(self, arg1);
fn int Screen.noraw(Screen* self) @inline => noraw_sp(self);
fn void Screen.nofilter(Screen* self) @inline => nofilter_sp(self);
fn Window* Screen.newpad(Screen* self, int arg1, int arg2) @inline => newpad_sp(self, arg1, arg2);
fn Form* Screen.new_form(Screen* self, Field** arg1) @inline => new_form_sp(self, arg1);
fn char* Screen.longname(Screen* self) @inline => longname_sp(self);
fn int Screen.extended_slk_color(Screen* self, int arg1) @inline => extended_slk_color_sp(self, arg1);
fn int Screen.use_legacy_coding(Screen* self, int arg1) @inline => use_legacy_coding_sp(self, arg1);
fn int Screen.init_color(Screen* self, short arg1, short arg2, short arg3, short arg4) @inline => init_color_sp(self, arg1, arg2, arg3, arg4);
fn int Screen.vidattr(Screen* self, Chtype arg1) @inline => vidattr_sp(self, arg1);
fn int Screen.napms(Screen* self, int arg1) @inline => napms_sp(self, arg1);
fn MmaskT Screen.mousemask(Screen* self, MmaskT arg1, MmaskT* arg2) @inline => mousemask_sp(self, arg1, arg2);
fn Menu* Screen.new_menu(Screen* self, Item** arg1) @inline => new_menu_sp(self, arg1);
fn char Screen.killchar(Screen* self) @inline => killchar_sp(self);
fn AttrT Screen.slk_attr(Screen* self) @inline => slk_attr_sp(self);
fn int Screen.init_pair(Screen* self, short arg1, short arg2, short arg3) @inline => init_pair_sp(self, arg1, arg2, arg3);
fn int Screen.mouseinterval(Screen* self, int arg1) @inline => mouseinterval_sp(self, arg1);
fn int Screen.slk_noutrefresh(Screen* self) @inline => slk_noutrefresh_sp(self);
fn int Screen.vidputs(Screen* self, Chtype arg1, void* arg2) @inline => vidputs_sp(self, arg1, arg2);
fn int Screen.extended_pair_content(Screen* self, int arg1, int* arg2, int* arg3) @inline => extended_pair_content_sp(self, arg1, arg2, arg3);
fn int Screen.def_prog_mode(Screen* self) @inline => def_prog_mode_sp(self);
fn int Screen.halfdelay(Screen* self, int arg1) @inline => halfdelay_sp(self, arg1);
fn int Screen.nl(Screen* self) @inline => nl_sp(self);
fn Panel* Screen.ground_panel(Screen* self) @inline => ground_panel(self);
fn int Screen.resize_term(Screen* self, int arg1, int arg2) @inline => resize_term_sp(self, arg1, arg2);
fn int Screen.ripoffline(Screen* self, int arg1, void** arg2, void* arg3) @inline => ripoffline_sp(self, arg1, arg2, arg3);
fn int Screen.intrflush(Screen* self, Window* arg1, bool arg2) @inline => intrflush_sp(self, arg1, arg2);
fn int Screen.get_escdelay(Screen* self) @inline => get_escdelay_sp(self);
fn int Screen.find_pair(Screen* self, int arg1, int arg2) @inline => find_pair_sp(self, arg1, arg2);
fn int Screen.reset_prog_mode(Screen* self) @inline => reset_prog_mode_sp(self);
fn int Screen.init_extended_color(Screen* self, int arg1, int arg2, int arg3, int arg4) @inline => init_extended_color_sp(self, arg1, arg2, arg3, arg4);
fn char* Screen.slk_label(Screen* self, int arg1) @inline => slk_label_sp(self, arg1);

// 7. Idiomatic methods on Panel*
fn int Panel.move_panel(Panel* self, int arg1, int arg2) @inline => move_panel(self, arg1, arg2);
fn int Panel.replace_panel(Panel* self, Window* arg1) @inline => replace_panel(self, arg1);
fn Window* Panel.panel_window(Panel* self) @inline => panel_window(self);
fn Panel* Panel.panel_above(Panel* self) @inline => panel_above(self);
fn int Panel.show_panel(Panel* self) @inline => show_panel(self);
fn Panel* Panel.panel_below(Panel* self) @inline => panel_below(self);
fn int Panel.del_panel(Panel* self) @inline => del_panel(self);
fn int Panel.hide_panel(Panel* self) @inline => hide_panel(self);
fn int Panel.bottom_panel(Panel* self) @inline => bottom_panel(self);
fn int Panel.panel_hidden(Panel* self) @inline => panel_hidden(self);
fn int Panel.set_panel_userptr(Panel* self, void* arg1) @inline => set_panel_userptr(self, arg1);
fn void* Panel.panel_userptr(Panel* self) @inline => panel_userptr(self);
fn int Panel.top_panel(Panel* self) @inline => top_panel(self);

// 8. Idiomatic methods on Menu*
fn int Menu.top_row(Menu* self) @inline => top_row(self);
fn int Menu.menu_opts_on(Menu* self, void* arg1) @inline => menu_opts_on(self, arg1);
fn int Menu.set_menu_grey(Menu* self, Chtype arg1) @inline => set_menu_grey(self, arg1);
fn int Menu.pos_menu_cursor(Menu* self) @inline => pos_menu_cursor(self);
fn int Menu.set_menu_init(Menu* self, void* arg1) @inline => set_menu_init(self, arg1);
fn int Menu.set_menu_win(Menu* self, Window* arg1) @inline => set_menu_win(self, arg1);
fn int Menu.set_menu_userptr(Menu* self, void* arg1) @inline => set_menu_userptr(self, arg1);
fn int Menu.set_item_term(Menu* self, void* arg1) @inline => set_item_term(self, arg1);
fn int Menu.menu_pad(Menu* self) @inline => menu_pad(self);
fn int Menu.menu_spacing(Menu* self, int* arg1, int* arg2, int* arg3) @inline => menu_spacing(self, arg1, arg2, arg3);
fn int Menu.set_menu_spacing(Menu* self, int arg1, int arg2, int arg3) @inline => set_menu_spacing(self, arg1, arg2, arg3);
fn void* Menu.menu_init(Menu* self) @inline => menu_init(self);
fn int Menu.set_menu_items(Menu* self, Item** arg1) @inline => set_menu_items(self, arg1);
fn int Menu.set_menu_back(Menu* self, Chtype arg1) @inline => set_menu_back(self, arg1);
fn void* Menu.menu_userptr(Menu* self) @inline => menu_userptr(self);
fn char* Menu.menu_pattern(Menu* self) @inline => menu_pattern(self);
fn Item** Menu.menu_items(Menu* self) @inline => menu_items(self);
fn void* Menu.menu_term(Menu* self) @inline => menu_term(self);
fn int Menu.set_menu_opts(Menu* self, void* arg1) @inline => set_menu_opts(self, arg1);
fn Chtype Menu.menu_grey(Menu* self) @inline => menu_grey(self);
fn Window* Menu.menu_sub(Menu* self) @inline => menu_sub(self);
fn int Menu.set_menu_sub(Menu* self, Window* arg1) @inline => set_menu_sub(self, arg1);
fn Chtype Menu.menu_back(Menu* self) @inline => menu_back(self);
fn int Menu.set_menu_format(Menu* self, int arg1, int arg2) @inline => set_menu_format(self, arg1, arg2);
fn void* Menu.menu_opts(Menu* self) @inline => menu_opts(self);
fn int Menu.unpost_menu(Menu* self) @inline => unpost_menu(self);
fn Window* Menu.menu_win(Menu* self) @inline => menu_win(self);
fn void Menu.menu_format(Menu* self, int* arg1, int* arg2) @inline => menu_format(self, arg1, arg2);
fn int Menu.set_menu_pad(Menu* self, int arg1) @inline => set_menu_pad(self, arg1);
fn int Menu.set_menu_pattern(Menu* self, char* arg1) @inline => set_menu_pattern(self, arg1);
fn Item* Menu.current_item(Menu* self) @inline => current_item(self);
fn int Menu.post_menu(Menu* self) @inline => post_menu(self);
fn int Menu.scale_menu(Menu* self, int* arg1, int* arg2) @inline => scale_menu(self, arg1, arg2);
fn int Menu.item_count(Menu* self) @inline => item_count(self);
fn int Menu.set_item_init(Menu* self, void* arg1) @inline => set_item_init(self, arg1);
fn int Menu.free_menu(Menu* self) @inline => free_menu(self);
fn int Menu.set_menu_mark(Menu* self, char* arg1) @inline => set_menu_mark(self, arg1);
fn int Menu.set_menu_term(Menu* self, void* arg1) @inline => set_menu_term(self, arg1);
fn int Menu.menu_driver(Menu* self, int arg1) @inline => menu_driver(self, arg1);
fn int Menu.set_menu_fore(Menu* self, Chtype arg1) @inline => set_menu_fore(self, arg1);
fn Chtype Menu.menu_fore(Menu* self) @inline => menu_fore(self);
fn int Menu.set_top_row(Menu* self, int arg1) @inline => set_top_row(self, arg1);
fn void* Menu.item_init(Menu* self) @inline => item_init(self);
fn int Menu.menu_opts_off(Menu* self, void* arg1) @inline => menu_opts_off(self, arg1);
fn char* Menu.menu_mark(Menu* self) @inline => menu_mark(self);
fn int Menu.set_current_item(Menu* self, Item* item) @inline => set_current_item(self, item);
fn void* Menu.item_term(Menu* self) @inline => item_term(self);

// 9. Idiomatic methods on Item*
fn int Item.item_opts_off(Item* self, void* arg1) @inline => item_opts_off(self, arg1);
fn int Item.set_item_userptr(Item* self, void* arg1) @inline => set_item_userptr(self, arg1);
fn int Item.item_opts_on(Item* self, void* arg1) @inline => item_opts_on(self, arg1);
fn int Item.item_index(Item* self) @inline => item_index(self);
fn char* Item.item_name(Item* self) @inline => item_name(self);
fn void* Item.item_userptr(Item* self) @inline => item_userptr(self);
fn int Item.set_item_opts(Item* self, void* arg1) @inline => set_item_opts(self, arg1);
fn bool Item.item_visible(Item* self) @inline => item_visible(self);
fn void* Item.item_opts(Item* self) @inline => item_opts(self);
fn bool Item.item_value(Item* self) @inline => item_value(self);
fn int Item.set_item_value(Item* self, bool arg1) @inline => set_item_value(self, arg1);
fn char* Item.item_description(Item* self) @inline => item_description(self);
fn int Item.free_item(Item* self) @inline => free_item(self);

// 10. Idiomatic methods on Form*
fn bool Form.data_behind(Form* self) @inline => data_behind(self);
fn int Form.set_form_term(Form* self, void* arg1) @inline => set_form_term(self, arg1);
fn int Form.form_driver_w(Form* self, int arg1, int arg2) @inline => form_driver_w(self, arg1, arg2);
fn void* Form.field_term(Form* self) @inline => field_term(self);
fn int Form.set_field_init(Form* self, void* arg1) @inline => set_field_init(self, arg1);
fn int Form.set_form_opts(Form* self, void* arg1) @inline => set_form_opts(self, arg1);
fn Window* Form.form_win(Form* self) @inline => form_win(self);
fn int Form.set_field_term(Form* self, void* arg1) @inline => set_field_term(self, arg1);
fn void* Form.form_opts(Form* self) @inline => form_opts(self);
fn int Form.set_current_field(Form* self, Field* arg1) @inline => set_current_field(self, arg1);
fn int Form.set_form_sub(Form* self, Window* arg1) @inline => set_form_sub(self, arg1);
fn int Form.set_form_fields(Form* self, Field** arg1) @inline => set_form_fields(self, arg1);
fn int Form.form_opts_off(Form* self, void* arg1) @inline => form_opts_off(self, arg1);
fn bool Form.data_ahead(Form* self) @inline => data_ahead(self);
fn int Form.set_form_userptr(Form* self, void* arg1) @inline => set_form_userptr(self, arg1);
fn int Form.free_form(Form* self) @inline => free_form(self);
fn Field* Form.current_field(Form* self) @inline => current_field(self);
fn Field** Form.form_fields(Form* self) @inline => form_fields(self);
fn void* Form.form_userptr(Form* self) @inline => form_userptr(self);
fn int Form.post_form(Form* self) @inline => post_form(self);
fn void* Form.form_init(Form* self) @inline => form_init(self);
fn void* Form.field_init(Form* self) @inline => field_init(self);
fn int Form.set_form_init(Form* self, void* arg1) @inline => set_form_init(self, arg1);
fn int Form.form_opts_on(Form* self, void* arg1) @inline => form_opts_on(self, arg1);
fn int Form.pos_form_cursor(Form* self) @inline => pos_form_cursor(self);
fn void* Form.form_term(Form* self) @inline => form_term(self);
fn int Form.unfocus_current_field(Form* self) @inline => unfocus_current_field(self);
fn int Form.unpost_form(Form* self) @inline => unpost_form(self);
fn int Form.form_driver(Form* self, int arg1) @inline => form_driver(self, arg1);
fn int Form.set_form_win(Form* self, Window* arg1) @inline => set_form_win(self, arg1);
fn int Form.set_form_page(Form* self, int arg1) @inline => set_form_page(self, arg1);
fn int Form.field_count(Form* self) @inline => field_count(self);
fn int Form.scale_form(Form* self, int* arg1, int* arg2) @inline => scale_form(self, arg1, arg2);
fn int Form.form_page(Form* self) @inline => form_page(self);
fn Window* Form.form_sub(Form* self) @inline => form_sub(self);

// 11. Idiomatic methods on Field*
fn void* Field.field_arg(Field* self) @inline => field_arg(self);
fn int Field.dynamic_field_info(Field* self, int* arg1, int* arg2, int* arg3) @inline => dynamic_field_info(self, arg1, arg2, arg3);
fn int Field.set_max_field(Field* self, int arg1) @inline => set_max_field(self, arg1);
fn void* Field.field_opts(Field* self) @inline => field_opts(self);
fn int Field.set_field_status(Field* self, bool arg1) @inline => set_field_status(self, arg1);
fn int Field.field_pad(Field* self) @inline => field_pad(self);
fn int Field.set_new_page(Field* self, bool arg1) @inline => set_new_page(self, arg1);
fn int Field.set_field_buffer(Field* self, int arg1, char* arg2) @inline => set_field_buffer(self, arg1, arg2);
fn char* Field.field_buffer(Field* self, int arg1) @inline => field_buffer(self, arg1);
fn Field* Field.dup_field(Field* self, int arg1, int arg2) @inline => dup_field(self, arg1, arg2);
fn int Field.field_info(Field* self, int* arg1, int* arg2, int* arg3, int* arg4, int* arg5, int* arg6) @inline => field_info(self, arg1, arg2, arg3, arg4, arg5, arg6);
fn bool Field.field_status(Field* self) @inline => field_status(self);
fn int Field.set_field_back(Field* self, Chtype arg1) @inline => set_field_back(self, arg1);
fn int Field.field_just(Field* self) @inline => field_just(self);
fn int Field.move_field(Field* self, int arg1, int arg2) @inline => move_field(self, arg1, arg2);
fn int Field.set_field_userptr(Field* self, void* arg1) @inline => set_field_userptr(self, arg1);
fn int Field.field_index(Field* self) @inline => field_index(self);
fn bool Field.new_page(Field* self) @inline => new_page(self);
fn int Field.set_field_opts(Field* self, void* arg1) @inline => set_field_opts(self, arg1);
fn void* Field.field_userptr(Field* self) @inline => field_userptr(self);
fn int Field.free_field(Field* self) @inline => free_field(self);
fn FieldType* Field.field_type(Field* self) @inline => field_type(self);
fn int Field.set_field_just(Field* self, int arg1) @inline => set_field_just(self, arg1);
fn Field* Field.link_field(Field* self, int arg1, int arg2) @inline => link_field(self, arg1, arg2);
fn int Field.field_opts_off(Field* self, void* arg1) @inline => field_opts_off(self, arg1);
fn int Field.set_field_pad(Field* self, int arg1) @inline => set_field_pad(self, arg1);
fn Chtype Field.field_fore(Field* self) @inline => field_fore(self);
fn Chtype Field.field_back(Field* self) @inline => field_back(self);
fn int Field.field_opts_on(Field* self, void* arg1) @inline => field_opts_on(self, arg1);
fn int Field.set_field_fore(Field* self, Chtype arg1) @inline => set_field_fore(self, arg1);
