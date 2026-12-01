// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS LurchRotationAIFactory INHERIT JObject
   METHOD initFields_LurchRotationAIFactory()
   METHOD jifaces()
   METHOD jinit_LurchRotationAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS LurchRotationAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LurchRotationAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LurchRotationAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LurchRotationAIFactory_jstatics
   RETURN Self

METHOD initFields_LurchRotationAIFactory() CLASS LurchRotationAIFactory
   LurchRotationAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS LurchRotationAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_LurchRotationAIFactory_0() CLASS LurchRotationAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LurchRotationAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS LurchRotationAIFactory
        RETURN LurchRotationAI():jinit_LurchRotationAI_2( l_ownerLayerInterface, l_gameInput )



