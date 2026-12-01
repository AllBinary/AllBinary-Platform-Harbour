// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresBase INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_HighScoresBase()
   METHOD jifaces()
   METHOD jinit_HighScoresBase_0()
   METHOD fetchHighScores_2(l_gameInfo, l_highScoresResultsListener)
   METHOD fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, l_preload)
   METHOD createHighScoresHelper_0()
ENDCLASS

CREATE CLASS HighScoresBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresBase_jstatics
   RETURN Self

METHOD initFields_HighScoresBase() CLASS HighScoresBase
   HighScoresBase_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS HighScoresBase
   RETURN " HighScoresFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_HighScoresBase_0() CLASS HighScoresBase
   ::JObject:jinit_JObject_0()
   ::initFields_HighScoresBase()
   RETURN Self

    
METHOD fetchHighScores_2(l_gameInfo, l_highScoresResultsListener) CLASS HighScoresBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, l_preload) CLASS HighScoresBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD createHighScoresHelper_0() CLASS HighScoresBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



