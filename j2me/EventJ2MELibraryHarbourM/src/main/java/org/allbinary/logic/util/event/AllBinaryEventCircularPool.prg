// Generated Code Do Not Modify
// package org.allbinary.logic.util.event
#include "hbclass.ch"

CREATE CLASS AllBinaryEventCircularPool INHERIT BaseCircularPool
   MESSAGE initFields_AllBinaryEventCircularPool METHOD jm1()
   METHOD jinit_AllBinaryEventCircularPool_1(l_max)
   METHOD initAllBinaryEventCircularPool_1(l_allBinaryEventObjectFactoryInterface)
ENDCLASS

CREATE CLASS AllBinaryEventCircularPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryEventCircularPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryEventCircularPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryEventCircularPool_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryEventCircularPool
   AllBinaryEventCircularPool_jcls()
   RETURN Self

    
METHOD jinit_AllBinaryEventCircularPool_1(l_max) CLASS AllBinaryEventCircularPool
   ::BaseCircularPool:jinit_BaseCircularPool_0()
   ::initFields_AllBinaryEventCircularPool()
        Self:f_OBJECT_ARRAY := JR_NewArray( l_max, NIL )
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( l_max )
   RETURN Self

    
METHOD initAllBinaryEventCircularPool_1(l_allBinaryEventObjectFactoryInterface) CLASS AllBinaryEventCircularPool
   LOCAL l_size, l_index, jvforN66458
        Self:f_circularIndexUtil:setIndex_1( 0 )
        l_size := Self:f_circularIndexUtil:getSize_0()
        l_index := 0
        jvforN66458 := .T.
        DO WHILE IIF( jvforN66458, ( jvforN66458 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_OBJECT_ARRAY[ l_index + 1 ] := l_allBinaryEventObjectFactoryInterface:getInstance_0()
        ENDDO
    RETURN NIL



