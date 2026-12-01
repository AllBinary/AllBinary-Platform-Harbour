// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryLayerCircularPool INHERIT BaseCircularPool
   MESSAGE initFields_AllBinaryLayerCircularPool METHOD jm1()
   METHOD jinit_AllBinaryLayerCircularPool_0()
   METHOD initAllBinaryLayerCircularPool_2(l_allbinaryLayerFactoryInterface, l_total)
ENDCLASS

CREATE CLASS AllBinaryLayerCircularPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryLayerCircularPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryLayerCircularPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryLayerCircularPool_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryLayerCircularPool
   AllBinaryLayerCircularPool_jcls()
   RETURN Self

    
METHOD jinit_AllBinaryLayerCircularPool_0() CLASS AllBinaryLayerCircularPool
   ::BaseCircularPool:jinit_BaseCircularPool_0()
   ::initFields_AllBinaryLayerCircularPool()
   RETURN Self

    
METHOD initAllBinaryLayerCircularPool_2(l_allbinaryLayerFactoryInterface, l_total) CLASS AllBinaryLayerCircularPool
   LOCAL l_localIndex, jvforN66938
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( l_total )
        Self:f_OBJECT_ARRAY := JR_NewArray( l_total, NIL )
        l_localIndex := 0
        jvforN66938 := .T.
        DO WHILE IIF( jvforN66938, ( jvforN66938 := .F., .T. ), ( l_localIndex++, .T. ) ) .AND. ( ( l_localIndex < l_total ) )
            Self:f_OBJECT_ARRAY[ l_localIndex + 1 ] := l_allbinaryLayerFactoryInterface:getInstance_0()
        ENDDO
    RETURN NIL



