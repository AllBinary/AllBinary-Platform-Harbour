// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS HorizontalRotationManeuverAIFactory INHERIT JObject
   MESSAGE initFields_HorizontalRotationMan_e43f81b616 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_HorizontalRotationManeuverAIFactory_0 METHOD jm2()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS HorizontalRotationManeuverAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HorizontalRotationManeuverAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HorizontalRotationManeuverAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HorizontalRotationManeuverAIFactory_jstatics
   RETURN Self

METHOD jm1() CLASS HorizontalRotationManeuverAIFactory
   HorizontalRotationManeuverAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS HorizontalRotationManeuverAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS HorizontalRotationManeuverAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HorizontalRotationMan_e43f81b616()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS HorizontalRotationManeuverAIFactory
        RETURN HorizontaRotationManeuverAI():jinit_HorizontaRotationManeuverAI_2( l_ownerLayerInterface, l_gameInput )



