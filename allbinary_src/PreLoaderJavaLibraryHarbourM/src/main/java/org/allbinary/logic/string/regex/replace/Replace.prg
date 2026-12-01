// Generated Code Do Not Modify
// package org.allbinary.logic.string.regex.replace
#include "hbclass.ch"

CREATE CLASS Replace INHERIT JObject
   VAR f_logUtil
   VAR f_j2seUtil
   VAR f_REPLACERS_
   VAR f_ALL
   VAR f_FOUND_KEY
   VAR f_hashMap
   METHOD initFields_Replace()
   METHOD jinit_Replace_2_String_String(l_key, l_value)
   METHOD jinit_Replace_2_StringA_StringA(l_keys, l_values)
   METHOD jinit_Replace_1(l_hashMap)
   METHOD all_1(l_replace)
   METHOD upTo_2(l_replace, l_total)
   METHOD line_1(l_replace)
   METHOD jinit_Replace_2(a1, a2)
ENDCLASS

CREATE CLASS Replace_jstatics
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION Replace_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Replace_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Replace_jstatics
   RETURN Self

METHOD initFields_Replace() CLASS Replace
   Replace_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_j2seUtil := J2SEUtil_jcls():getInstance_0()
    ::f_REPLACERS_ := e"Replacers: "
    ::f_ALL := e"all"
    ::f_FOUND_KEY := e"found key total: "
   RETURN Self

    
METHOD jinit_Replace_2_String_String(l_key, l_value) CLASS Replace
   ::JObject:jinit_JObject_0()
   ::initFields_Replace()
        Self:f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        Self:f_hashMap:put_2( { l_key }, { l_value } )
   RETURN Self

    
METHOD jinit_Replace_2_StringA_StringA(l_keys, l_values) CLASS Replace
   ::JObject:jinit_JObject_0()
   ::initFields_Replace()
        Self:f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        Self:f_hashMap:put_2( l_keys, l_values )
   RETURN Self

    
METHOD jinit_Replace_1(l_hashMap) CLASS Replace
   ::JObject:jinit_JObject_0()
   ::initFields_Replace()
        Self:f_hashMap := l_hashMap
   RETURN Self

    
METHOD all_1(l_replace) CLASS Replace
        RETURN ::upTo_2( l_replace, Integer_jcls():f_MIN_VALUE )

    
METHOD upTo_2(l_replace, l_total) CLASS Replace
   LOCAL l_newStringBuffer, l_totalNumberOfReplaces, l_keys, l_values, l_keyArray, l_size, l_index2, jvforN70844, l_foundTotal, l_index, l_nextKey, l_end, l_nextSecondKey, l_begin2, l_begin, l_end2
        l_newStringBuffer := StringMaker():jinit_StringMaker_0()
        l_totalNumberOfReplaces := 0
        l_keys := NIL
        l_values := NIL
        l_keyArray := Self:f_j2seUtil:getHashMapAsArray_1( Self:f_hashMap )
        l_size := Len( l_keyArray )
        l_index2 := 0
        jvforN70844 := .T.
        DO WHILE IIF( jvforN70844, ( jvforN70844 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size ) )
            l_keys := l_keyArray[ l_index2 + 1 ]
            l_values := Self:f_hashMap:get_1( l_keys )
            l_foundTotal := 0
            l_index := 0
            l_nextKey := NIL
            l_end := 0
            l_nextSecondKey := NIL
            l_begin2 := 0
            DO WHILE ( l_index < l_replace:length_0() )
                l_begin := l_replace:indexOf_2( l_keys[ 1 ], l_index )
                IF ( l_begin != JR_I32( - ( 1 ) ) )
                    l_foundTotal++
                    IF ( JR_IRem( l_foundTotal, 100 ) == 0 )
                        System_jcls():f_out:println_1( ( Self:f_FOUND_KEY + JR_Str( l_foundTotal ) ) )
                    ENDIF
                    l_nextKey := l_keys[ 1 ]
                    l_end := JR_I32( l_begin + l_nextKey:length_0() )
                    l_newStringBuffer:delete_2( 0, l_newStringBuffer:length_0() )
                    l_newStringBuffer:append_1( l_replace:substring_2( 0, l_begin ) )
                    l_newStringBuffer:append_1( l_values[ 1 ] )
                    l_index := l_newStringBuffer:length_0()
                    l_newStringBuffer:append_1( l_replace:substring_2( l_end, l_replace:length_0() ) )
                    l_replace := l_newStringBuffer:toString_0()
                    IF ( Len( l_keys ) > 1 )
                        l_nextSecondKey := l_keys[ 2 ]
                        l_begin2 := l_replace:indexOf_2( l_nextSecondKey, l_index )
                        IF ( l_begin2 != JR_I32( - ( 1 ) ) )
                            l_end2 := JR_I32( l_begin2 + l_nextSecondKey:length_0() )
                            l_newStringBuffer:delete_2( 0, l_newStringBuffer:length_0() )
                            l_newStringBuffer:append_1( l_replace:substring_2( 0, l_begin2 ) )
                            l_newStringBuffer:append_1( l_values[ 2 ] )
                            l_index := l_newStringBuffer:length_0()
                            l_newStringBuffer:append_1( l_replace:substring_2( l_end2, l_replace:length_0() ) )
                            l_replace := l_newStringBuffer:toString_0()
                        ENDIF
                    ENDIF
                    l_totalNumberOfReplaces++
                    IF ( ( l_total != Integer_jcls():f_MIN_VALUE ) .AND. ( l_totalNumberOfReplaces >= l_total ) )
                        EXIT
                    ENDIF
                ELSE
                    EXIT
                ENDIF
            ENDDO
        ENDDO
        IF ( l_totalNumberOfReplaces > 0 )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_REPLACE )
                Self:f_logUtil:putF_3( ( e"Total Number Of Replaces: " + JR_Str( l_totalNumberOfReplaces ) ), Self, Self:f_ALL )
            ENDIF
        ENDIF
        RETURN l_replace

    
