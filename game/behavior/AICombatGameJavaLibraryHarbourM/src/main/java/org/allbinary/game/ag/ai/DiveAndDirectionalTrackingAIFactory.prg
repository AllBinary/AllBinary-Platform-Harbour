// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS DiveAndDirectionalTrackingAIFactory INHERIT JObject
   MESSAGE initFields_DiveAndDirectionalTra_9f0a68b2b3 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_DiveAndDirectionalTrackingAIFactory_0 METHOD jm2()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS DiveAndDirectionalTrackingAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DiveAndDirectionalTrackingAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DiveAndDirectionalTrackingAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DiveAndDirectionalTrackingAIFactory_jstatics
   RETURN Self

METHOD jm1() CLASS DiveAndDirectionalTrackingAIFactory
   DiveAndDirectionalTrackingAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS DiveAndDirectionalTrackingAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS DiveAndDirectionalTrackingAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DiveAndDirectionalTra_9f0a68b2b3()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS DiveAndDirectionalTrackingAIFactory
   LOCAL l_visitorCanBeNull, l_hashtable2, l_artificialIntelligenceInterface
        l_visitorCanBeNull := l_hashtable:get_1( BasicAI_jcls():f_AI_VISITOR )
        IF ( l_visitorCanBeNull == NIL )
            l_visitorCanBeNull := ThrustAIVisitorFactory_jcls():getInstance_0()
        ENDIF
        l_hashtable2 := BasicProbabilityAIDataFactory():jinit_BasicProbabilityAIDataFactory_0():getInstance_0()
        l_hashtable2:put_2( BasicAI_jcls():f_AI_VISITOR, LastKeyAIVisitorFactory_jcls():getInstance_0() )
        l_artificialIntelligenceInterface := BasicRandomAIFactory():jinit_BasicRandomAIFactory_0():getInstance_3( l_hashtable2, l_ownerLayerInterface, l_gameInput )
        RETURN DiveAndDirectionalTrackingAI():jinit_DiveAndDirectionalTrackingAI_4( l_ownerLayerInterface, l_artificialIntelligenceInterface, l_gameInput, l_visitorCanBeNull )



