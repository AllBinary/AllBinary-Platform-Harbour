// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS NumberOnOwnGroupSequenceAIFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_NumberOnOwnGroupSequenceAIFactory METHOD jm1()
   MESSAGE jinit_NumberOnOwnGroupSequenceAIFactory_0 METHOD jm2()
   METHOD getInstance_4(l_hashtable, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS NumberOnOwnGroupSequenceAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NumberOnOwnGroupSequenceAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NumberOnOwnGroupSequenceAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NumberOnOwnGroupSequenceAIFactory_jstatics
   RETURN Self

METHOD jm1() CLASS NumberOnOwnGroupSequenceAIFactory
   NumberOnOwnGroupSequenceAIFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS NumberOnOwnGroupSequenceAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NumberOnOwnGroupSequenceAIFactory()
   RETURN Self

    
METHOD getInstance_4(l_hashtable, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) CLASS NumberOnOwnGroupSequenceAIFactory
   LOCAL l_integerArray, l_list, l_index, jvforN71224, l_integerCanBeNull, l_stringBuffer, l_commonStrings, l_numberOnSameTeam, jvforN71988
        l_integerArray := NumberInSameGroupSequence_jcls():getInstance_0():f_NUMBER_ON_SAME_TEAM_SEQUENCE
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_index := 0
        jvforN71224 := .T.
        DO WHILE IIF( jvforN71224, ( jvforN71224 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_integerArray ) ) )
            l_integerCanBeNull := l_hashtable:get_1( l_integerArray[ l_index + 1 ] )
            IF ( l_integerCanBeNull == NIL )
                EXIT
            ENDIF
            l_list:add_1( l_integerCanBeNull )
        ENDDO
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Total AI Properties: " )
        l_stringBuffer:appendint_1( l_list:size_0() )
        l_stringBuffer:append_1( e" == Total AI: " )
        l_stringBuffer:appendint_1( Len( l_artificialIntelligenceInterface ) )
        l_stringBuffer:append_1( e" + 1" )
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_commonStrings:f_GET_INSTANCE )
        IF ( JR_I32( Len( l_artificialIntelligenceInterface ) - 1 ) > l_list:size_0() )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not enough AI properties." ) ) )
        ENDIF
        IF ( JR_I32( Len( l_artificialIntelligenceInterface ) - 1 ) < l_list:size_0() )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Too Many AI properties." ) ) )
        ENDIF
        l_numberOnSameTeam := JR_NewArray( l_list:size_0(), NIL )
        l_index := 0
        jvforN71988 := .T.
        DO WHILE IIF( jvforN71988, ( jvforN71988 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_numberOnSameTeam ) ) )
            l_numberOnSameTeam[ l_index + 1 ] := l_list:f_objectArray[ l_index + 1 ]
        ENDDO
        RETURN NumberOnOwnGroupSequenceAI():jinit_NumberOnOwnGroupSequenceAI_4( l_numberOnSameTeam, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput )



