// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS SpinnerAIFactory INHERIT JObject
   METHOD initFields_SpinnerAIFactory()
   METHOD jifaces()
   METHOD jinit_SpinnerAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS SpinnerAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpinnerAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpinnerAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpinnerAIFactory_jstatics
   RETURN Self

METHOD initFields_SpinnerAIFactory() CLASS SpinnerAIFactory
   SpinnerAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS SpinnerAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_SpinnerAIFactory_0() CLASS SpinnerAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SpinnerAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS SpinnerAIFactory
   LOCAL l_direction
        l_direction := { Canvas_jcls():f_LEFT }
        RETURN SpinnerAI():jinit_SpinnerAI_3( l_direction, l_ownerLayerInterface, l_gameInput )



