// Generated Code Do Not Modify
// package org.allbinary.game.score.remote
#include "hbclass.ch"

CREATE CLASS RemoteHighScoresProcessorInterface INHERIT JObject
   MESSAGE jinit_RemoteHighScoresProcessorInterface_0 METHOD jm1()
   METHOD process_3(l_remoteHighScores, l_abeClientInformation, l_gameInfo)
ENDCLASS

CREATE CLASS RemoteHighScoresProcessorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RemoteHighScoresProcessorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteHighScoresProcessorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteHighScoresProcessorInterface_jstatics
   RETURN Self

METHOD jm1() CLASS RemoteHighScoresProcessorInterface
   RETURN Self

    
METHOD process_3(l_remoteHighScores, l_abeClientInformation, l_gameInfo) CLASS RemoteHighScoresProcessorInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL



