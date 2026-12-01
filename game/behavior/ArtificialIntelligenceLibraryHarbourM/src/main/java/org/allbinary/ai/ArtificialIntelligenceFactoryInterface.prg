// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligenceFactoryInterface INHERIT JObject
   MESSAGE jinit_ArtificialIntelligenceFact_5ca76b68a3 METHOD jm1()
   METHOD getInstance_1(l_anyType)
ENDCLASS

CREATE CLASS ArtificialIntelligenceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArtificialIntelligenceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligenceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligenceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ArtificialIntelligenceFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_anyType) CLASS ArtificialIntelligenceFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



