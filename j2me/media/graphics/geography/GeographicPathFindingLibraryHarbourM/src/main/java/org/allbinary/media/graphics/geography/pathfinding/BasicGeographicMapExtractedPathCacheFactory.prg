// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS BasicGeographicMapExtractedPathCacheFactory INHERIT BaseBasicArrayListCache
   VAR f_maxConcurrentPaths INIT 0
   VAR f_maxPaths INIT 0
   MESSAGE initFields_BasicGeographicMapExt_851e283585 METHOD jm1()
   MESSAGE jinit_BasicGeographicMapExtracte_ff76cba5dd METHOD jm2()
   METHOD init_2(l_maxConcurrentPaths, l_maxPaths)
   METHOD getPath_0()
   METHOD release_1(l_list)
ENDCLASS

CREATE CLASS BasicGeographicMapExtractedPathCacheFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION BasicGeographicMapExtractedPathCacheFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGeographicMapExtractedPathCacheFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGeographicMapExtractedPathCacheFactory_jstatics
    ::f_instance := BasicGeographicMapExtractedPathCacheFactory():jinit_BasicGeographicMapExtracte_ff76cba5dd()
   RETURN Self

METHOD jm1() CLASS BasicGeographicMapExtractedPathCacheFactory
   BasicGeographicMapExtractedPathCacheFactory_jcls()
   RETURN Self

    
METHOD jm1() CLASS BasicGeographicMapExtractedPathCacheFactory_jstatics
        RETURN BasicGeographicMapExtractedPathCacheFactory_jcls():f_instance

    
METHOD jm2() CLASS BasicGeographicMapExtractedPathCacheFactory
   ::BaseBasicArrayListCache:jinit_BaseBasicArrayListCache_0()
   ::initFields_BasicGeographicMapExt_851e283585()
   RETURN Self

    
METHOD init_2(l_maxConcurrentPaths, l_maxPaths) CLASS BasicGeographicMapExtractedPathCacheFactory
   LOCAL l_index, jvforN66596
        IF ( l_maxConcurrentPaths != Self:f_maxConcurrentPaths )
            l_index := l_maxConcurrentPaths
            jvforN66596 := .T.
            DO WHILE IIF( jvforN66596, ( jvforN66596 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_maxConcurrentPaths ) )
                Self:f_list:add_1( BasicArrayListS():jinit_BasicArrayListS_1( l_maxPaths ) )
            ENDDO
            Self:f_maxConcurrentPaths := l_maxConcurrentPaths
        ENDIF
        Self:f_maxPaths := l_maxPaths
    RETURN NIL

    
METHOD getPath_0() CLASS BasicGeographicMapExtractedPathCacheFactory
        IF ( Self:f_list:size_0() > 0 )
            RETURN Self:f_list:removeAt_1( 0 )
        ELSE
            RETURN BasicArrayListS():jinit_BasicArrayListS_1( Self:f_maxPaths )
        ENDIF
    RETURN NIL

    
METHOD release_1(l_list) CLASS BasicGeographicMapExtractedPathCacheFactory
        l_list:clear_0()
        Self:f_list:add_1( l_list )
    RETURN NIL



