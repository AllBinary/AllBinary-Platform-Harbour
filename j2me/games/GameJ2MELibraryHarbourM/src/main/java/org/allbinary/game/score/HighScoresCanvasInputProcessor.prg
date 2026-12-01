// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresCanvasInputProcessor INHERIT PlayerGameInput
   VAR f_highScoresCanvas
   MESSAGE initFields_HighScoresCanvasInputProcessor METHOD jm1()
   MESSAGE jinit_HighScoresCanvasInputProcessor_1 METHOD jm2(l_highScoresCanvas)
   METHOD open_0()
   METHOD close_0()
   METHOD onPressGameKeyEvent_1(l_gameKeyEvent)
   METHOD onDownGameKeyEvent_1(l_gameKeyEvent)
   METHOD onUpGameKeyEvent_1(l_gameKeyEvent)
   METHOD paint_1(l_graphics)
   METHOD getHighScoresCanvas_0()
ENDCLASS

CREATE CLASS HighScoresCanvasInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresCanvasInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresCanvasInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresCanvasInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS HighScoresCanvasInputProcessor
   HighScoresCanvasInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_highScoresCanvas) CLASS HighScoresCanvasInputProcessor
        ::PlayerGameInput:jinit_PlayerGameInput_3( BasicArrayListD():jinit_BasicArrayListD_0(), BasicArrayListD():jinit_BasicArrayListD_0(), JR_I32( - ( 1 ) ) )
        ::initFields_HighScoresCanvasInputProcessor()
        Self:f_highScoresCanvas := l_highScoresCanvas
   RETURN Self

    
METHOD open_0() CLASS HighScoresCanvasInputProcessor
    RETURN NIL

    
METHOD close_0() CLASS HighScoresCanvasInputProcessor
    RETURN NIL

    
METHOD onPressGameKeyEvent_1(l_gameKeyEvent) CLASS HighScoresCanvasInputProcessor
        ::PlayerGameInput:onPressGameKeyEvent_1( l_gameKeyEvent )
        ::update_0()
    RETURN NIL

    
METHOD onDownGameKeyEvent_1(l_gameKeyEvent) CLASS HighScoresCanvasInputProcessor
        ::PlayerGameInput:onDownGameKeyEvent_1( l_gameKeyEvent )
        ::update_0()
    RETURN NIL

    
METHOD onUpGameKeyEvent_1(l_gameKeyEvent) CLASS HighScoresCanvasInputProcessor
        ::PlayerGameInput:onUpGameKeyEvent_1( l_gameKeyEvent )
        ::update_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HighScoresCanvasInputProcessor
    RETURN NIL

    
METHOD getHighScoresCanvas_0() CLASS HighScoresCanvasInputProcessor
        RETURN Self:f_highScoresCanvas



