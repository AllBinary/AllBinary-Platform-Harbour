// Generated Code Do Not Modify
// package org.allbinary.game.score.remote
#include "hbclass.ch"

CREATE CLASS RemoteHighScoresSubmissionProcessorInterface INHERIT JObject
   MESSAGE jinit_RemoteHighScoresSubmission_a8343c8db7 METHOD jm1()
   METHOD process_3(l_remoteHighScores, l_abeClientInformation, l_highScore)
ENDCLASS

CREATE CLASS RemoteHighScoresSubmissionProcessorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RemoteHighScoresSubmissionProcessorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteHighScoresSubmissionProcessorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteHighScoresSubmissionProcessorInterface_jstatics
   RETURN Self

METHOD jm1() CLASS RemoteHighScoresSubmissionProcessorInterface
   RETURN Self

    
METHOD process_3(l_remoteHighScores, l_abeClientInformation, l_highScore) CLASS RemoteHighScoresSubmissionProcessorInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL



