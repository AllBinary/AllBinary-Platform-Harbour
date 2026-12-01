// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellHistoryProgressBase INHERIT JObject
   MESSAGE initFields_GeographicMapCellHist_525df7579c METHOD jm1()
   MESSAGE jinit_GeographicMapCellHistoryProgressBase_0 METHOD jm2()
   METHOD init_0()
   METHOD isAnyProgress_0()
ENDCLASS

CREATE CLASS GeographicMapCellHistoryProgressBase_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GeographicMapCellHistoryProgressBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellHistoryProgressBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellHistoryProgressBase_jstatics
    ::f_instance := GeographicMapCellHistoryProgressBase():jinit_GeographicMapCellHistoryProgressBase_0()
   RETURN Self

METHOD jm1() CLASS GeographicMapCellHistoryProgressBase
   GeographicMapCellHistoryProgressBase_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS GeographicMapCellHistoryProgressBase_jstatics
        RETURN GeographicMapCellHistoryProgressBase_jcls():f_instance

    
METHOD jm2() CLASS GeographicMapCellHistoryProgressBase
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapCellHist_525df7579c()
   RETURN Self

    
METHOD init_0() CLASS GeographicMapCellHistoryProgressBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isAnyProgress_0() CLASS GeographicMapCellHistoryProgressBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



