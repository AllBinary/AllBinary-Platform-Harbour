// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS NoHighScoresFactory INHERIT HighScoresBase
   VAR f_logUtil
   VAR f_NO_HIGH_SCORES
   METHOD initFields_NoHighScoresFactory()
   METHOD jinit_NoHighScoresFactory_0()
   METHOD fetchHighScores_2(l_gameInfo, l_highScoresResultsListener)
   METHOD createHighScoresHelper_0()
ENDCLASS

CREATE CLASS NoHighScoresFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoHighScoresFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoHighScoresFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoHighScoresFactory_jstatics
    ::f_instance := NoHighScoresFactory():jinit_NoHighScoresFactory_0()
   RETURN Self

METHOD initFields_NoHighScoresFactory() CLASS NoHighScoresFactory
   NoHighScoresFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_NO_HIGH_SCORES := JR_NewArray( 0, NIL )
   RETURN Self

    
METHOD getInstance_0() CLASS NoHighScoresFactory_jstatics
        RETURN NoHighScoresFactory_jcls():f_instance

    
METHOD jinit_NoHighScoresFactory_0() CLASS NoHighScoresFactory
   ::HighScoresBase:jinit_HighScoresBase_0()
   ::initFields_NoHighScoresFactory()
   RETURN Self

    
METHOD fetchHighScores_2(l_gameInfo, l_highScoresResultsListener) CLASS NoHighScoresFactory
        Self:f_logUtil:putF_3( e"Getting No HighScores", Self, e"fetchHighScores" )
        l_highScoresResultsListener:setHighScoresArray_1( Self:f_NO_HIGH_SCORES )
    RETURN NIL

    
METHOD createHighScoresHelper_0() CLASS NoHighScoresFactory
        RETURN HighScoresHelperBase():jinit_HighScoresHelperBase_0()



