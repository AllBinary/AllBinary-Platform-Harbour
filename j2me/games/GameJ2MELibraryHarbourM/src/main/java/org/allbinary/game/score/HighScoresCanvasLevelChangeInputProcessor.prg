// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresCanvasLevelChangeInputProcessor INHERIT HighScoresCanvasInputProcessor
   VAR f_displayInfoSingleton
   VAR f_INSTRUCTIONS
   VAR f_myFontProcessor
   VAR f_anchor INIT 0
   VAR f_fontHeight INIT 0
   MESSAGE initFields_HighScoresCanvasLevel_d2c9096470 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_HighScoresCanvasLevelChang_6cb51e13c9 METHOD jm2(l_highScoresCanvas)
   METHOD updateMeasurement_1(l_graphics)
   METHOD open_0()
   METHOD close_0()
   METHOD update_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS HighScoresCanvasLevelChangeInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresCanvasLevelChangeInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresCanvasLevelChangeInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresCanvasLevelChangeInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS HighScoresCanvasLevelChangeInputProcessor
   HighScoresCanvasLevelChangeInputProcessor_jcls()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_INSTRUCTIONS := e"(Right = Next Track, Left = Previous Track)"
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
    ::f_fontHeight := 0
   RETURN Self

METHOD jifaces() CLASS HighScoresCanvasLevelChangeInputProcessor
   RETURN " UpdateMyFontInterface " + ::HighScoresCanvasInputProcessor:jifaces()

    
METHOD jm2(l_highScoresCanvas) CLASS HighScoresCanvasLevelChangeInputProcessor
        ::HighScoresCanvasInputProcessor:jinit_HighScoresCanvasInputProcessor_1( l_highScoresCanvas )
        ::initFields_HighScoresCanvasLevel_d2c9096470()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS HighScoresCanvasLevelChangeInputProcessor
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_fontHeight := l_font:getHeight_0()
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD open_0() CLASS HighScoresCanvasLevelChangeInputProcessor
        GameKeyEventHandler_jcls():getInstance_0():addListener_1( Self )
    RETURN NIL

    
METHOD close_0() CLASS HighScoresCanvasLevelChangeInputProcessor
        GameKeyEventHandler_jcls():getInstance_0():removeListener_1( Self )
    RETURN NIL

    
METHOD update_0() CLASS HighScoresCanvasLevelChangeInputProcessor
   LOCAL l_list, l_size, l_index, jvforN79933, l_anyType, l_key
        l_list := ::getGameKeyEventList_0()
        l_size := l_list:size_0()
        l_index := 0
        jvforN79933 := .T.
        DO WHILE IIF( jvforN79933, ( jvforN79933 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := l_list:f_objectArray[ l_index + 1 ]
            l_key := GameKeyEventUtil_jcls():getKey_1( l_anyType )
            IF ( JR_Eq( l_key, Canvas_jcls():f_RIGHT ) )
                ::getHighScoresCanvas_0():getGameInfo_0():nextGameLevel_0()
            ELSEIF ( JR_Eq( l_key, Canvas_jcls():f_LEFT ) )
                ::getHighScoresCanvas_0():getGameInfo_0():previousGameLevel_0()
            ENDIF
            ::getHighScoresCanvas_0():executeUpdate_0()
        ENDDO
        l_list:clear_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HighScoresCanvasLevelChangeInputProcessor
   LOCAL l_width, l_topScoresWidth
        Self:f_myFontProcessor:process_1( l_graphics )
        l_width := Self:f_displayInfoSingleton:getLastWidth_0()
        l_topScoresWidth := (hb_bitShift( l_graphics:getFont_0():stringWidth_1( Self:f_INSTRUCTIONS ), - hb_bitAnd( 1, 31 ) ))
        l_graphics:drawString_4( Self:f_INSTRUCTIONS, JR_I32( (hb_bitShift( l_width, - hb_bitAnd( 1, 31 ) )) - l_topScoresWidth ), JR_I32( Self:f_fontHeight * 2 ), Self:f_anchor )
    RETURN NIL



