// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS RemoteErrorHighScoresSingletonFactory INHERIT JObject
   MESSAGE initFields_RemoteErrorHighScores_e22bad61f3 METHOD jm1()
   MESSAGE jinit_RemoteErrorHighScoresSingl_381680a80b METHOD jm2()
ENDCLASS

CREATE CLASS RemoteErrorHighScoresSingletonFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RemoteErrorHighScoresSingletonFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteErrorHighScoresSingletonFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteErrorHighScoresSingletonFactory_jstatics
    ::f_SINGLETON := HighScores():jinit_HighScores_3( CommonStrings_jcls():getInstance_0():f_LOADING, e"Remote High Scores Did Not Load", CommonStrings_jcls():getInstance_0():f_PERIODS )
   RETURN Self

METHOD jm1() CLASS RemoteErrorHighScoresSingletonFactory
   RemoteErrorHighScoresSingletonFactory_jcls()
   RETURN Self

METHOD jm2() CLASS RemoteErrorHighScoresSingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RemoteErrorHighScores_e22bad61f3()
   RETURN Self

    
METHOD getInstance_0() CLASS RemoteErrorHighScoresSingletonFactory_jstatics
        RETURN RemoteErrorHighScoresSingletonFactory_jcls():f_SINGLETON



