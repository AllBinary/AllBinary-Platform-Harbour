// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS CustomMapGeneratorBase INHERIT JObject
   METHOD initFields_CustomMapGeneratorBase()
   METHOD jinit_CustomMapGeneratorBase_0()
   METHOD copyMapIntoCustomMap_0()
   METHOD getCustomMapArray_0()
   METHOD getCustomType_3(l_column, l_row, l_currentType)
ENDCLASS

CREATE CLASS CustomMapGeneratorBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomMapGeneratorBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomMapGeneratorBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomMapGeneratorBase_jstatics
   RETURN Self

METHOD initFields_CustomMapGeneratorBase() CLASS CustomMapGeneratorBase
   CustomMapGeneratorBase_jcls()
   RETURN Self

METHOD jinit_CustomMapGeneratorBase_0() CLASS CustomMapGeneratorBase
   ::JObject:jinit_JObject_0()
   ::initFields_CustomMapGeneratorBase()
   RETURN Self

    
METHOD copyMapIntoCustomMap_0() CLASS CustomMapGeneratorBase
    RETURN NIL

    
METHOD getCustomMapArray_0() CLASS CustomMapGeneratorBase
        RETURN NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY

    
METHOD getCustomType_3(l_column, l_row, l_currentType) CLASS CustomMapGeneratorBase
        RETURN JR_I32( - ( 1 ) )



