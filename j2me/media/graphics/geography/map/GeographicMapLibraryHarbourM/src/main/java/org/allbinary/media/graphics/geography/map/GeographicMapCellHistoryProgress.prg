// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellHistoryProgress INHERIT GeographicMapCellHistoryProgressBase
   VAR f_totalVisitedArray
   VAR f_geographicMapCellHistoryArray
   MESSAGE initFields_GeographicMapCellHistoryProgress METHOD jm1()
   MESSAGE jinit_GeographicMapCellHistoryProgress_1 METHOD jm2(l_geographicMapCellHistoryArray)
   METHOD init_0()
   METHOD isAnyProgress_0()
ENDCLASS

CREATE CLASS GeographicMapCellHistoryProgress_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellHistoryProgress_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellHistoryProgress_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellHistoryProgress_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellHistoryProgress
   GeographicMapCellHistoryProgress_jcls()
    ::f_totalVisitedArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY
    ::f_geographicMapCellHistoryArray := GeographicMapCellHistory_jcls():f_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
   RETURN Self

    
METHOD jm2(l_geographicMapCellHistoryArray) CLASS GeographicMapCellHistoryProgress
   ::GeographicMapCellHistoryProgressBase:jinit_GeographicMapCellHistoryProgressBase_0()
   ::initFields_GeographicMapCellHistoryProgress()
        Self:f_geographicMapCellHistoryArray := l_geographicMapCellHistoryArray
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS GeographicMapCellHistoryProgress
        Self:f_totalVisitedArray := JR_NewArray( Len( Self:f_geographicMapCellHistoryArray ), 0 )
    RETURN NIL

    
METHOD isAnyProgress_0() CLASS GeographicMapCellHistoryProgress
   LOCAL l_isProgressing, l_size, l_currentTotalVisited, l_totalVisited, l_index, jvforN67502
        l_isProgressing := .F.
        l_size := Len( Self:f_geographicMapCellHistoryArray )
        l_currentTotalVisited := 0
        l_totalVisited := 0
        l_index := 0
        jvforN67502 := .T.
        DO WHILE IIF( jvforN67502, ( jvforN67502 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_totalVisited := Self:f_geographicMapCellHistoryArray[ l_index + 1 ]:getTotalVisited_0()
            l_currentTotalVisited := Self:f_totalVisitedArray[ l_index + 1 ]
            IF ( l_currentTotalVisited < l_totalVisited )
                l_isProgressing := .T.
                Self:f_totalVisitedArray[ l_index + 1 ] := l_totalVisited
            ENDIF
        ENDDO
        RETURN l_isProgressing



