// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS NumberOnOwnGroupSequenceAI INHERIT SequenceAI
   VAR f_numberOnSameTeam
   MESSAGE initFields_NumberOnOwnGroupSequenceAI METHOD jm1()
   METHOD jinit_NumberOnOwnGroupSequenceAI_4(l_numberOnSameTeam, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS NumberOnOwnGroupSequenceAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NumberOnOwnGroupSequenceAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NumberOnOwnGroupSequenceAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NumberOnOwnGroupSequenceAI_jstatics
   RETURN Self

METHOD jm1() CLASS NumberOnOwnGroupSequenceAI
   NumberOnOwnGroupSequenceAI_jcls()
   RETURN Self

    
METHOD jinit_NumberOnOwnGroupSequenceAI_4(l_numberOnSameTeam, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) CLASS NumberOnOwnGroupSequenceAI
        ::SequenceAI:jinit_SequenceAI_3( l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput )
        ::initFields_NumberOnOwnGroupSequenceAI()
        Self:f_numberOnSameTeam := l_numberOnSameTeam
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS NumberOnOwnGroupSequenceAI
   LOCAL l_layerInterface, l_index, l_size
        l_layerInterface := ::getOwnerLayerInterface_0()
        l_index := ::getIndex_0()
        IF ( Len( Self:f_numberOnSameTeam ) > l_index )
            l_size := GroupLayerManagerListener_jcls():getInstance_0():getGroupSizeFromInterface_1( l_layerInterface )
            IF ( Self:f_numberOnSameTeam[ l_index + 1 ]:intValue_0() > l_size )
                ::next_0()
            ENDIF
        ENDIF
        ::SequenceAI:processAI_1( l_allBinaryLayerManager )
    RETURN NIL



