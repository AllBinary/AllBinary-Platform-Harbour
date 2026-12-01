// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS MultiKeyPressesAI INHERIT KeyPressesAI
   VAR f_toggleTimeHelper
   VAR f_gameTickTimeDelayHelper
   METHOD initFields_MultiKeyPressesAI()
   METHOD jinit_MultiKeyPressesAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD update_0()
   METHOD toggle_0()
   METHOD disable_0()
   METHOD enable_0()
ENDCLASS

CREATE CLASS MultiKeyPressesAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultiKeyPressesAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultiKeyPressesAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultiKeyPressesAI_jstatics
   RETURN Self

METHOD initFields_MultiKeyPressesAI() CLASS MultiKeyPressesAI
   MultiKeyPressesAI_jcls()
    ::f_toggleTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 600 )
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_MultiKeyPressesAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS MultiKeyPressesAI
        ::KeyPressesAI:jinit_KeyPressesAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )
        ::initFields_MultiKeyPressesAI()
        ::update_0()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS MultiKeyPressesAI
    RETURN NIL

    
METHOD update_0() CLASS MultiKeyPressesAI
   LOCAL l_gameInput, l_keys, l_size, l_index, jvforN71791, l_key, jvforN71570
        l_gameInput := ::getGameInput_0()
        l_keys := Self:f_keys
        l_size := Len( l_keys )
        IF ::isOn_0()
            l_index := 0
            jvforN71791 := .T.
            DO WHILE IIF( jvforN71791, ( jvforN71791 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_key := l_keys[ l_index + 1 ]:intValue_0()
                IF ( l_key != JR_I32( - ( 1 ) ) )
                    l_gameInput:add_1( Self:f_gameKeyEventFactory:getInstanceForKey_2( Self, l_key ) )
                ENDIF
            ENDDO
        ELSE
            l_index := 0
            jvforN71570 := .T.
            DO WHILE IIF( jvforN71570, ( jvforN71570 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_key := l_keys[ l_index + 1 ]:intValue_0()
                IF ( l_key != JR_I32( - ( 1 ) ) )
                    l_gameInput:addForRemoval_1( Self:f_gameKeyEventFactory:getInstanceForKey_2( Self, l_key ) )
                ENDIF
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD toggle_0() CLASS MultiKeyPressesAI
        IF Self:f_toggleTimeHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime )
            ::KeyPressesAI:toggle_0()
            ::update_0()
        ENDIF
    RETURN NIL

    
METHOD disable_0() CLASS MultiKeyPressesAI
        IF Self:f_toggleTimeHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime )
            ::KeyPressesAI:disable_0()
            ::update_0()
        ENDIF
    RETURN NIL

    
METHOD enable_0() CLASS MultiKeyPressesAI
        IF Self:f_toggleTimeHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime )
            ::KeyPressesAI:enable_0()
            ::update_0()
        ENDIF
    RETURN NIL



