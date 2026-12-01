// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS NullHighScoresSingletonFactory INHERIT JObject
   MESSAGE initFields_NullHighScoresSingletonFactory METHOD jm1()
   MESSAGE jinit_NullHighScoresSingletonFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS NullHighScoresSingletonFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullHighScoresSingletonFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullHighScoresSingletonFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullHighScoresSingletonFactory_jstatics
    ::f_SINGLETON := HighScores():jinit_HighScores_3( CommonStrings_jcls():getInstance_0():f_LOADING, e"High Scores Not Loaded", CommonStrings_jcls():getInstance_0():f_PERIODS )
   RETURN Self

METHOD jm1() CLASS NullHighScoresSingletonFactory
   NullHighScoresSingletonFactory_jcls()
   RETURN Self

METHOD jm2() CLASS NullHighScoresSingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NullHighScoresSingletonFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS NullHighScoresSingletonFactory_jstatics
        RETURN NullHighScoresSingletonFactory_jcls():f_SINGLETON



