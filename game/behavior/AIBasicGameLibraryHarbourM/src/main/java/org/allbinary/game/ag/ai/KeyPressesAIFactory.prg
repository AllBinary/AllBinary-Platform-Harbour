// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS KeyPressesAIFactory INHERIT JObject
   METHOD initFields_KeyPressesAIFactory()
   METHOD jifaces()
   METHOD jinit_KeyPressesAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS KeyPressesAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyPressesAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyPressesAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyPressesAIFactory_jstatics
   RETURN Self

METHOD initFields_KeyPressesAIFactory() CLASS KeyPressesAIFactory
   KeyPressesAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyPressesAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_KeyPressesAIFactory_0() CLASS KeyPressesAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_KeyPressesAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS KeyPressesAIFactory
   LOCAL l_isSingleKeyProcessing
        l_isSingleKeyProcessing := InputFeatureFactory_jcls():getInstance_0():isSingleKeyProcessing_0()
        IF l_isSingleKeyProcessing
            RETURN KeyPressesAI():jinit_KeyPressesAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )
        ELSE
            RETURN MultiKeyPressesAI():jinit_MultiKeyPressesAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )
        ENDIF
    RETURN NIL



