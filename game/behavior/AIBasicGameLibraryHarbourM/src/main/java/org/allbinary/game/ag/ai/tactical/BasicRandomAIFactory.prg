// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.tactical
#include "hbclass.ch"

CREATE CLASS BasicRandomAIFactory INHERIT JObject
   METHOD initFields_BasicRandomAIFactory()
   METHOD jifaces()
   METHOD jinit_BasicRandomAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS BasicRandomAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicRandomAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicRandomAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicRandomAIFactory_jstatics
   RETURN Self

METHOD initFields_BasicRandomAIFactory() CLASS BasicRandomAIFactory
   BasicRandomAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicRandomAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_BasicRandomAIFactory_0() CLASS BasicRandomAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicRandomAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS BasicRandomAIFactory
   LOCAL l_visitor, l_inputProbability
        l_visitor := l_hashtable:get_1( BasicAI_jcls():f_AI_VISITOR )
        IF ( l_visitor == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Visitor Provided" ) ) )
        ENDIF
        l_inputProbability := l_hashtable:get_1( InputProbability_jcls():f_INPUT_PROBABILITY )
        RETURN BasicRandomAI():jinit_BasicRandomAI_4( l_ownerLayerInterface, l_gameInput, l_inputProbability, l_visitor )



