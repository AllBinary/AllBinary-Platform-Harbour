// Generated Code Do Not Modify
// package org.allbinary.game.paint.help
#include "hbclass.ch"

CREATE CLASS BasicInputMappingHelpPaintable INHERIT HelpPaintable
   VAR f_gameInputMappingArray
   VAR f_NONE
   MESSAGE initFields_BasicInputMappingHelpPaintable METHOD jm1()
   MESSAGE jinit_BasicInputMappingHelpPaintable_2 METHOD jm2(l_gameInputMappingArray, l_basicColor)
   METHOD update_2(l_selectedGameKey, l_selectedInput)
   METHOD get_1(l_keyList)
ENDCLASS

CREATE CLASS BasicInputMappingHelpPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicInputMappingHelpPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicInputMappingHelpPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicInputMappingHelpPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS BasicInputMappingHelpPaintable
   BasicInputMappingHelpPaintable_jcls()
    ::f_NONE := GameKeyFactory_jcls():getInstance_0():f_NONE
   RETURN Self

    
METHOD jm2(l_gameInputMappingArray, l_basicColor) CLASS BasicInputMappingHelpPaintable
        ::HelpPaintable:jinit_HelpPaintable_3( e"Help Screen", BasicColorFactory_jcls():getInstance_0():f_BLACK, l_basicColor )
        ::initFields_BasicInputMappingHelpPaintable()
        Self:f_gameInputMappingArray := l_gameInputMappingArray
        ::update_2( Self:f_NONE, Self:f_NONE )
   RETURN Self

    
METHOD update_2(l_selectedGameKey, l_selectedInput) CLASS BasicInputMappingHelpPaintable
   LOCAL l_gameKeyMapping, l_EQUAL, l_stringMaker, l_size, l_keyInfo, l_gameInputMapping, l_gameKey, l_list, l_index, jvforN69670
        l_gameKeyMapping := PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0()
        l_EQUAL := e" = "
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_size := Len( Self:f_gameInputMappingArray )
        l_keyInfo := JR_NewArray( l_size, NIL )
        l_gameInputMapping := NIL
        l_gameKey := NIL
        l_list := NIL
        l_index := 0
        jvforN69670 := .T.
        DO WHILE IIF( jvforN69670, ( jvforN69670 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_gameInputMapping := Self:f_gameInputMappingArray[ l_index + 1 ]
            l_gameKey := l_gameInputMapping:getGameKey_0()
            l_list := l_gameKeyMapping:getInputMapping_0():getMappedInput_1( l_gameKey )
            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
            l_keyInfo[ l_index + 1 ] := l_stringMaker:append_1( l_gameInputMapping:getName_0() ):append_1( l_EQUAL ):append_1( ::get_1( l_list ) ):toString_0()
        ENDDO
        ::HelpPaintable:setInputInfoP_1( l_keyInfo )
    RETURN NIL

    
METHOD get_1(l_keyList) CLASS BasicInputMappingHelpPaintable
   LOCAL l_commonSeps, l_stringBuffer, l_AND, l_key, l_size, l_index, jvforN70346
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_AND := e"and "
        l_key := NIL
        l_size := l_keyList:size_0()
        l_index := 0
        jvforN70346 := .T.
        DO WHILE IIF( jvforN70346, ( jvforN70346 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_key := l_keyList:f_objectArray[ l_index + 1 ]
            l_stringBuffer:append_1( l_key:getName_0() )
            IF ( JR_I32( l_index + 1 ) < l_keyList:size_0() )
                IF ( l_keyList:size_0() == 2 )
                    l_stringBuffer:append_1( l_commonSeps:f_SPACE ):append_1( l_AND )
                ELSE
                    IF ( JR_I32( l_index + 2 ) == l_keyList:size_0() )
                        l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
                        l_stringBuffer:append_1( l_AND )
                    ELSE
                        l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
                    ENDIF
                ENDIF
            ENDIF
        ENDDO
        RETURN l_stringBuffer:toString_0()



