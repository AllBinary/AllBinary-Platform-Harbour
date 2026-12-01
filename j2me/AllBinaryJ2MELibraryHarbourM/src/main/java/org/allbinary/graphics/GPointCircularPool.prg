// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS GPointCircularPool INHERIT BaseCircularPool
   METHOD initFields_GPointCircularPool()
   METHOD jinit_GPointCircularPool_1(l_size)
ENDCLASS

CREATE CLASS GPointCircularPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GPointCircularPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GPointCircularPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GPointCircularPool_jstatics
   RETURN Self

METHOD initFields_GPointCircularPool() CLASS GPointCircularPool
   GPointCircularPool_jcls()
   RETURN Self

    
METHOD jinit_GPointCircularPool_1(l_size) CLASS GPointCircularPool
   LOCAL l_index, jvforN66448
   ::BaseCircularPool:jinit_BaseCircularPool_0()
   ::initFields_GPointCircularPool()
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( l_size )
        Self:f_OBJECT_ARRAY := JR_NewArray( l_size, NIL )
        l_index := JR_I32( l_size - 1 )
        jvforN66448 := .T.
        DO WHILE IIF( jvforN66448, ( jvforN66448 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_OBJECT_ARRAY[ l_index + 1 ] := CustomGPoint_jcls():getInstance3_2( 0, 0 )
        ENDDO
   RETURN Self



