// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameInput INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_gameKeyEventList
   VAR f_removalGameKeyEventList
   VAR f_isRemoveDuplicateKeyPresses INIT .F.
   METHOD initFields_GameInput()
   METHOD jinit_GameInput_2(l_gameKeyEventList, l_removalGameKeyEventList)
   METHOD add_1(l_gameKeyEvent)
   METHOD addForRemoval_1(l_gameKeyEvent)
   METHOD isForRemoval_1(l_gameKeyEvent)
   METHOD clear_0()
   METHOD removeNonAIInputGameKeyEvents_0()
   METHOD update_0()
   METHOD getRemovalGameKeyEventList_0()
   METHOD getGameKeyEventList_0()
ENDCLASS

CREATE CLASS GameInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInput_jstatics
   RETURN Self

METHOD initFields_GameInput() CLASS GameInput
   GameInput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GameInput_2(l_gameKeyEventList, l_removalGameKeyEventList) CLASS GameInput
   ::JObject:jinit_JObject_0()
   ::initFields_GameInput()
        Self:f_gameKeyEventList := l_gameKeyEventList
        Self:f_removalGameKeyEventList := l_removalGameKeyEventList
        Self:f_isRemoveDuplicateKeyPresses := Features_jcls():getInstance_0():isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_REMOVE_DUPLICATE_KEY_PRESSES )
   RETURN Self

    
METHOD add_1(l_gameKeyEvent) CLASS GameInput
        IF ( Self:f_isRemoveDuplicateKeyPresses .AND. Self:f_gameKeyEventList:contains_1( l_gameKeyEvent ) )
            RETURN NIL
        ENDIF
        IF ( l_gameKeyEvent != NIL )
            Self:f_gameKeyEventList:add_1( l_gameKeyEvent )
        ELSE
            Self:f_logUtil:putF_3( e"Danger Passed Null GameKeyEvent", Self, Self:f_commonStrings:f_ADD )
        ENDIF
    RETURN NIL

    
METHOD addForRemoval_1(l_gameKeyEvent) CLASS GameInput
        Self:f_removalGameKeyEventList:add_1( l_gameKeyEvent )
    RETURN NIL

    
METHOD isForRemoval_1(l_gameKeyEvent) CLASS GameInput
        RETURN Self:f_removalGameKeyEventList:contains_1( l_gameKeyEvent )

    
METHOD clear_0() CLASS GameInput
        Self:f_gameKeyEventList:clear_0()
    RETURN NIL

    
METHOD removeNonAIInputGameKeyEvents_0() CLASS GameInput
   LOCAL l_list, l_gameKeyEvent, l_index
        l_list := Self:f_gameKeyEventList
        l_gameKeyEvent := NIL
        l_index := l_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_gameKeyEvent := l_list:f_objectArray[ l_index + 1 ]
            IF ( l_gameKeyEvent:getSourceId_0() != 1 )
                l_list:removeAt_1( l_index )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD update_0() CLASS GameInput
   LOCAL l_removeList, l_list, l_size, l_index, jvforN69399, l_anyType, l_index2
        l_removeList := Self:f_removalGameKeyEventList
        l_list := Self:f_gameKeyEventList
        l_size := l_removeList:size_0()
        l_index := 0
        jvforN69399 := .T.
        DO WHILE IIF( jvforN69399, ( jvforN69399 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := l_removeList:f_objectArray[ l_index + 1 ]
            l_index2 := l_list:size_0()
            DO WHILE ( ( ( --l_index2 ) >= 0 ) )
                IF ( JR_Eq( l_list:f_objectArray[ l_index2 + 1 ], l_anyType ) )
                    l_list:removeAt_1( l_index2 )
                ENDIF
            ENDDO
        ENDDO
        l_removeList:clear_0()
    RETURN NIL

    
METHOD getRemovalGameKeyEventList_0() CLASS GameInput
        RETURN Self:f_removalGameKeyEventList

    
METHOD getGameKeyEventList_0() CLASS GameInput
        RETURN Self:f_gameKeyEventList



