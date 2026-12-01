// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.tactical
#include "hbclass.ch"

CREATE CLASS HorizontalManeuverAIFactory INHERIT JObject
   MESSAGE initFields_HorizontalManeuverAIFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_HorizontalManeuverAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS HorizontalManeuverAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HorizontalManeuverAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HorizontalManeuverAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HorizontalManeuverAIFactory_jstatics
   RETURN Self

METHOD jm1() CLASS HorizontalManeuverAIFactory
   HorizontalManeuverAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS HorizontalManeuverAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_HorizontalManeuverAIFactory_0() CLASS HorizontalManeuverAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HorizontalManeuverAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS HorizontalManeuverAIFactory
        RETURN HorizontalManeuverAI():jinit_HorizontalManeuverAI_2( l_ownerLayerInterface, l_gameInput )



