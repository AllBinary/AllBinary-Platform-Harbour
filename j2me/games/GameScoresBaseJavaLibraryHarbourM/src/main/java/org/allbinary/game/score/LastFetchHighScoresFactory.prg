// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS LastFetchHighScoresFactory INHERIT JObject
   VAR f_highScoresArray
   MESSAGE initFields_LastFetchHighScoresFactory METHOD jm1()
   METHOD jinit_LastFetchHighScoresFactory_0()
ENDCLASS

CREATE CLASS LastFetchHighScoresFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LastFetchHighScoresFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LastFetchHighScoresFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LastFetchHighScoresFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS LastFetchHighScoresFactory
   LastFetchHighScoresFactory_jcls()
    ::f_highScoresArray := NoHighScoresFactory_jcls():getInstance_0():f_NO_HIGH_SCORES
   RETURN Self

METHOD jinit_LastFetchHighScoresFactory_0() CLASS LastFetchHighScoresFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LastFetchHighScoresFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS LastFetchHighScoresFactory_jstatics
        IF ( JR_Eq( LastFetchHighScoresFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            LastFetchHighScoresFactory_jcls():f_instance := LastFetchHighScoresFactory():jinit_LastFetchHighScoresFactory_0()
        ENDIF
        RETURN LastFetchHighScoresFactory_jcls():f_instance



