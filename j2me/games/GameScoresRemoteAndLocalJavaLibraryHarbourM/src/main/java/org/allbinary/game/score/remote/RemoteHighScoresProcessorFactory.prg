// Generated Code Do Not Modify
// package org.allbinary.game.score.remote
#include "hbclass.ch"

CREATE CLASS RemoteHighScoresProcessorFactory INHERIT JObject
   MESSAGE initFields_RemoteHighScoresProcessorFactory METHOD jm1()
   MESSAGE jinit_RemoteHighScoresProcessorFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS RemoteHighScoresProcessorFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RemoteHighScoresProcessorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteHighScoresProcessorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteHighScoresProcessorFactory_jstatics
    ::f_SINGLETON := RemoteHighScoresProcessor():jinit_RemoteHighScoresProcessor_0()
   RETURN Self

METHOD jm1() CLASS RemoteHighScoresProcessorFactory
   RemoteHighScoresProcessorFactory_jcls()
   RETURN Self

METHOD jm2() CLASS RemoteHighScoresProcessorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RemoteHighScoresProcessorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS RemoteHighScoresProcessorFactory_jstatics
        RETURN RemoteHighScoresProcessorFactory_jcls():f_SINGLETON



