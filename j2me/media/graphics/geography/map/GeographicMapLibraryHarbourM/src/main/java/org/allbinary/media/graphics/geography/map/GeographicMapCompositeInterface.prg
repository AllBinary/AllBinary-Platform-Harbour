// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCompositeInterface INHERIT JObject
   MESSAGE jinit_GeographicMapCompositeInterface_0 METHOD jm1()
   METHOD geographicMapCellTypeArray_0()
   METHOD getGeographicMapInterface_0()
   METHOD setGeographicMapInterface_1(l_geographicMapInterface)
ENDCLASS

CREATE CLASS GeographicMapCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCompositeInterface
   RETURN Self

    
METHOD geographicMapCellTypeArray_0() CLASS GeographicMapCompositeInterface
   Break( JR_AbstractMethod( "geographicMapCellTypeArray" ) )
   RETURN NIL

    
METHOD getGeographicMapInterface_0() CLASS GeographicMapCompositeInterface
   Break( JR_AbstractMethod( "getGeographicMapInterface" ) )
   RETURN NIL

    
METHOD setGeographicMapInterface_1(l_geographicMapInterface) CLASS GeographicMapCompositeInterface
   Break( JR_AbstractMethod( "setGeographicMapInterface" ) )
   RETURN NIL



