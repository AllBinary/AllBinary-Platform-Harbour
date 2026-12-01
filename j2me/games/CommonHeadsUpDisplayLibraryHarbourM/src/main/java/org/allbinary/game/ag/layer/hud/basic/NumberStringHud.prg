// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS NumberStringHud INHERIT BasicHud
   VAR f_primitiveLongUtil
   VAR f_prependString
   VAR f_PREPEND_STRING
   VAR f_value INIT 0
   VAR f_max INIT 0
   VAR f_offset INIT 0
   VAR f_valueString
   VAR f_valueTotalDigits INIT 0
   METHOD initFields_NumberStringHud()
   METHOD jifaces()
   METHOD jinit_NumberStringHud_6(l_prependString, l_max, l_location, l_direction, l_bufferZone, l_basicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD get_0()
   METHOD add_1(l_value)
   METHOD set_1(l_value)
   METHOD reduce_1(l_value)
   METHOD paint_1(l_graphics)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS NumberStringHud_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NumberStringHud_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NumberStringHud_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NumberStringHud_jstatics
   RETURN Self

METHOD initFields_NumberStringHud() CLASS NumberStringHud
   NumberStringHud_jcls()
   RETURN Self

METHOD jifaces() CLASS NumberStringHud
   RETURN " PaintableInterface " + ::BasicHud:jifaces()

    
METHOD jinit_NumberStringHud_6(l_prependString, l_max, l_location, l_direction, l_bufferZone, l_basicColor) CLASS NumberStringHud
        ::BasicHud:jinit_BasicHud_4( l_location, l_direction, l_bufferZone, l_basicColor )
        ::initFields_NumberStringHud()
        Self:f_prependString := l_prependString
        Self:f_PREPEND_STRING := l_prependString:toCharArray_0()
        Self:f_valueString := PrimitiveLongSingleton_jcls():getInstance_0():f_NUMBER_CHAR_ARRAYS[ 1 ]
        Self:f_primitiveLongUtil := PrimitiveLongUtil_jcls():createPowerOfTen_1( JR_I32( l_max + 1 ) )
        Self:f_max := l_max
        Self:f_value := 0
        IF ( l_direction == 0 )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_1( BasicHudFactory_jcls():getInstance_0():f_DIRECTION_EXCEPTION ) ) )
        ENDIF
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS NumberStringHud
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_offset := JR_I32( l_font:stringWidth_1( Self:f_prependString ) + MyFontProcessor_jcls():defaultCharWidth_1( l_font ) )
        ::BasicHud:updateMeasurement_1( l_graphics )
    RETURN NIL

    
METHOD get_0() CLASS NumberStringHud
        RETURN Self:f_value

    
METHOD add_1(l_value) CLASS NumberStringHud
        ::set_1( JR_I32( Self:f_value + l_value ) )
    RETURN NIL

    
METHOD set_1(l_value) CLASS NumberStringHud
        Self:f_value := l_value
        IF ( Self:f_value > Self:f_max )
            Self:f_value := 0
        ENDIF
        Self:f_valueString := Self:f_primitiveLongUtil:getCharArray_1( Self:f_value )
        Self:f_valueTotalDigits := Self:f_primitiveLongUtil:getCurrentTotalDigits_0()
    RETURN NIL

    
METHOD reduce_1(l_value) CLASS NumberStringHud
        ::set_1( JR_I32( Self:f_value - l_value ) )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS NumberStringHud
        ::BasicHud:paintDX_8( l_graphics, Self:f_PREPEND_STRING, 0, Len( Self:f_PREPEND_STRING ), Self:f_valueString, 0, Self:f_valueTotalDigits, Self:f_offset )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS NumberStringHud
   LOCAL l_charArray, l_len, l_charArray2, l_len2
        Self:f_myFontProcessor:process_1( l_graphics )
        l_charArray := Self:f_PREPEND_STRING
        l_len := Len( Self:f_PREPEND_STRING )
        l_charArray2 := Self:f_valueString
        l_len2 := Self:f_valueTotalDigits
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, ::getBasicColorP_0() )
        l_graphics:drawChars_6( l_charArray, 0, l_len, l_x, l_y, 0 )
        l_graphics:drawChars_6( l_charArray2, 0, l_len2, JR_I32( l_x - Self:f_offset ), l_y, 0 )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS NumberStringHud
    RETURN NIL



