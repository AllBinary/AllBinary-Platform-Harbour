// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABHashMap INHERIT HashMap
   METHOD initFields_ABHashMap()
   METHOD jinit_ABHashMap_0()
   METHOD size_0()
   METHOD isEmpty_0()
   METHOD get_1(l_key)
   METHOD containsKey_1(l_key)
   METHOD put_2(l_key, l_value)
   METHOD putAll_1(l_map)
   METHOD remove_1(l_key)
   METHOD clear_0()
   METHOD containsValue_1(l_value)
   METHOD keySet_0()
   METHOD entrySet_0()
   METHOD getOrDefault_2(l_key, l_defaultValue)
   METHOD putIfAbsent_2(l_key, l_value)
   METHOD clone_0()
ENDCLASS

CREATE CLASS ABHashMap_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABHashMap_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABHashMap_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABHashMap_jstatics
   RETURN Self

METHOD initFields_ABHashMap() CLASS ABHashMap
   ABHashMap_jcls()
   RETURN Self

METHOD jinit_ABHashMap_0() CLASS ABHashMap
   ::HashMap:jinit_HashMap_0()
   ::initFields_ABHashMap()
   RETURN Self

    
METHOD size_0() CLASS ABHashMap
        RETURN ::HashMap:size_0()

    
METHOD isEmpty_0() CLASS ABHashMap
        RETURN ::HashMap:isEmpty_0()

    
METHOD get_1(l_key) CLASS ABHashMap
        RETURN ::HashMap:get_1( l_key )

    
METHOD containsKey_1(l_key) CLASS ABHashMap
        RETURN ::HashMap:containsKey_1( l_key )

    
METHOD put_2(l_key, l_value) CLASS ABHashMap
        RETURN ::HashMap:put_2( l_key, l_value )

    
METHOD putAll_1(l_map) CLASS ABHashMap
        ::HashMap:putAll_1( l_map )
    RETURN NIL

    
METHOD remove_1(l_key) CLASS ABHashMap
        RETURN ::HashMap:remove_1( l_key )

    
METHOD clear_0() CLASS ABHashMap
        ::HashMap:clear_0()
    RETURN NIL

    
METHOD containsValue_1(l_value) CLASS ABHashMap
        RETURN ::HashMap:containsValue_1( l_value )

    
METHOD keySet_0() CLASS ABHashMap
        RETURN ::HashMap:keySet_0()

    
METHOD entrySet_0() CLASS ABHashMap
        RETURN ::HashMap:entrySet_0()

    
METHOD getOrDefault_2(l_key, l_defaultValue) CLASS ABHashMap
        RETURN ::HashMap:getOrDefault_2( l_key, l_defaultValue )

    
METHOD putIfAbsent_2(l_key, l_value) CLASS ABHashMap
        RETURN ::HashMap:putIfAbsent_2( l_key, l_value )

    
METHOD clone_0() CLASS ABHashMap
        RETURN ::HashMap:clone_0()



