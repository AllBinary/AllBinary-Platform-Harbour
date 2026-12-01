// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS NullAIFactory INHERIT JObject
   METHOD initFields_NullAIFactory()
   METHOD jifaces()
   METHOD jinit_NullAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS NullAIFactory_jstatics
   VAR f_NULL_AI
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullAIFactory_jstatics
    ::f_NULL_AI := NullAI():jinit_NullAI_0()
   RETURN Self

METHOD initFields_NullAIFactory() CLASS NullAIFactory
   NullAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS NullAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_NullAIFactory_0() CLASS NullAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NullAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS NullAIFactory
        RETURN NullAIFactory_jcls():f_NULL_AI

    
METHOD getInstance_0() CLASS NullAIFactory_jstatics
        RETURN NullAIFactory_jcls():f_NULL_AI



