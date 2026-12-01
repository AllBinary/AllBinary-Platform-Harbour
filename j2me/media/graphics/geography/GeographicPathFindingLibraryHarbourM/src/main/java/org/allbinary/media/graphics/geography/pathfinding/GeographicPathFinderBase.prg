// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS GeographicPathFinderBase INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_GeographicPathFinderBase()
   METHOD jinit_GeographicPathFinderBase_0()
   METHOD searchTotalPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths)
   METHOD searchTotalPathN_4(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState)
ENDCLASS

CREATE CLASS GeographicPathFinderBase_jstatics
   VAR f_NULL_GEOGRAPHIC_PATH_FINDER_BASE
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicPathFinderBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicPathFinderBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicPathFinderBase_jstatics
    ::f_NULL_GEOGRAPHIC_PATH_FINDER_BASE := GeographicPathFinderBase():jinit_GeographicPathFinderBase_0()
   RETURN Self

METHOD initFields_GeographicPathFinderBase() CLASS GeographicPathFinderBase
   GeographicPathFinderBase_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_GeographicPathFinderBase_0() CLASS GeographicPathFinderBase
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicPathFinderBase()
   RETURN Self

    
METHOD searchTotalPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths) CLASS GeographicPathFinderBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD searchTotalPathN_4(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState) CLASS GeographicPathFinderBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



