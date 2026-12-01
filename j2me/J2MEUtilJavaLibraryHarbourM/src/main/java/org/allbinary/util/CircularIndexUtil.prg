// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS CircularIndexUtil INHERIT JObject
   VAR f_index INIT 0
   VAR f_lastIndex INIT 0
   VAR f_size INIT 0
   METHOD initFields_CircularIndexUtil()
   METHOD jinit_CircularIndexUtil_2(l_index, l_size)
   METHOD next_0()
   METHOD previous_0()
   METHOD setIndex_1(l_index)
   METHOD getIndex_0()
   METHOD setSize_1(l_size)
   METHOD getSize_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS CircularIndexUtil_jstatics
   VAR f_NULL_CIRCULAR_INDEX_UTIL
   METHOD jclinit()
   METHOD createInstance_1(l_max)
   METHOD createInstanceAt_2(l_index, l_max)
ENDCLASS

FUNCTION CircularIndexUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CircularIndexUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CircularIndexUtil_jstatics
    ::f_NULL_CIRCULAR_INDEX_UTIL := CircularIndexUtil():jinit_CircularIndexUtil_2( 0, 0 )
   RETURN Self

METHOD initFields_CircularIndexUtil() CLASS CircularIndexUtil
   CircularIndexUtil_jcls()
    ::f_index := 0
    ::f_lastIndex := 0
    ::f_size := 0
   RETURN Self

    
METHOD jinit_CircularIndexUtil_2(l_index, l_size) CLASS CircularIndexUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CircularIndexUtil()
        ::setSize_1( l_size )
        ::setIndex_1( l_index )
   RETURN Self

    
METHOD next_0() CLASS CircularIndexUtil
        IF ( Self:f_index >= Self:f_lastIndex )
            Self:f_index := 0
        ELSE
            Self:f_index++
        ENDIF
        RETURN Self:f_index

    
METHOD previous_0() CLASS CircularIndexUtil
        IF ( Self:f_index < 1 )
            Self:f_index := Self:f_lastIndex
        ELSE
            Self:f_index--
        ENDIF
        RETURN Self:f_index

    
METHOD setIndex_1(l_index) CLASS CircularIndexUtil
        IF ( l_index > Self:f_lastIndex )
            RETURN NIL
        ENDIF
        Self:f_index := l_index
    RETURN NIL

    
METHOD getIndex_0() CLASS CircularIndexUtil
        RETURN Self:f_index

    
METHOD createInstance_1(l_max) CLASS CircularIndexUtil_jstatics
        RETURN CircularIndexUtil():jinit_CircularIndexUtil_2( 0, l_max )

    
METHOD createInstanceAt_2(l_index, l_max) CLASS CircularIndexUtil_jstatics
        RETURN CircularIndexUtil():jinit_CircularIndexUtil_2( l_index, l_max )

    
METHOD setSize_1(l_size) CLASS CircularIndexUtil
        Self:f_size := l_size
        Self:f_lastIndex := JR_I32( l_size - 1 )
        Self:f_index := 0
    RETURN NIL

    
METHOD getSize_0() CLASS CircularIndexUtil
        RETURN Self:f_size

    
METHOD toString_0() CLASS CircularIndexUtil
        RETURN StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_INDEX_LABEL ):appendint_1( Self:f_index ):append_1( e"lastIndex: " ):appendint_1( Self:f_lastIndex ):append_1( e"size: " ):appendint_1( Self:f_size ):toString_0()