METHOD line_1(l_replace) CLASS Replace
   LOCAL l_newStringBuffer, l_totalNumberOfReplaces, l_key, l_value, l_keyArray, l_size, l_index2, jvforN72853, l_index, l_begin, l_end
        l_newStringBuffer := StringMaker():jinit_StringMaker_0()
        l_totalNumberOfReplaces := 0
        l_key := NIL
        l_value := NIL
        l_keyArray := Self:f_j2seUtil:getHashMapAsArray_1( Self:f_hashMap )
        l_size := Len( l_keyArray )
        l_index2 := 0
        jvforN72853 := .T.
        DO WHILE IIF( jvforN72853, ( jvforN72853 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size ) )
            l_key := l_keyArray[ l_index2 + 1 ]
            l_value := Self:f_hashMap:get_1( l_key )
            l_index := 0
            DO WHILE ( l_index < l_replace:length_0() )
                l_newStringBuffer:delete_2( 0, l_newStringBuffer:length_0() )
                l_begin := l_replace:indexOf_2( l_key, l_index )
                IF ( l_begin != JR_I32( - ( 1 ) ) )
                    System_jcls():f_out:println_1( Self:f_FOUND_KEY )
                    l_end := JR_I32( l_replace:indexOf_2( 10, JR_I32( l_begin + l_key:length_0() ) ) + 1 )
                    IF ( l_end >= 0 )
                        l_newStringBuffer:append_1( l_replace:substring_2( 0, l_begin ) )
                        l_index := l_newStringBuffer:length_0()
                        l_newStringBuffer:append_1( l_replace:substring_2( l_end, l_replace:length_0() ) )
                        l_replace := l_newStringBuffer:toString_0()
                        l_totalNumberOfReplaces++
                    ENDIF
                ELSE
                    EXIT
                ENDIF
            ENDDO
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_REPLACE )
            Self:f_logUtil:putF_3( ( e"Total Number Of Replaces: " + JR_Str( l_totalNumberOfReplaces ) ), Self, Self:f_ALL )
        ENDIF
        RETURN l_replace

    
METHOD main_1(l_args) CLASS Replace_jstatics
   LOCAL l_stringUtil, l_appUrlGlobals, l_testString, l_replace, l_replaceCat, jvcN73811, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringUtil := StringUtil_jcls():getInstance_0()
            l_appUrlGlobals := AppUrlGlobals():jinit_AppUrlGlobals_0()
            l_appUrlGlobals:setWebappPath_1( e"G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools" )
            URLGLOBALS_jcls():init_1( l_appUrlGlobals )
            l_testString := e"\"super gun\" big tank \"goodgunriflegun"
            l_replace := Replace():jinit_Replace_2( e"gun", e"abcdefghijklmnopqrstuxwxyzabcdef_59e1d5e403" )
            System_jcls():f_out:println_1( ( e"Old String: " + l_testString ) )
            l_testString := l_replace:all_1( l_testString )
            System_jcls():f_out:println_1( ( e"New String: " + l_testString ) )
            l_replaceCat := Replace():jinit_Replace_2( e"abcdefghijklmnopqrstuxwxyzabcdef_59e1d5e403", l_stringUtil:f_EMPTY_STRING )
            l_testString := l_replaceCat:all_1( l_testString )
            System_jcls():f_out:println_1( ( e"New String: " + l_testString ) )
        RECOVER USING jvcN73811
            IF ValType( jvcN73811 ) != "C"
                jvcN73811 := JR_Caught( jvcN73811 )
                IF JR_InstanceOf( jvcN73811, "Exception" )
                l_e := jvcN73811
                ELSE
                    Break( jvcN73811 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL


METHOD jinit_Replace_2(a1, a2) CLASS Replace
    IF JR_IsStr(a1) .AND. JR_IsStr(a2)
        RETURN ::jinit_Replace_2_String_String(a1, a2)
    ENDIF
    IF JR_IsArr(a1) .AND. JR_IsArr(a2)
        RETURN ::jinit_Replace_2_StringA_StringA(a1, a2)
    ENDIF
    RETURN ::jinit_Replace_2_String_String(a1, a2)


