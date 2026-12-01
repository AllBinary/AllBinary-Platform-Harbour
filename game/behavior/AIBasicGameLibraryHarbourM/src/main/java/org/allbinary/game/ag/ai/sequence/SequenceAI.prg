// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.sequence
#include "hbclass.ch"

CREATE CLASS SequenceAI INHERIT ArrayAI
   VAR f_index INIT 0
   METHOD initFields_SequenceAI()
   METHOD jinit_SequenceAI_3(l_artificialIntelligenceInterfaceArray, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD next_0()
   METHOD getIndex_0()
   METHOD setIndex_1(l_index)
   METHOD getSelectedArtificialIntelligenceInterface_0()
   METHOD getName_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS SequenceAI_jstatics
   VAR f_SEQUENCE_AI INIT e"Sequence AI"
   METHOD jclinit()
ENDCLASS

FUNCTION SequenceAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SequenceAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SequenceAI_jstatics
   RETURN Self

METHOD initFields_SequenceAI() CLASS SequenceAI
   SequenceAI_jcls()
   RETURN Self

    
METHOD jinit_SequenceAI_3(l_artificialIntelligenceInterfaceArray, l_ownerLayerInterface, l_gameInput) CLASS SequenceAI
        ::ArrayAI:jinit_ArrayAI_3( l_artificialIntelligenceInterfaceArray, l_ownerLayerInterface, l_gameInput )
        ::initFields_SequenceAI()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS SequenceAI
        ::getArtificialIntelligenceInterface_0()[ Self:f_index + 1 ]:processAI_1( l_allBinaryLayerManager )
    RETURN NIL

    
METHOD next_0() CLASS SequenceAI
   LOCAL l_artificialIntelligenceInterface, l_artificialIntelligenceTransitionInterface
        Self:f_index++
        l_artificialIntelligenceInterface := ::getSelectedArtificialIntelligenceInterface_0()
        IF ( l_artificialIntelligenceInterface:getId_0() == ArtificialIntelligence_jcls():f_AI_ID )
            l_artificialIntelligenceTransitionInterface := l_artificialIntelligenceInterface
            l_artificialIntelligenceTransitionInterface:transition_0()
        ENDIF
    RETURN NIL

    
METHOD getIndex_0() CLASS SequenceAI
        RETURN Self:f_index

    
METHOD setIndex_1(l_index) CLASS SequenceAI
        Self:f_index := l_index
    RETURN NIL

    
METHOD getSelectedArtificialIntelligenceInterface_0() CLASS SequenceAI
        RETURN ::getArtificialIntelligenceInterface_0()[ Self:f_index + 1 ]

    
METHOD getName_0() CLASS SequenceAI
        RETURN SequenceAI_jcls():f_SEQUENCE_AI

    
METHOD toString_0() CLASS SequenceAI
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::ArrayAI:toString_0() )
        l_stringBuffer:append_1( e" Selected AI: " )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( ::getSelectedArtificialIntelligenceInterface_0() ) )
        RETURN l_stringBuffer:toString_0()



