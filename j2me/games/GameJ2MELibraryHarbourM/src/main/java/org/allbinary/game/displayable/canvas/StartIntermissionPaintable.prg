// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS StartIntermissionPaintable INHERIT InitUpdatePaintable
   VAR f_fontDebugFactory
   VAR f_basicSetColorUtil
   VAR f_gameCanvas
   VAR f_stringArray
   VAR f_fontSize INIT 0
   VAR f_font
   VAR f_lastWidth
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_basicColor
   VAR f_color INIT 0
   VAR f_lineYOffsetArray
   VAR f_hasChanged INIT .F.
   VAR f_anchor INIT 0
   VAR f_fontHeightP INIT 0
   VAR f_BEGIN_LEVEL
   VAR f_EMPTY_STRING
   MESSAGE initFields_StartIntermissionPaintable METHOD jm1()
   METHOD jifaces()
   METHOD jinit_StartIntermissionPaintable_4(l_gameCanvas, l_stringArray, l_basicColor, l_font)
   METHOD updateMeasurement_1(l_graphics)
   METHOD paint_1(l_graphics)
   METHOD update_0()
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
ENDCLASS

CREATE CLASS StartIntermissionPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StartIntermissionPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StartIntermissionPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StartIntermissionPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS StartIntermissionPaintable
   StartIntermissionPaintable_jcls()
    ::f_fontDebugFactory := FontDebugFactory_jcls():getInstance_0()
    ::f_basicSetColorUtil := BasicColorSetUtil_jcls():getInstance_0()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_BLACK
    ::f_lineYOffsetArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY
    ::f_hasChanged := .T.
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
    ::f_BEGIN_LEVEL := e"Begin Level "
    ::f_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

METHOD jifaces() CLASS StartIntermissionPaintable
   RETURN " UpdateMyFontInterface " + ::InitUpdatePaintable:jifaces()

    
METHOD jinit_StartIntermissionPaintable_4(l_gameCanvas, l_stringArray, l_basicColor, l_font) CLASS StartIntermissionPaintable
   ::InitUpdatePaintable:jinit_InitUpdatePaintable_0()
   ::initFields_StartIntermissionPaintable()
        Self:f_gameCanvas := l_gameCanvas
        Self:f_stringArray := l_stringArray
        Self:f_lastWidth := JR_NewArray( Len( Self:f_stringArray ), 0 )
        ::setBasicColorP_1( l_basicColor )
        Self:f_color := l_basicColor:intValue_0()
        Self:f_fontSize := l_font:getSize_0()
        Self:f_font := l_font
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS StartIntermissionPaintable
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_fontHeightP := l_font:getHeight_0()
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS StartIntermissionPaintable
   LOCAL l_existingFont, l_displayInfo, l_beginWidth, l_index, jvforN83728
        Self:f_myFontProcessor:process_1( l_graphics )
        l_existingFont := l_graphics:getFont_0()
        Self:f_fontDebugFactory:setFont_2( Self:f_font, l_graphics )
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, Self:f_basicColor, Self:f_color )
        l_beginWidth := 0
        l_index := JR_I32( Len( Self:f_lineYOffsetArray ) - 1 )
        jvforN83728 := .T.
        DO WHILE IIF( jvforN83728, ( jvforN83728 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF Self:f_hasChanged
                Self:f_lastWidth[ l_index + 1 ] := (hb_bitShift( l_graphics:getFont_0():stringWidth_1( Self:f_stringArray[ l_index + 1 ] ), - hb_bitAnd( 1, 31 ) ))
            ENDIF
            l_beginWidth := Self:f_lastWidth[ l_index + 1 ]
            l_graphics:drawString_4( Self:f_stringArray[ l_index + 1 ], JR_I32( l_displayInfo:getLastHalfWidth_0() - l_beginWidth ), JR_I32( l_displayInfo:getLastHalfHeight_0() - Self:f_lineYOffsetArray[ l_index + 1 ] ), Self:f_anchor )
        ENDDO
        Self:f_hasChanged := .F.
        Self:f_fontDebugFactory:setFont_2( l_existingFont, l_graphics )
    RETURN NIL

    
METHOD update_0() CLASS StartIntermissionPaintable
   LOCAL l_level, l_index, jvforN84475
        l_level := Self:f_gameCanvas:getLayerManager_0():getGameInfo_0():getCurrentLevel_0()
        Self:f_stringArray[ 1 ] := StringMaker():jinit_StringMaker_0():append_1( Self:f_BEGIN_LEVEL ):appendint_1( l_level ):toString_0()
        l_index := JR_I32( Len( Self:f_stringArray ) - 1 )
        jvforN84475 := .T.
        DO WHILE IIF( jvforN84475, ( jvforN84475 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 1 ) )
            Self:f_stringArray[ l_index + 1 ] := Self:f_EMPTY_STRING
        ENDDO
    RETURN NIL

    
METHOD setBasicColorP_1(l_basicColor) CLASS StartIntermissionPaintable
        Self:f_basicColor := l_basicColor
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS StartIntermissionPaintable
        RETURN Self:f_basicColor



