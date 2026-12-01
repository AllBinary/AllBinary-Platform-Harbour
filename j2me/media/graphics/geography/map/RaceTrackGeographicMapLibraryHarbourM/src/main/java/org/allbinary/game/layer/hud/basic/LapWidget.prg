// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS LapWidget INHERIT BasicHud
   VAR f_LAP_STR
   VAR f_OF_STR
   VAR f_string
   METHOD initFields_LapWidget()
   METHOD jinit_LapWidget_3(l_location, l_direction, l_basicColor)
   METHOD update_1(l_lapInfo)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS LapWidget_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LapWidget_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LapWidget_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LapWidget_jstatics
   RETURN Self

METHOD initFields_LapWidget() CLASS LapWidget
   LapWidget_jcls()
    ::f_LAP_STR := e"Lap "
    ::f_OF_STR := e" of "
    ::f_string := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_LapWidget_3(l_location, l_direction, l_basicColor) CLASS LapWidget
        ::BasicHud:jinit_BasicHud_4( l_location, l_direction, 2, l_basicColor )
        ::initFields_LapWidget()
        Self:f_updateMaxHeight := 15
        Self:f_updateMaxWidth := 40
   RETURN Self

    
METHOD update_1(l_lapInfo) CLASS LapWidget
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( Self:f_LAP_STR )
        l_stringBuffer:appendint_1( l_lapInfo:getCurrentLap_0() )
        l_stringBuffer:append_1( Self:f_OF_STR )
        l_stringBuffer:appendint_1( l_lapInfo:getTotalLaps_0() )
        Self:f_string := l_stringBuffer:toString_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS LapWidget
        ::BasicHud:paintString_2( l_graphics, Self:f_string )
    RETURN NIL



