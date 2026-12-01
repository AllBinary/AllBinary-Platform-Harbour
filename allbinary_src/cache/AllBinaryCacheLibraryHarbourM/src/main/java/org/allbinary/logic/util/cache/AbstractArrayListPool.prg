// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS AbstractArrayListPool INHERIT JObject
   VAR f_commonStrings
   VAR f_buffers
   VAR f_cacheableInterfaceFactoryInterface
   METHOD initFields_AbstractArrayListPool()
   METHOD jifaces()
   METHOD jinit_AbstractArrayListPool_1(l_cacheableInterfaceFactoryInterface)
   METHOD clear_0()
   METHOD remove_1(l_key)
   METHOD add_1(l_cacheableInterface)
   METHOD addArray_1(l_cacheableInterfaces)
ENDCLASS

CREATE CLASS AbstractArrayListPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbstractArrayListPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbstractArrayListPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbstractArrayListPool_jstatics
   RETURN Self

METHOD initFields_AbstractArrayListPool() CLASS AbstractArrayListPool
   AbstractArrayListPool_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_buffers := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS AbstractArrayListPool
   RETURN " PoolInterface " + ::JObject:jifaces()

    
METHOD jinit_AbstractArrayListPool_1(l_cacheableInterfaceFactoryInterface) CLASS AbstractArrayListPool
   ::JObject:jinit_JObject_0()
   ::initFields_AbstractArrayListPool()
        Self:f_cacheableInterfaceFactoryInterface := l_cacheableInterfaceFactoryInterface
   RETURN Self

    
METHOD clear_0() CLASS AbstractArrayListPool
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD remove_1(l_key) CLASS AbstractArrayListPool
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD add_1(l_cacheableInterface) CLASS AbstractArrayListPool
        Self:f_buffers:add_1( l_cacheableInterface )
    RETURN NIL

    
METHOD addArray_1(l_cacheableInterfaces) CLASS AbstractArrayListPool
   LOCAL l_index, jvforN67349
        l_index := 0
        jvforN67349 := .T.
        DO WHILE IIF( jvforN67349, ( jvforN67349 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_cacheableInterfaces ) ) )
            Self:f_buffers:add_1( l_cacheableInterfaces[ l_index + 1 ] )
        ENDDO
    RETURN NIL



