// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS HashtableUtil INHERIT JObject
   VAR f_enumerationUtil
   METHOD initFields_HashtableUtil()
   METHOD jinit_HashtableUtil_0()
   METHOD putAll_2(l_fromHashtable, l_hashtable)
   METHOD getKeysAsArray_1(l_hashtable)
   METHOD getKeysAsList_1(l_hashtable)
ENDCLASS

CREATE CLASS HashtableUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HashtableUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HashtableUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HashtableUtil_jstatics
    ::f_instance := HashtableUtil():jinit_HashtableUtil_0()
   RETURN Self

METHOD initFields_HashtableUtil() CLASS HashtableUtil
   HashtableUtil_jcls()
    ::f_enumerationUtil := EnumerationUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_HashtableUtil_0() CLASS HashtableUtil
   ::JObject:jinit_JObject_0()
   ::initFields_HashtableUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS HashtableUtil_jstatics
        RETURN HashtableUtil_jcls():f_instance

    
METHOD putAll_2(l_fromHashtable, l_hashtable) CLASS HashtableUtil
   LOCAL l_enumeration, l_keyCanBeNull, l_valueCanBeNull
        l_enumeration := l_fromHashtable:keys_0()
        l_keyCanBeNull := NIL
        l_valueCanBeNull := NIL
        DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
            l_keyCanBeNull := Self:f_enumerationUtil:nextElement_1( l_enumeration )
            l_valueCanBeNull := l_hashtable:get_1( l_keyCanBeNull )
            IF ( l_valueCanBeNull == NIL )
            ELSE
                l_hashtable:put_2( l_keyCanBeNull, l_valueCanBeNull )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD getKeysAsArray_1(l_hashtable) CLASS HashtableUtil
   LOCAL l_objectArray, l_index, l_enumeration
        l_objectArray := JR_NewArray( l_hashtable:size_0(), NIL )
        l_index := 0
        l_enumeration := l_hashtable:keys_0()
        DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
            l_objectArray[ ( l_index++ ) + 1 ] := Self:f_enumerationUtil:nextElement_1( l_enumeration )
        ENDDO
        RETURN l_objectArray

    
METHOD getKeysAsList_1(l_hashtable) CLASS HashtableUtil
   LOCAL l_list, l_enumeration
        l_list := BasicArrayListS():jinit_BasicArrayListS_1( l_hashtable:size_0() )
        l_enumeration := l_hashtable:keys_0()
        DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
            l_list:add_1( Self:f_enumerationUtil:nextElement_1( l_enumeration ) )
        ENDDO
        RETURN l_list



