// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS BasicGeographicMapExtractedPathsCacheFactory INHERIT BaseBasicArrayListCache
   VAR f_maxConcurrentPaths INIT 0
   VAR f_maxPaths INIT 0
   MESSAGE initFields_BasicGeographicMapExt_fe41d82c9e METHOD jm1()
   MESSAGE jinit_BasicGeographicMapExtracte_5425fb13c8 METHOD jm2()
   METHOD init_2(l_maxConcurrentPaths, l_maxPaths)
   METHOD getPaths_0()
   METHOD release_1(l_list)
ENDCLASS

CREATE CLASS BasicGeographicMapExtractedPathsCacheFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION BasicGeographicMapExtractedPathsCacheFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGeographicMapExtractedPathsCacheFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGeographicMapExtractedPathsCacheFactory_jstatics
    ::f_instance := BasicGeographicMapExtractedPathsCacheFactory():jinit_BasicGeographicMapExtracte_5425fb13c8()
   RETURN Self

METHOD jm1() CLASS BasicGeographicMapExtractedPathsCacheFactory
   BasicGeographicMapExtractedPathsCacheFactory_jcls()
   RETURN Self

    
METHOD jm1() CLASS BasicGeographicMapExtractedPathsCacheFactory_jstatics
        RETURN BasicGeographicMapExtractedPathsCacheFactory_jcls():f_instance

    
METHOD jm2() CLASS BasicGeographicMapExtractedPathsCacheFactory
   ::BaseBasicArrayListCache:jinit_BaseBasicArrayListCache_0()
   ::initFields_BasicGeographicMapExt_fe41d82c9e()
   RETURN Self

    
METHOD init_2(l_maxConcurrentPaths, l_maxPaths) CLASS BasicGeographicMapExtractedPathsCacheFactory
   LOCAL l_index, jvforN66646
        IF ( l_maxConcurrentPaths != Self:f_maxConcurrentPaths )
            l_index := l_maxConcurrentPaths
            jvforN66646 := .T.
            DO WHILE IIF( jvforN66646, ( jvforN66646 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_maxConcurrentPaths ) )
                Self:f_list:add_1( BasicArrayListS():jinit_BasicArrayListS_1( l_maxPaths ) )
            ENDDO
            Self:f_maxConcurrentPaths := l_maxConcurrentPaths
        ENDIF
        Self:f_maxPaths := l_maxPaths
    RETURN NIL

    
METHOD getPaths_0() CLASS BasicGeographicMapExtractedPathsCacheFactory
        IF ( Self:f_list:size_0() > 0 )
            RETURN Self:f_list:removeAt_1( 0 )
        ELSE
            RETURN BasicArrayListS():jinit_BasicArrayListS_1( Self:f_maxPaths )
        ENDIF
    RETURN NIL

    
METHOD release_1(l_list) CLASS BasicGeographicMapExtractedPathsCacheFactory
   LOCAL l_index, jvforN67043
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN67043 := .T.
        DO WHILE IIF( jvforN67043, ( jvforN67043 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            BasicGeographicMapExtractedPathCacheFactory_jcls():getInstance_0():release_1( l_list:get_1( l_index ) )
        ENDDO
        l_list:clear_0()
        Self:f_list:add_1( l_list )
    RETURN NIL



