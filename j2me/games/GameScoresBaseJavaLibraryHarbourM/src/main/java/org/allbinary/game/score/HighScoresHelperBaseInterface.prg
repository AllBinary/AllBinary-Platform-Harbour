// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresHelperBaseInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_HighScoresHelperBaseInterface_0 METHOD jm1()
   METHOD setSelectedHighScores_1(l_selectedHighScores)
   METHOD getHighScoresArray_0()
   METHOD getSelectedHighScores_0()
ENDCLASS

CREATE CLASS HighScoresHelperBaseInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresHelperBaseInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresHelperBaseInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresHelperBaseInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS HighScoresHelperBaseInterface
   RETURN " HighScoresResultsListener " + ::JObject:jifaces()

METHOD jm1() CLASS HighScoresHelperBaseInterface
   RETURN Self

    
METHOD setSelectedHighScores_1(l_selectedHighScores) CLASS HighScoresHelperBaseInterface
   Break( JR_AbstractMethod( "setSelectedHighScores" ) )
   RETURN NIL

    
METHOD getHighScoresArray_0() CLASS HighScoresHelperBaseInterface
   Break( JR_AbstractMethod( "getHighScoresArray" ) )
   RETURN NIL

    
METHOD getSelectedHighScores_0() CLASS HighScoresHelperBaseInterface
   Break( JR_AbstractMethod( "getSelectedHighScores" ) )
   RETURN NIL



