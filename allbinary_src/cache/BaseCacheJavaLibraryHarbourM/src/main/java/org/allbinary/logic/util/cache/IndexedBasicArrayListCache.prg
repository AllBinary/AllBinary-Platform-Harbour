// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS IndexedBasicArrayListCache INHERIT BaseBasicArrayListCache
   VAR f_commonStrings
   VAR f_size INIT 0
   VAR f_index INIT 0
   MESSAGE initFields_IndexedBasicArrayListCache METHOD jm1()
   METHOD jifaces()
   METHOD jinit_IndexedBasicArrayListCache_0()
   METHOD init_1(l_size)
   METHOD getAt_1(l_index)
   METHOD addDefault_0()
   METHOD addObject_1(l_anyType)
   METHOD add_1(l_cacheableInterface)
   METHOD addArray_1(l_cacheableInterfaces)
   METHOD clear_0()
ENDCLASS

CREATE CLASS IndexedBasicArrayListCache_jstatics
   METHOD jclinit()
   METHOD createCache_1(l_size)
ENDCLASS

FUNCTION IndexedBasicArrayListCache_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IndexedBasicArrayListCache_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IndexedBasicArrayListCache_jstatics
   RETURN Self

METHOD jm1() CLASS IndexedBasicArrayListCache
   IndexedBasicArrayListCache_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_size := 0
    ::f_index := 0
   RETURN Self

METHOD jifaces() CLASS IndexedBasicArrayListCache
   RETURN " CacheInterface " + ::BaseBasicArrayListCache:jifaces()

    
METHOD createCache_1(l_size) CLASS IndexedBasicArrayListCache_jstatics
   LOCAL l_indexedBasicArrayListCache
        l_indexedBasicArrayListCache := IndexedBasicArrayListCache():jinit_IndexedBasicArrayListCache_0()
        l_indexedBasicArrayListCache:init_1( l_size )
        RETURN l_indexedBasicArrayListCache

    
METHOD jinit_IndexedBasicArrayListCache_0() CLASS IndexedBasicArrayListCache
   ::BaseBasicArrayListCache:jinit_BaseBasicArrayListCache_0()
   ::initFields_IndexedBasicArrayListCache()
   RETURN Self

    
METHOD init_1(l_size) CLASS IndexedBasicArrayListCache
   LOCAL l_index, jvforN67163
        IF ( Self:f_size < l_size )
            Self:f_list:ensureCapacity_1( l_size )
            l_index := JR_I32( l_size - 1 )
            jvforN67163 := .T.
            DO WHILE IIF( jvforN67163, ( jvforN67163 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_size ) )
                ::addDefault_0()
            ENDDO
            Self:f_size := l_size
        ENDIF
    RETURN NIL

    
METHOD getAt_1(l_index) CLASS IndexedBasicArrayListCache
        RETURN Self:f_list:f_objectArray[ l_index + 1 ]

    
METHOD addDefault_0() CLASS IndexedBasicArrayListCache
    RETURN NIL

    
METHOD addObject_1(l_anyType) CLASS IndexedBasicArrayListCache
        Self:f_list:add_1( l_anyType )
    RETURN NIL

    
METHOD add_1(l_cacheableInterface) CLASS IndexedBasicArrayListCache
        Self:f_list:add_1( l_cacheableInterface )
    RETURN NIL

    
METHOD addArray_1(l_cacheableInterfaces) CLASS IndexedBasicArrayListCache
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No Imple" ) ) )

    
METHOD clear_0() CLASS IndexedBasicArrayListCache
        Self:f_index := 0
    RETURN NIL



