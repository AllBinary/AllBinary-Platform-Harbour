// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresInterface INHERIT JObject
   METHOD jinit_HighScoresInterface_0()
   METHOD getList_0()
   METHOD addHighScore_1(l_newHighScore)
   METHOD getTotal_0()
   METHOD isBestScore_1(l_newHighScore)
ENDCLASS

CREATE CLASS HighScoresInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresInterface_jstatics
   RETURN Self

METHOD jinit_HighScoresInterface_0() CLASS HighScoresInterface
   RETURN Self

    
METHOD getList_0() CLASS HighScoresInterface
   Break( JR_AbstractMethod( "getList" ) )
   RETURN NIL

    
METHOD addHighScore_1(l_newHighScore) CLASS HighScoresInterface
   Break( JR_AbstractMethod( "addHighScore" ) )
   RETURN NIL

    
METHOD getTotal_0() CLASS HighScoresInterface
   Break( JR_AbstractMethod( "getTotal" ) )
   RETURN NIL

    
METHOD isBestScore_1(l_newHighScore) CLASS HighScoresInterface
   Break( JR_AbstractMethod( "isBestScore" ) )
   RETURN NIL



