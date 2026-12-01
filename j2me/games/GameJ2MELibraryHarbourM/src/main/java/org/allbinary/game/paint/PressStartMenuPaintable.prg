// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS PressStartMenuPaintable INHERIT Paintable
   VAR f_displayInfo
   VAR f_PRESS_START
   VAR f_KEY_START
   VAR f_MENU_START
   VAR f_myFontProcessor
   VAR f_startString
   VAR f_timeDelayHelper
   VAR f_flash INIT .F.
   VAR f_anchor INIT 0
   VAR f_beginWidth INIT 0
   VAR f_line INIT 0
   METHOD initFields_PressStartMenuPaintable()
   METHOD jifaces()
   METHOD jinit_PressStartMenuPaintable_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD paint_1(l_graphics)
   METHOD setFlash_1(l_flash)
   METHOD isFlash_0()
ENDCLASS

CREATE CLASS PressStartMenuPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PressStartMenuPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PressStartMenuPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PressStartMenuPaintable_jstatics
   RETURN Self

METHOD initFields_PressStartMenuPaintable() CLASS PressStartMenuPaintable
   PressStartMenuPaintable_jcls()
    ::f_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_PRESS_START := e"Press Screen To Start"
    ::f_KEY_START := e"Press or Click F2 To Begin"
    ::f_MENU_START := e"Press Start From The Menu To Begin"
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_startString := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1100 )
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

METHOD jifaces() CLASS PressStartMenuPaintable
   RETURN " UpdateMyFontInterface " + ::Paintable:jifaces()

    
METHOD jinit_PressStartMenuPaintable_0() CLASS PressStartMenuPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_PressStartMenuPaintable()
        IF TouchScreenFactory_jcls():getInstance_0():isTouch_0()
            Self:f_startString := Self:f_PRESS_START
        ELSEIF AppletUtil_jcls():isAppletLoader_1( Self )
            Self:f_startString := Self:f_KEY_START
        ELSE
            Self:f_startString := Self:f_MENU_START
        ENDIF
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS PressStartMenuPaintable
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_beginWidth := (hb_bitShift( l_graphics:getFont_0():stringWidth_1( Self:f_startString ), - hb_bitAnd( 1, 31 ) ))
        Self:f_line := JR_I32( (JR_I32( 4 * MyFontProcessor_jcls():defaultCharWidth_1( l_font ) )) + (hb_bitShift( l_font:getHeight_0(), - hb_bitAnd( 1, 31 ) )) )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS PressStartMenuPaintable
        IF Self:f_timeDelayHelper:isTimeTNT_0()
            IF ::isFlash_0()
                ::setFlash_1( .F. )
            ELSE
                ::setFlash_1( .T. )
            ENDIF
        ENDIF
        IF ::isFlash_0()
            Self:f_myFontProcessor:process_1( l_graphics )
            l_graphics:drawString_4( Self:f_startString, JR_I32( ::f_displayInfo:getLastHalfWidth_0() - ::f_beginWidth ), JR_I32( ::f_displayInfo:getLastHeight_0() - ::f_line ), Self:f_anchor )
        ENDIF
    RETURN NIL

    
METHOD setFlash_1(l_flash) CLASS PressStartMenuPaintable
        Self:f_flash := l_flash
    RETURN NIL

    
METHOD isFlash_0() CLASS PressStartMenuPaintable
        RETURN Self:f_flash



