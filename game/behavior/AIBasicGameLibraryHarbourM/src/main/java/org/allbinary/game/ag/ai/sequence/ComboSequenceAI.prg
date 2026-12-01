// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.sequence
#include "hbclass.ch"

CREATE CLASS ComboSequenceAI INHERIT SequenceAI
   METHOD initFields_ComboSequenceAI()
   METHOD jinit_ComboSequenceAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS ComboSequenceAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ComboSequenceAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ComboSequenceAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ComboSequenceAI_jstatics
   RETURN Self

METHOD initFields_ComboSequenceAI() CLASS ComboSequenceAI
   ComboSequenceAI_jcls()
   RETURN Self

    
METHOD jinit_ComboSequenceAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) CLASS ComboSequenceAI
        ::SequenceAI:jinit_SequenceAI_3( l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput )
        ::initFields_ComboSequenceAI()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS ComboSequenceAI
   LOCAL l_artificialIntelligenceInterfaceArray, l_size, l_index, jvforN70249
        l_artificialIntelligenceInterfaceArray := ::getArtificialIntelligenceInterface_0()
        l_size := Len( l_artificialIntelligenceInterfaceArray )
        l_index := 0
        jvforN70249 := .T.
        DO WHILE IIF( jvforN70249, ( jvforN70249 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            ::setIndex_1( l_index )
            ::SequenceAI:processAI_1( l_allBinaryLayerManager )
        ENDDO
    RETURN NIL



