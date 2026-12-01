// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS BaseCircularPool INHERIT JObject
   VAR f_circularIndexUtil
   VAR f_OBJECT_ARRAY
   METHOD initFields_BaseCircularPool()
   METHOD jinit_BaseCircularPool_0()
   METHOD getNextInstance_0()
   METHOD init_1(l_allBinaryObjectFactoryInterface)
   METHOD getInstance_1(l_index)
ENDCLASS

CREATE CLASS BaseCircularPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseCircularPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseCircularPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseCircularPool_jstatics
   RETURN Self

METHOD initFields_BaseCircularPool() CLASS BaseCircularPool
   BaseCircularPool_jcls()
    ::f_circularIndexUtil := CircularIndexUtil_jcls():f_NULL_CIRCULAR_INDEX_UTIL
    ::f_OBJECT_ARRAY := NullUtil_jcls():getInstance_0():f_NULL_OBJECT_ARRAY
   RETURN Self

METHOD jinit_BaseCircularPool_0() CLASS BaseCircularPool
   ::JObject:jinit_JObject_0()
   ::initFields_BaseCircularPool()
   RETURN Self

    
METHOD getNextInstance_0() CLASS BaseCircularPool
   LOCAL l_anyType
        l_anyType := Self:f_OBJECT_ARRAY[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
        Self:f_circularIndexUtil:next_0()
        RETURN l_anyType

    
METHOD init_1(l_allBinaryObjectFactoryInterface) CLASS BaseCircularPool
   LOCAL l_size, l_index, jvforN66715
        Self:f_circularIndexUtil:setIndex_1( 0 )
        l_size := Self:f_circularIndexUtil:getSize_0()
        l_index := 0
        jvforN66715 := .T.
        DO WHILE IIF( jvforN66715, ( jvforN66715 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_OBJECT_ARRAY[ l_index + 1 ] := l_allBinaryObjectFactoryInterface:getInstance_0()
        ENDDO
    RETURN NIL

    
METHOD getInstance_1(l_index) CLASS BaseCircularPool
        RETURN Self:f_OBJECT_ARRAY[ l_index + 1 ]



