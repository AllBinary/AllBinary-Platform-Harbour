// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS UpDownVectorAIFactory INHERIT JObject
   METHOD initFields_UpDownVectorAIFactory()
   METHOD jifaces()
   METHOD jinit_UpDownVectorAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS UpDownVectorAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpDownVectorAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpDownVectorAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpDownVectorAIFactory_jstatics
   RETURN Self

METHOD initFields_UpDownVectorAIFactory() CLASS UpDownVectorAIFactory
   UpDownVectorAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS UpDownVectorAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_UpDownVectorAIFactory_0() CLASS UpDownVectorAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UpDownVectorAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS UpDownVectorAIFactory
        RETURN UpDownVectorAI():jinit_UpDownVectorAI_2( l_ownerLayerInterface, l_gameInput )



