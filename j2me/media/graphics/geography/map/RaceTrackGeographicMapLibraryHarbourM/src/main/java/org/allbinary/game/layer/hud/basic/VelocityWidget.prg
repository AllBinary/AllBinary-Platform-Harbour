// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS VelocityWidget INHERIT BasicHud
   VAR f_KILOMETERS_PER_HOUR_STR
   VAR f_totalChars INIT 0
   VAR f_velocity INIT 0
   VAR f_maxVelocity INIT 0
   VAR f_string
   VAR f_totalDigits INIT 0
   VAR f_powerOfTenVelocity INIT 0
   VAR f_primitiveLongUtil
   VAR f_offset INIT 0
   VAR f_offset2 INIT 0
   METHOD initFields_VelocityWidget()
   METHOD jinit_VelocityWidget_4(l_powerOfTenVelocity, l_location, l_direction, l_basicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD get_0()
   METHOD add_1(l_value)
   METHOD set_1(l_value)
   METHOD reduce_1(l_value)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS VelocityWidget_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VelocityWidget_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VelocityWidget_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VelocityWidget_jstatics
   RETURN Self

METHOD initFields_VelocityWidget() CLASS VelocityWidget
   VelocityWidget_jcls()
    ::f_KILOMETERS_PER_HOUR_STR := { 32, 107, 109, 47, 104 }
    ::f_totalChars := Len( Self:f_KILOMETERS_PER_HOUR_STR )
    ::f_string := PrimitiveLongSingleton_jcls():getInstance_0():f_ZERO
    ::f_totalDigits := 1
    ::f_offset := 0
    ::f_offset2 := 0
   RETURN Self

    
METHOD jinit_VelocityWidget_4(l_powerOfTenVelocity, l_location, l_direction, l_basicColor) CLASS VelocityWidget
        ::BasicHud:jinit_BasicHud_4( l_location, l_direction, 2, l_basicColor )
        ::initFields_VelocityWidget()
        Self:f_powerOfTenVelocity := l_powerOfTenVelocity
        Self:f_maxVelocity := l_powerOfTenVelocity
        Self:f_velocity := 0
        Self:f_primitiveLongUtil := PrimitiveLongUtil_jcls():createPowerOfTen_1( l_powerOfTenVelocity )
        Self:f_updateMaxHeight := 14
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS VelocityWidget
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_updateMaxWidth := JR_I32( l_font:getSize_0() * (JR_I32( JR_I32( 5 + MathUtil_jcls():getInstance_0():getTotalDigits_1( Self:f_powerOfTenVelocity ) ) + 1 )) )
        ::BasicHud:updateMeasurement_1( l_graphics )
        Self:f_offset := JR_I32( MyFontProcessor_jcls():defaultStringWidth_2( l_font, Self:f_primitiveLongUtil:getMaxDigits_0() ) + MyFontProcessor_jcls():defaultStringWidth_2( l_font, 2 ) )
        Self:f_offset2 := JR_I32( JR_I32( Self:f_offset - MyFontProcessor_jcls():defaultStringWidth_2( l_font, Self:f_totalDigits ) ) - MyFontProcessor_jcls():defaultStringWidth_2( l_font, 2 ) )
    RETURN NIL

    
METHOD get_0() CLASS VelocityWidget
        RETURN Self:f_velocity

    
METHOD add_1(l_value) CLASS VelocityWidget
        ::set_1( JR_I32( Self:f_velocity + l_value ) )
    RETURN NIL

    
METHOD set_1(l_value) CLASS VelocityWidget
   LOCAL l_lastVelocity
        l_lastVelocity := Self:f_velocity
        Self:f_velocity := l_value
        IF ( Self:f_velocity > Self:f_maxVelocity )
            Self:f_velocity := 0
        ENDIF
        IF ( l_lastVelocity != Self:f_velocity )
            Self:f_string := Self:f_primitiveLongUtil:getCharArray_1( JR_I32( Self:f_velocity * 18 ) )
            IF OpenGLFeatureUtil_jcls():getInstance_0():isAnyThreed_0()
                Self:f_totalDigits := JR_I32( Self:f_primitiveLongUtil:getCurrentTotalDigits_0() + 1 )
            ELSE
                Self:f_totalDigits := Self:f_primitiveLongUtil:getCurrentTotalDigits_0()
            ENDIF
            Self:f_myFontProcessor := Self:f_updateMyFontProcessor
        ENDIF
    RETURN NIL

    
METHOD reduce_1(l_value) CLASS VelocityWidget
        ::set_1( JR_I32( Self:f_velocity - l_value ) )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS VelocityWidget
        ::BasicHud:paintDXY_9( l_graphics, Self:f_string, 0, Self:f_totalDigits, Self:f_KILOMETERS_PER_HOUR_STR, 0, Self:f_totalChars, Self:f_offset2, Self:f_offset )
    RETURN NIL



