// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS BasicArrayListResetablePool INHERIT AbstractArrayListPool
   MESSAGE initFields_BasicArrayListResetablePool METHOD jm1()
   METHOD jinit_BasicArrayListResetablePool_1(l_cacheableInterfaceFactoryInterface)
   METHOD clear_0()
   METHOD remove_1(l_key)
ENDCLASS

CREATE CLASS BasicArrayListResetablePool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicArrayListResetablePool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicArrayListResetablePool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicArrayListResetablePool_jstatics
   RETURN Self

METHOD jm1() CLASS BasicArrayListResetablePool
   BasicArrayListResetablePool_jcls()
   RETURN Self

    
METHOD jinit_BasicArrayListResetablePool_1(l_cacheableInterfaceFactoryInterface) CLASS BasicArrayListResetablePool
        ::AbstractArrayListPool:jinit_AbstractArrayListPool_1( l_cacheableInterfaceFactoryInterface )
        ::initFields_BasicArrayListResetablePool()
   RETURN Self

    
METHOD clear_0() CLASS BasicArrayListResetablePool
    RETURN NIL

    
METHOD remove_1(l_key) CLASS BasicArrayListResetablePool
   LOCAL l_size
        l_size := Self:f_buffers:size_0()
        IF ( l_size > 0 )
            RETURN Self:f_buffers:removeAt_1( JR_I32( l_size - 1 ) )
        ELSE
            RETURN Self:f_cacheableInterfaceFactoryInterface:getInstance_1( l_key )
        ENDIF
    RETURN NIL



