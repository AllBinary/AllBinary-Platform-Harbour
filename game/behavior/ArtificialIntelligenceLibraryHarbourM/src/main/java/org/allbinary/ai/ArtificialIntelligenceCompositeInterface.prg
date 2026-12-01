// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligenceCompositeInterface INHERIT JObject
   MESSAGE jinit_ArtificialIntelligenceComp_7f51727a46 METHOD jm1()
   MESSAGE getArtificialIntelligenceInterface_0 METHOD jm2()
ENDCLASS

CREATE CLASS ArtificialIntelligenceCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArtificialIntelligenceCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligenceCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligenceCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ArtificialIntelligenceCompositeInterface
   RETURN Self

    
METHOD jm2() CLASS ArtificialIntelligenceCompositeInterface
   Break( JR_AbstractMethod( "getArtificialIntelligenceInterface" ) )
   RETURN NIL



