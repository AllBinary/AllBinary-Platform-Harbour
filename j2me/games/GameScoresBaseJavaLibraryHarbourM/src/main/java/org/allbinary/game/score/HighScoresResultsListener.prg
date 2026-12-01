// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresResultsListener INHERIT JObject
   METHOD jinit_HighScoresResultsListener_0()
   METHOD setHighScoresArray_1(l_highScoresArrayP)
ENDCLASS

CREATE CLASS HighScoresResultsListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresResultsListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresResultsListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresResultsListener_jstatics
   RETURN Self

METHOD jinit_HighScoresResultsListener_0() CLASS HighScoresResultsListener
   RETURN Self

    
METHOD setHighScoresArray_1(l_highScoresArrayP) CLASS HighScoresResultsListener
   Break( JR_AbstractMethod( "setHighScoresArray" ) )
   RETURN NIL



