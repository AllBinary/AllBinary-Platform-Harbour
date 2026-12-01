// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.tactical
#include "hbclass.ch"

CREATE CLASS BasicRandomAI INHERIT BasicAI
   VAR f_i_random INIT 0
   VAR f_inputProbability
   VAR f_visitor
   VAR f_keyArray
   VAR f_myRandomFactory
   METHOD initFields_BasicRandomAI()
   METHOD jinit_BasicRandomAI_4(l_ownerLayerInterface, l_gameInput, l_inputProbability, l_visitor)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS BasicRandomAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicRandomAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicRandomAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicRandomAI_jstatics
   RETURN Self

METHOD initFields_BasicRandomAI() CLASS BasicRandomAI
   BasicRandomAI_jcls()
    ::f_i_random := 0
    ::f_keyArray := { Canvas_jcls():f_UP, Canvas_jcls():f_DOWN, Canvas_jcls():f_LEFT, Canvas_jcls():f_RIGHT, Canvas_jcls():f_KEY_NUM1, Canvas_jcls():f_KEY_NUM7, Canvas_jcls():f_KEY_NUM9 }
    ::f_myRandomFactory := MyRandomFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicRandomAI_4(l_ownerLayerInterface, l_gameInput, l_inputProbability, l_visitor) CLASS BasicRandomAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_BasicRandomAI()
        Self:f_inputProbability := l_inputProbability
        Self:f_visitor := l_visitor
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS BasicRandomAI
   LOCAL l_repeat, l_repeatLikelyhoodIntegerArray, l_likelyhoodIntegerArray, l_size, l_likelyhoodIntegerKeyArray, l_index, jvforN78221, l_key
        IF Self:f_inputProbability:getTimeDelayHelper_0():isTime_1( GameTickTimeDelayHelperFactory_jcls():getInstance_0():f_startTime )
            Self:f_i_random := Self:f_myRandomFactory:getAbsoluteNextInt_1( Self:f_inputProbability:getMax_0() )
            l_repeat := .F.
            l_repeatLikelyhoodIntegerArray := Self:f_inputProbability:getRepeatLikelyhoodIntegerArray_0()
            IF ( ( ::getLastKey_0() != JR_I32( - ( 1 ) ) ) .AND. ( l_repeatLikelyhoodIntegerArray[ ::getLastKey_0() + 1 ]:intValue_0() >= Self:f_i_random ) )
                l_repeat := .T.
            ENDIF
            IF ( ! l_repeat )
                l_likelyhoodIntegerArray := Self:f_inputProbability:getLikelyhoodIntegerArray_0()
                Self:f_i_random := Self:f_myRandomFactory:getAbsoluteNextInt_1( Self:f_inputProbability:getMax_0() )
                l_size := Len( Self:f_keyArray )
                l_likelyhoodIntegerKeyArray := NIL
                l_index := 0
                jvforN78221 := .T.
                DO WHILE IIF( jvforN78221, ( jvforN78221 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_key := Self:f_keyArray[ l_index + 1 ]
                    l_likelyhoodIntegerKeyArray := l_likelyhoodIntegerArray[ l_key + 1 ]
                    IF ( ( Len( l_likelyhoodIntegerArray ) >= l_key ) .AND. ( l_likelyhoodIntegerKeyArray[ 1 ] != NIL ) )
                        IF ( ( Self:f_i_random >= l_likelyhoodIntegerKeyArray[ 1 ]:intValue_0() ) .AND. ( Self:f_i_random < l_likelyhoodIntegerKeyArray[ 2 ]:intValue_0() ) )
                            ::setLastKey_1( l_key )
                            EXIT
                        ENDIF
                    ENDIF
                ENDDO
            ENDIF
            Self:f_visitor:visit_1( Self )
        ENDIF
    RETURN NIL



