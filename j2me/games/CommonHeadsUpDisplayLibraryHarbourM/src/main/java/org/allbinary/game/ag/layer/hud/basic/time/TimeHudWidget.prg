// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.time
#include "hbclass.ch"

CREATE CLASS TimeHudWidget INHERIT BasicHud
   VAR f_TIME_STRING
   VAR f_TIME_CHAR_ARRAY
   VAR f_offset INIT 0
   VAR f_string
   VAR f_totalDigits INIT 0
   VAR f_timer
   METHOD initFields_TimeHudWidget()
   METHOD jinit_TimeHudWidget_5(l_location, l_direction, l_bufferZone, l_basicColor, l_timer)
   METHOD updateMeasurement_1(l_graphics)
   METHOD update_0()
   METHOD set_0()
   METHOD getTimer_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS TimeHudWidget_jstatics
   METHOD jclinit()
   METHOD getInstance_4(l_location, l_direction, l_basicColor, l_timer)
ENDCLASS

FUNCTION TimeHudWidget_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeHudWidget_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeHudWidget_jstatics
   RETURN Self

METHOD initFields_TimeHudWidget() CLASS TimeHudWidget
   TimeHudWidget_jcls()
    ::f_TIME_STRING := e"Time "
    ::f_TIME_CHAR_ARRAY := { 84, 105, 109, 101, 32 }
    ::f_string := PrimitiveLongSingleton_jcls():getInstance_0():f_ZERO
    ::f_totalDigits := 1
   RETURN Self

    
METHOD getInstance_4(l_location, l_direction, l_basicColor, l_timer) CLASS TimeHudWidget_jstatics
        RETURN TimeHudWidget():jinit_TimeHudWidget_5( l_location, l_direction, 2, l_basicColor, l_timer )

    
METHOD jinit_TimeHudWidget_5(l_location, l_direction, l_bufferZone, l_basicColor, l_timer) CLASS TimeHudWidget
        ::BasicHud:jinit_BasicHud_4( l_location, l_direction, l_bufferZone, l_basicColor )
        ::initFields_TimeHudWidget()
        Self:f_timer := l_timer
        ::set_0()
        Self:f_updateMaxHeight := 14
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS TimeHudWidget
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_updateMaxWidth := JR_I32( l_font:getSize_0() * 5 )
        Self:f_offset := JR_I32( l_font:stringWidth_1( Self:f_TIME_STRING ) + MyFontProcessor_jcls():defaultStringWidth_2( l_font, 3 ) )
        ::BasicHud:updateMeasurement_1( l_graphics )
    RETURN NIL

    
METHOD update_0() CLASS TimeHudWidget
        Self:f_timer:update_0()
        ::set_0()
    RETURN NIL

    
METHOD set_0() CLASS TimeHudWidget
        Self:f_string := Self:f_timer:getTimeChars_0()
        Self:f_totalDigits := Self:f_timer:getCurrentTotalDigits_0()
    RETURN NIL

    
METHOD getTimer_0() CLASS TimeHudWidget
        RETURN Self:f_timer

    
METHOD paint_1(l_graphics) CLASS TimeHudWidget
        ::BasicHud:paintDX_8( l_graphics, Self:f_TIME_CHAR_ARRAY, 0, Len( Self:f_TIME_CHAR_ARRAY ), Self:f_string, 0, Self:f_totalDigits, Self:f_offset )
    RETURN NIL



