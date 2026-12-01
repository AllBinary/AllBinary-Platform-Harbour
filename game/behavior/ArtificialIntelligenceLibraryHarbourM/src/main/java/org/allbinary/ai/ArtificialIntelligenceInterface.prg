// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligenceInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ArtificialIntelligenceInterface_0 METHOD jm1()
   METHOD processAI_1(l_layerManager)
ENDCLASS

CREATE CLASS ArtificialIntelligenceInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArtificialIntelligenceInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligenceInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligenceInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ArtificialIntelligenceInterface
   RETURN " IdentifierInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ArtificialIntelligenceInterface
   RETURN Self

    
METHOD processAI_1(l_layerManager) CLASS ArtificialIntelligenceInterface
   Break( JR_AbstractMethod( "processAI" ) )
   RETURN NIL



