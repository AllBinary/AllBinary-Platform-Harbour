// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellTypeFactory INHERIT JObject
   VAR f_logUtil
   VAR f_geographicMapCellTypeArray
   MESSAGE initFields_GeographicMapCellTypeFactory METHOD jm1()
   MESSAGE jinit_GeographicMapCellTypeFactory_0 METHOD jm2()
   METHOD get_1(l_type)
   METHOD getGeographicMapCellTypeArray_0()
   METHOD getStartType_0()
   METHOD getEndType_0()
   METHOD getEmptyType_0()
   METHOD isPath_1(l_cellType)
ENDCLASS

CREATE CLASS GeographicMapCellTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GeographicMapCellTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellTypeFactory_jstatics
    ::f_instance := GeographicMapCellTypeFactory():jinit_GeographicMapCellTypeFactory_0()
   RETURN Self

METHOD jm1() CLASS GeographicMapCellTypeFactory
   GeographicMapCellTypeFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_geographicMapCellTypeArray := JR_NewArray( 512, NIL )
   RETURN Self

METHOD jm2() CLASS GeographicMapCellTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapCellTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GeographicMapCellTypeFactory_jstatics
        RETURN GeographicMapCellTypeFactory_jcls():f_instance

    
METHOD get_1(l_type) CLASS GeographicMapCellTypeFactory
        RETURN Self:f_geographicMapCellTypeArray[ l_type + 1 ]

    
METHOD getGeographicMapCellTypeArray_0() CLASS GeographicMapCellTypeFactory
        RETURN Self:f_geographicMapCellTypeArray

    
METHOD getStartType_0() CLASS GeographicMapCellTypeFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getEndType_0() CLASS GeographicMapCellTypeFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getEmptyType_0() CLASS GeographicMapCellTypeFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isPath_1(l_cellType) CLASS GeographicMapCellTypeFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



