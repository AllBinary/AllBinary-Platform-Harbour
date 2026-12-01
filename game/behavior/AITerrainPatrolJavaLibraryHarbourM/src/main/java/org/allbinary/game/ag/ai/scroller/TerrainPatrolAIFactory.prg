// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS TerrainPatrolAIFactory INHERIT JObject
   METHOD initFields_TerrainPatrolAIFactory()
   METHOD jifaces()
   METHOD jinit_TerrainPatrolAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS TerrainPatrolAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TerrainPatrolAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TerrainPatrolAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TerrainPatrolAIFactory_jstatics
   RETURN Self

METHOD initFields_TerrainPatrolAIFactory() CLASS TerrainPatrolAIFactory
   TerrainPatrolAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS TerrainPatrolAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_TerrainPatrolAIFactory_0() CLASS TerrainPatrolAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TerrainPatrolAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS TerrainPatrolAIFactory
        l_hashtable:put_2( BasePatrolAI_jcls():f_MAX_DISTANCE, SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 220 ) )
        RETURN TerrainPatrolAI():jinit_TerrainPatrolAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )



