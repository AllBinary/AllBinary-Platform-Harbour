// Generated Code Do Not Modify
// package org.allbinary.media
#include "hbclass.ch"

CREATE CLASS AllBinaryVisualDebugVibration INHERIT AllBinaryVibrationME
   VAR f_displayInfoSingleton
   VAR f_timeDelayHelper
   VAR f_VIBRATING
   VAR f_myFontProcessor
   VAR f_anchor INIT 0
   VAR f_width INIT 0
   MESSAGE initFields_AllBinaryVisualDebugVibration METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AllBinaryVisualDebugVibration_0 METHOD jm2()
   METHOD updateMeasurement_1(l_graphics)
   METHOD vibrate_3(l_duration, l_type, l_volume)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS AllBinaryVisualDebugVibration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryVisualDebugVibration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryVisualDebugVibration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryVisualDebugVibration_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryVisualDebugVibration
   AllBinaryVisualDebugVibration_jcls()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( Integer_jcls():f_MAX_VALUE )
    ::f_VIBRATING := e"Vibrating"
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

METHOD jifaces() CLASS AllBinaryVisualDebugVibration
   RETURN " UpdateMyFontInterface " + ::AllBinaryVibrationME:jifaces()

METHOD jm2() CLASS AllBinaryVisualDebugVibration
   ::AllBinaryVibrationME:jinit_AllBinaryVibrationME_0()
   ::initFields_AllBinaryVisualDebugVibration()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS AllBinaryVisualDebugVibration
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_width := l_font:stringWidth_1( Self:f_VIBRATING )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD vibrate_3(l_duration, l_type, l_volume) CLASS AllBinaryVisualDebugVibration
        Self:f_timeDelayHelper:f_delay := l_duration
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS AllBinaryVisualDebugVibration
        IF Self:f_timeDelayHelper:isTimeTNT_0()
            Self:f_timeDelayHelper:f_delay := Integer_jcls():f_MAX_VALUE
            Self:f_myFontProcessor:process_1( l_graphics )
            l_graphics:drawString_4( Self:f_VIBRATING, JR_I32( Self:f_displayInfoSingleton:getLastHalfWidth_0() - (hb_bitShift( ::f_width, - hb_bitAnd( 1, 31 ) )) ), 0, Self:f_anchor )
        ENDIF
    RETURN NIL



