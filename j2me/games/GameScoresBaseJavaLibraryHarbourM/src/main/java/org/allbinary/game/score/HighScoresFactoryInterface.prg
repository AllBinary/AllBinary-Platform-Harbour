// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresFactoryInterface INHERIT JObject
   METHOD jinit_HighScoresFactoryInterface_0()
   METHOD fetchHighScores_2(l_gameInfo, l_highScoresResultsListener)
   METHOD fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, l_preload)
   METHOD createHighScoresHelper_0()
ENDCLASS

CREATE CLASS HighScoresFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresFactoryInterface_jstatics
   RETURN Self

METHOD jinit_HighScoresFactoryInterface_0() CLASS HighScoresFactoryInterface
   RETURN Self

    
METHOD fetchHighScores_2(l_gameInfo, l_highScoresResultsListener) CLASS HighScoresFactoryInterface
   Break( JR_AbstractMethod( "fetchHighScores" ) )
   RETURN NIL

    
METHOD fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, l_preload) CLASS HighScoresFactoryInterface
   Break( JR_AbstractMethod( "fetchHighScoresPreload" ) )
   RETURN NIL

    
METHOD createHighScoresHelper_0() CLASS HighScoresFactoryInterface
   Break( JR_AbstractMethod( "createHighScoresHelper" ) )
   RETURN NIL



