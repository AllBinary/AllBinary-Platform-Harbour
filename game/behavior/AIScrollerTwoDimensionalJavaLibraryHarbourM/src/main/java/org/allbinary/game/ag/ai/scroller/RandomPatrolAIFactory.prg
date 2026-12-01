// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS RandomPatrolAIFactory INHERIT JObject
   METHOD initFields_RandomPatrolAIFactory()
   METHOD jifaces()
   METHOD jinit_RandomPatrolAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS RandomPatrolAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RandomPatrolAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RandomPatrolAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RandomPatrolAIFactory_jstatics
   RETURN Self

METHOD initFields_RandomPatrolAIFactory() CLASS RandomPatrolAIFactory
   RandomPatrolAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS RandomPatrolAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_RandomPatrolAIFactory_0() CLASS RandomPatrolAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RandomPatrolAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS RandomPatrolAIFactory
        RETURN RandomPatrolAI():jinit_RandomPatrolAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )



