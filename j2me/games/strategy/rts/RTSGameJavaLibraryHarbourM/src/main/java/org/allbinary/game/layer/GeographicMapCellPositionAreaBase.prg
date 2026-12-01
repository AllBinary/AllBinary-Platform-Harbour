// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionAreaBase INHERIT JObject
   MESSAGE initFields_GeographicMapCellPositionAreaBase METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GeographicMapCellPositionAreaBase_0 METHOD jm2()
   MESSAGE getNextSurroundingGeographicMapC_063f1d48e1 METHOD jm3()
   MESSAGE getOccupyingGeographicMapCellPositionList_0 METHOD jm4()
   MESSAGE getSurroundingGeographicMapCellP_bc9e72174c METHOD jm5()
   METHOD update_1(l_geographicMapInterface)
ENDCLASS

CREATE CLASS GeographicMapCellPositionAreaBase_jstatics
   VAR f_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionAreaBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionAreaBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionAreaBase_jstatics
    ::f_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE := GeographicMapCellPositionAreaBase():jinit_GeographicMapCellPositionAreaBase_0()
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionAreaBase
   GeographicMapCellPositionAreaBase_jcls()
   RETURN Self

METHOD jifaces() CLASS GeographicMapCellPositionAreaBase
   RETURN " GeographicMapCellPositionAreaInterface " + ::JObject:jifaces()

METHOD jm2() CLASS GeographicMapCellPositionAreaBase
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapCellPositionAreaBase()
   RETURN Self

    
METHOD jm3() CLASS GeographicMapCellPositionAreaBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD jm4() CLASS GeographicMapCellPositionAreaBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD jm5() CLASS GeographicMapCellPositionAreaBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD update_1(l_geographicMapInterface) CLASS GeographicMapCellPositionAreaBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



