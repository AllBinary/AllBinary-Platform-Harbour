// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS PacePatrolAIFactory INHERIT JObject
   METHOD initFields_PacePatrolAIFactory()
   METHOD jifaces()
   METHOD jinit_PacePatrolAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS PacePatrolAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PacePatrolAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PacePatrolAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PacePatrolAIFactory_jstatics
   RETURN Self

METHOD initFields_PacePatrolAIFactory() CLASS PacePatrolAIFactory
   PacePatrolAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PacePatrolAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_PacePatrolAIFactory_0() CLASS PacePatrolAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PacePatrolAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS PacePatrolAIFactory
        l_hashtable:put_2( BasePatrolAI_jcls():f_MAX_DISTANCE, SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 220 ) )
        RETURN PacePatrolAI():jinit_PacePatrolAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )



