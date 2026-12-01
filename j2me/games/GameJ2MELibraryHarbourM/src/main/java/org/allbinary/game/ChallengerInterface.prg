// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS ChallengerInterface INHERIT JObject
   METHOD jinit_ChallengerInterface_0()
   METHOD setWinner_1(l_isWinner)
ENDCLASS

CREATE CLASS ChallengerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ChallengerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ChallengerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ChallengerInterface_jstatics
   RETURN Self

METHOD jinit_ChallengerInterface_0() CLASS ChallengerInterface
   RETURN Self

    
METHOD setWinner_1(l_isWinner) CLASS ChallengerInterface
   Break( JR_AbstractMethod( "setWinner" ) )
   RETURN NIL



