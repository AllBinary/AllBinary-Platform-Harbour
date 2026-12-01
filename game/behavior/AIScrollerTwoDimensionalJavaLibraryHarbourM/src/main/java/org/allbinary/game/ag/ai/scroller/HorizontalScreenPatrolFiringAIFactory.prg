// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS HorizontalScreenPatrolFiringAIFactory INHERIT JObject
   MESSAGE initFields_HorizontalScreenPatro_33380639e2 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_HorizontalScreenPatrolFiri_777003403a METHOD jm2()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS HorizontalScreenPatrolFiringAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HorizontalScreenPatrolFiringAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HorizontalScreenPatrolFiringAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HorizontalScreenPatrolFiringAIFactory_jstatics
   RETURN Self

METHOD jm1() CLASS HorizontalScreenPatrolFiringAIFactory
   HorizontalScreenPatrolFiringAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS HorizontalScreenPatrolFiringAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS HorizontalScreenPatrolFiringAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HorizontalScreenPatro_33380639e2()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS HorizontalScreenPatrolFiringAIFactory
        RETURN HorizontalScreenPatrolAI():jinit_HorizontalScreenPatrolAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )



