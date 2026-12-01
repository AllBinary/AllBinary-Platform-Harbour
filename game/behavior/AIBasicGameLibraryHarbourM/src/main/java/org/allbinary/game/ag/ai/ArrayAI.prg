// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS ArrayAI INHERIT BasicAI
   VAR f_artificialIntelligenceInterfaceArray
   METHOD initFields_ArrayAI()
   METHOD jinit_ArrayAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD getArtificialIntelligenceInterface_0()
ENDCLASS

CREATE CLASS ArrayAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArrayAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArrayAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArrayAI_jstatics
   RETURN Self

METHOD initFields_ArrayAI() CLASS ArrayAI
   ArrayAI_jcls()
   RETURN Self

    
METHOD jinit_ArrayAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) CLASS ArrayAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_ArrayAI()
        Self:f_artificialIntelligenceInterfaceArray := l_artificialIntelligenceInterface
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS ArrayAI
   LOCAL l_size, l_index, jvforN70199
        l_size := Len( Self:f_artificialIntelligenceInterfaceArray )
        l_index := 0
        jvforN70199 := .T.
        DO WHILE IIF( jvforN70199, ( jvforN70199 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_artificialIntelligenceInterfaceArray[ l_index + 1 ]:processAI_1( l_allBinaryLayerManager )
        ENDDO
    RETURN NIL

    
METHOD getArtificialIntelligenceInterface_0() CLASS ArrayAI
        RETURN Self:f_artificialIntelligenceInterfaceArray



