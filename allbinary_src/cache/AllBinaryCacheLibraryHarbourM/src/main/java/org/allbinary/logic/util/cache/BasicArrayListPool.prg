// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS BasicArrayListPool INHERIT AbstractArrayListPool
   METHOD initFields_BasicArrayListPool()
   METHOD jinit_BasicArrayListPool_1(l_cacheableInterfaceFactoryInterface)
   METHOD clear_0()
   METHOD remove_1(l_key)
   METHOD addAll_1(l_usedList)
   METHOD releaseUsedBackToPool_1(l_usedList)
ENDCLASS

CREATE CLASS BasicArrayListPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicArrayListPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicArrayListPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicArrayListPool_jstatics
   RETURN Self

METHOD initFields_BasicArrayListPool() CLASS BasicArrayListPool
   BasicArrayListPool_jcls()
   RETURN Self

    
METHOD jinit_BasicArrayListPool_1(l_cacheableInterfaceFactoryInterface) CLASS BasicArrayListPool
        ::AbstractArrayListPool:jinit_AbstractArrayListPool_1( l_cacheableInterfaceFactoryInterface )
        ::initFields_BasicArrayListPool()
   RETURN Self

    
METHOD clear_0() CLASS BasicArrayListPool
        Self:f_buffers:clear_0()
    RETURN NIL

    
METHOD remove_1(l_key) CLASS BasicArrayListPool
   LOCAL l_size
        l_size := Self:f_buffers:size_0()
        IF ( l_size > 0 )
            RETURN Self:f_buffers:removeAt_1( JR_I32( l_size - 1 ) )
        ELSE
            RETURN Self:f_cacheableInterfaceFactoryInterface:getInstance_1( l_key )
        ENDIF
    RETURN NIL

    
METHOD addAll_1(l_usedList) CLASS BasicArrayListPool
   LOCAL l_index, l_anyType
        l_index := l_usedList:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_anyType := l_usedList:f_objectArray[ l_index + 1 ]
            ::add_1( l_anyType )
        ENDDO
        l_usedList:clear_0()
    RETURN NIL

    
METHOD releaseUsedBackToPool_1(l_usedList) CLASS BasicArrayListPool
   LOCAL l_index, l_list
        l_index := l_usedList:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_list := l_usedList:f_objectArray[ l_index + 1 ]
            IF ( l_list:size_0() == 0 )
                l_usedList:removeAt_1( l_index )
                ::add_1( l_list )
            ENDIF
        ENDDO
    RETURN NIL



