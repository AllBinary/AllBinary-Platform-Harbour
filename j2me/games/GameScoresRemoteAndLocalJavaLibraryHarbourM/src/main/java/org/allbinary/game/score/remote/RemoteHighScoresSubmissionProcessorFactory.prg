// Generated Code Do Not Modify
// package org.allbinary.game.score.remote
#include "hbclass.ch"

CREATE CLASS RemoteHighScoresSubmissionProcessorFactory INHERIT JObject
   MESSAGE initFields_RemoteHighScoresSubmi_5cbf024f1e METHOD jm1()
   MESSAGE jinit_RemoteHighScoresSubmission_021a4f0088 METHOD jm2()
ENDCLASS

CREATE CLASS RemoteHighScoresSubmissionProcessorFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION RemoteHighScoresSubmissionProcessorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteHighScoresSubmissionProcessorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteHighScoresSubmissionProcessorFactory_jstatics
    ::f_SINGLETON := RemoteHighScoresSubmissionProcessor():jinit_RemoteHighScoresSubmissionProcessor_0()
   RETURN Self

METHOD jm1() CLASS RemoteHighScoresSubmissionProcessorFactory
   RemoteHighScoresSubmissionProcessorFactory_jcls()
   RETURN Self

METHOD jm2() CLASS RemoteHighScoresSubmissionProcessorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RemoteHighScoresSubmi_5cbf024f1e()
   RETURN Self

    
METHOD jm1() CLASS RemoteHighScoresSubmissionProcessorFactory_jstatics
        RETURN RemoteHighScoresSubmissionProcessorFactory_jcls():f_SINGLETON



