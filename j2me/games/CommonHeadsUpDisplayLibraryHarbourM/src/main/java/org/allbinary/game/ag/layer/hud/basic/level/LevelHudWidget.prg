// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.level
#include "hbclass.ch"

CREATE CLASS LevelHudWidget INHERIT BasicHud
   VAR f_level INIT 0
   VAR f_maxlevel INIT 0
   VAR f_levelString
   VAR f_levelNumberCharArray
   VAR f_levelNumberTotalDigits INIT 0
   VAR f_offset INIT 0
   VAR f_primitiveLongUtil
   METHOD initFields_LevelHudWidget()
   METHOD jifaces()
   METHOD jinit_LevelHudWidget_3(l_maxlevel, l_location, l_direction)
   METHOD updateMeasurement_1(l_graphics)
   METHOD update_0()
   METHOD setLevel_1(l_level)
   METHOD nextLevel_0()
   METHOD previousLevel_0()
   METHOD isComplete_0()
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS LevelHudWidget_jstatics
   METHOD jclinit()
   METHOD createHud_3(l_maxlevel, l_location, l_direction)
ENDCLASS

FUNCTION LevelHudWidget_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LevelHudWidget_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LevelHudWidget_jstatics
   RETURN Self

METHOD initFields_LevelHudWidget() CLASS LevelHudWidget
   LevelHudWidget_jcls()
    ::f_levelNumberCharArray := NullUtil_jcls():getInstance_0():f_NULL_CHAR_ARRAY
   RETURN Self

METHOD jifaces() CLASS LevelHudWidget
   RETURN " PaintableInterface " + ::BasicHud:jifaces()

    
METHOD createHud_3(l_maxlevel, l_location, l_direction) CLASS LevelHudWidget_jstatics
        RETURN LevelHudWidget():jinit_LevelHudWidget_3( l_maxlevel, l_location, l_direction )

    
METHOD jinit_LevelHudWidget_3(l_maxlevel, l_location, l_direction) CLASS LevelHudWidget
   LOCAL l_LEVEL
        ::BasicHud:jinit_BasicHud_4( l_location, l_direction, 2, BasicColorFactory_jcls():getInstance_0():f_GREY )
        ::initFields_LevelHudWidget()
        Self:f_primitiveLongUtil := PrimitiveLongUtil_jcls():createPowerOfTen_1( 1000 )
        l_LEVEL := e"Lv "
        Self:f_levelString := l_LEVEL:toCharArray_0()
        Self:f_maxlevel := l_maxlevel
        Self:f_level := l_maxlevel
        ::update_0()
        Self:f_updateMaxHeight := 14
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS LevelHudWidget
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_updateMaxWidth := JR_I32( l_font:getSize_0() * 4 )
        Self:f_offset := JR_I32( l_font:charsWidth_3( Self:f_levelString, 0, Len( Self:f_levelString ) ) + l_font:getSize_0() )
        ::BasicHud:updateMeasurement_1( l_graphics )
    RETURN NIL

    
METHOD update_0() CLASS LevelHudWidget
        Self:f_levelNumberCharArray := Self:f_primitiveLongUtil:getCharArray_1( Self:f_level )
        Self:f_levelNumberTotalDigits := Self:f_primitiveLongUtil:getCurrentTotalDigits_0()
    RETURN NIL

    
METHOD setLevel_1(l_level) CLASS LevelHudWidget
        Self:f_level := l_level
        ::update_0()
    RETURN NIL

    
METHOD nextLevel_0() CLASS LevelHudWidget
        Self:f_level++
        ::update_0()
    RETURN NIL

    
METHOD previousLevel_0() CLASS LevelHudWidget
        Self:f_level--
        IF ( Self:f_level < 0 )
            Self:f_level := 0
        ENDIF
        ::update_0()
    RETURN NIL

    
METHOD isComplete_0() CLASS LevelHudWidget
        IF ( Self:f_level <= Self:f_maxlevel )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS LevelHudWidget
        ::BasicHud:paintDX_8( l_graphics, Self:f_levelString, 0, Len( Self:f_levelString ), Self:f_levelNumberCharArray, 0, Self:f_levelNumberTotalDigits, Self:f_offset )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS LevelHudWidget
    RETURN NIL



