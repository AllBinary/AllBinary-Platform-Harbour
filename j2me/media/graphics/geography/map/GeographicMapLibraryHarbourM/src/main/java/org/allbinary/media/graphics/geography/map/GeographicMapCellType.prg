// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellType INHERIT JObject
   VAR f_logUtil
   VAR f_type INIT 0
   METHOD initFields_GeographicMapCellType()
   METHOD jinit_GeographicMapCellType_2(l_type, l_reset)
   METHOD getType_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS GeographicMapCellType_jstatics
   VAR f_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
   VAR f_NULL_GEOGRAPHIC_MAP_CELL_TYPE
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellType_jstatics
    ::f_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY := JR_NewArray( 0, NIL )
    ::f_NULL_GEOGRAPHIC_MAP_CELL_TYPE := GeographicMapCellType():jinit_GeographicMapCellType_2( Integer_jcls():f_MIN_VALUE, 0 )
   RETURN Self

METHOD initFields_GeographicMapCellType() CLASS GeographicMapCellType
   GeographicMapCellType_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GeographicMapCellType_2(l_type, l_reset) CLASS GeographicMapCellType
   LOCAL l_geographicMapCellTypeFactory, l_geographicMapCellTypeArray
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapCellType()
        Self:f_type := l_type
        IF ( l_type != Integer_jcls():f_MIN_VALUE )
            l_geographicMapCellTypeFactory := GeographicMapCellTypeFactory_jcls():getInstance_0()
            l_geographicMapCellTypeArray := l_geographicMapCellTypeFactory:getGeographicMapCellTypeArray_0()
            IF ( ( l_geographicMapCellTypeArray[ l_type + 1 ] == NIL ) .OR. ( l_reset == 1 ) )
                l_geographicMapCellTypeArray[ l_type + 1 ] := Self
            ELSE
                IF ( l_reset != JR_I32( - ( 1 ) ) )
                    Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ENDIF
            ENDIF
        ENDIF
   RETURN Self

    
METHOD getType_0() CLASS GeographicMapCellType
        RETURN Self:f_type

    
METHOD toString_0() CLASS GeographicMapCellType
        RETURN SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( Self:f_type ):toString_0()



