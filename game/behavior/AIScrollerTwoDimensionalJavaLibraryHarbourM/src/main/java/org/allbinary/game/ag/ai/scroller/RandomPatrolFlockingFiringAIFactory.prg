// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS RandomPatrolFlockingFiringAIFactory INHERIT JObject
   MESSAGE initFields_RandomPatrolFlockingF_cc71a04b7e METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RandomPatrolFlockingFiringAIFactory_0 METHOD jm2()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS RandomPatrolFlockingFiringAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RandomPatrolFlockingFiringAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RandomPatrolFlockingFiringAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RandomPatrolFlockingFiringAIFactory_jstatics
   RETURN Self

METHOD jm1() CLASS RandomPatrolFlockingFiringAIFactory
   RandomPatrolFlockingFiringAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS RandomPatrolFlockingFiringAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS RandomPatrolFlockingFiringAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RandomPatrolFlockingF_cc71a04b7e()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS RandomPatrolFlockingFiringAIFactory
   LOCAL l_artificialIntelligenceInterface
        l_artificialIntelligenceInterface := JR_NewArray( 2, NIL )
        l_artificialIntelligenceInterface[ 1 ] := RandomPatrolAI():jinit_RandomPatrolAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )
        l_artificialIntelligenceInterface[ 2 ] := TimedFireAI():jinit_TimedFireAI_3( 1800, l_ownerLayerInterface, l_gameInput )
        RETURN ArrayAI():jinit_ArrayAI_3( l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput )



