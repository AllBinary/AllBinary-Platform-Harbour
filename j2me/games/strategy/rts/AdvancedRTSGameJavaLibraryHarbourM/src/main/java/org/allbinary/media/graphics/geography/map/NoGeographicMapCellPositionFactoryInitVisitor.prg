// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS NoGeographicMapCellPositionFacto_e1c9ad763e INHERIT JObject
   MESSAGE initFields_NoGeographicMapCellPo_59e7b95512 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NoGeographicMapCellPositio_7f14ae386a METHOD jm2()
   METHOD visit_2(l_tiledLayer, l_cellPosition)
ENDCLASS

CREATE CLASS NoGeographicMapCellPositionFacto_e1c9ad763e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoGeographicMapCellPositionFacto_e1c9ad763e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoGeographicMapCellPositionFacto_e1c9ad763e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoGeographicMapCellPositionFacto_e1c9ad763e_jstatics
   RETURN Self

METHOD jm1() CLASS NoGeographicMapCellPositionFacto_e1c9ad763e
   NoGeographicMapCellPositionFacto_e1c9ad763e_jcls()
   RETURN Self

METHOD jifaces() CLASS NoGeographicMapCellPositionFacto_e1c9ad763e
   RETURN " GeographicMapCellPositionFactoryInitVisitorInterface " + ::JObject:jifaces()

METHOD jm2() CLASS NoGeographicMapCellPositionFacto_e1c9ad763e
   ::JObject:jinit_JObject_0()
   ::initFields_NoGeographicMapCellPo_59e7b95512()
   RETURN Self

    
METHOD visit_2(l_tiledLayer, l_cellPosition) CLASS NoGeographicMapCellPositionFacto_e1c9ad763e
    RETURN NIL



