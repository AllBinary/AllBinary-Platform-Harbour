// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligenceTransitionInterface INHERIT JObject
   MESSAGE jinit_ArtificialIntelligenceTran_a3f372e5d2 METHOD jm1()
   METHOD transition_0()
ENDCLASS

CREATE CLASS ArtificialIntelligenceTransitionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArtificialIntelligenceTransitionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligenceTransitionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligenceTransitionInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ArtificialIntelligenceTransitionInterface
   RETURN Self

    
METHOD transition_0() CLASS ArtificialIntelligenceTransitionInterface
   Break( JR_AbstractMethod( "transition" ) )
   RETURN NIL



