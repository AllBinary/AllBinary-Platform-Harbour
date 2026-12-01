// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.sequence
#include "hbclass.ch"

CREATE CLASS NumberLayersSequenceAIFactory INHERIT JObject
   MESSAGE initFields_NumberLayersSequenceAIFactory METHOD jm1()
   MESSAGE jinit_NumberLayersSequenceAIFactory_0 METHOD jm2()
   METHOD getInstance_4(l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS NumberLayersSequenceAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NumberLayersSequenceAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NumberLayersSequenceAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NumberLayersSequenceAIFactory_jstatics
   RETURN Self

METHOD jm1() CLASS NumberLayersSequenceAIFactory
   NumberLayersSequenceAIFactory_jcls()
   RETURN Self

METHOD jm2() CLASS NumberLayersSequenceAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NumberLayersSequenceAIFactory()
   RETURN Self

    
METHOD getInstance_4(l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) CLASS NumberLayersSequenceAIFactory
        RETURN NumberLayersSequenceAI():jinit_NumberLayersSequenceAI_4( l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput )



