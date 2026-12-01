// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS PositionWidget INHERIT BasicHud
   VAR f_position INIT 0
   VAR f_positionString
   METHOD initFields_PositionWidget()
   METHOD jinit_PositionWidget_4(l_position, l_location, l_direction, l_basicColor)
   METHOD get_0()
   METHOD set_1(l_position)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS PositionWidget_jstatics
   METHOD jclinit()
   METHOD toString_1(l_position)
ENDCLASS

FUNCTION PositionWidget_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PositionWidget_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PositionWidget_jstatics
   RETURN Self

METHOD initFields_PositionWidget() CLASS PositionWidget
   PositionWidget_jcls()
    ::f_positionString := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_PositionWidget_4(l_position, l_location, l_direction, l_basicColor) CLASS PositionWidget
        ::BasicHud:jinit_BasicHud_4( l_location, l_direction, 2, l_basicColor )
        ::initFields_PositionWidget()
        Self:f_updateMaxHeight := 10
        Self:f_updateMaxWidth := 40
   RETURN Self

    
METHOD get_0() CLASS PositionWidget
        RETURN Self:f_position

    
METHOD set_1(l_position) CLASS PositionWidget
        Self:f_position := l_position
        Self:f_positionString := PositionWidget_jcls():toString_1( ::get_0() )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS PositionWidget
        ::BasicHud:paintString_2( l_graphics, Self:f_positionString )
    RETURN NIL

    
METHOD toString_1(l_position) CLASS PositionWidget_jstatics
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Integer_jcls():toString_1( l_position ) )
        IF ( l_position == 1 )
            l_stringBuffer:append_1( e"st" )
        ELSEIF ( l_position == 2 )
            l_stringBuffer:append_1( e"nd" )
        ELSEIF ( l_position == 3 )
            l_stringBuffer:append_1( e"rd" )
        ELSE
            l_stringBuffer:append_1( e"th" )
        ENDIF
        RETURN l_stringBuffer:toString_0()



