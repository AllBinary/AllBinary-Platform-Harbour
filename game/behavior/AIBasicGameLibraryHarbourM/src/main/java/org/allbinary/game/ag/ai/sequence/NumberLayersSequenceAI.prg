// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.sequence
#include "hbclass.ch"

CREATE CLASS NumberLayersSequenceAI INHERIT SequenceAI
   VAR f_numberOfLayersLeft INIT 0
   METHOD initFields_NumberLayersSequenceAI()
   METHOD jinit_NumberLayersSequenceAI_4(l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS NumberLayersSequenceAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NumberLayersSequenceAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NumberLayersSequenceAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NumberLayersSequenceAI_jstatics
   RETURN Self

METHOD initFields_NumberLayersSequenceAI() CLASS NumberLayersSequenceAI
   NumberLayersSequenceAI_jcls()
   RETURN Self

    
METHOD jinit_NumberLayersSequenceAI_4(l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) CLASS NumberLayersSequenceAI
        ::SequenceAI:jinit_SequenceAI_3( l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput )
        ::initFields_NumberLayersSequenceAI()
        Self:f_numberOfLayersLeft := l_numberOfEnemiesLeft
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS NumberLayersSequenceAI
        IF ( ::getIndex_0() == 0 )
            IF ( l_allBinaryLayerManager:getSize_0() < Self:f_numberOfLayersLeft )
                ::setIndex_1( 1 )
            ENDIF
        ENDIF
        ::SequenceAI:processAI_1( l_allBinaryLayerManager )
    RETURN NIL



