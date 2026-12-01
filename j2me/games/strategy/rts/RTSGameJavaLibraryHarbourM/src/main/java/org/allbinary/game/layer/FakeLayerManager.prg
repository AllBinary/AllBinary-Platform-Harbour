// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS FakeLayerManager INHERIT AllBinaryGameLayerManager
   VAR f_geographicMapInterfaceArray
   VAR f_cachedGeographicMapCellTypes
   METHOD initFields_FakeLayerManager()
   METHOD jifaces()
   METHOD jinit_FakeLayerManager_1(l_gameInfo)
   METHOD getGeographicMapInterface_0()
   METHOD setGeographicMapInterface_1(l_geographicMapInterfaceArray)
   METHOD geographicMapCellTypeArray_0()
ENDCLASS

CREATE CLASS FakeLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FakeLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FakeLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FakeLayerManager_jstatics
   RETURN Self

METHOD initFields_FakeLayerManager() CLASS FakeLayerManager
   FakeLayerManager_jcls()
    ::f_geographicMapInterfaceArray := BasicGeographicMap_jcls():f_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
    ::f_cachedGeographicMapCellTypes := GeographicMapCellType_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
   RETURN Self

METHOD jifaces() CLASS FakeLayerManager
   RETURN " GeographicMapCompositeInterface " + ::AllBinaryGameLayerManager:jifaces()

    
METHOD jinit_FakeLayerManager_1(l_gameInfo) CLASS FakeLayerManager
        ::AllBinaryGameLayerManager:jinit_AllBinaryGameLayerManager_3( BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE, l_gameInfo )
        ::initFields_FakeLayerManager()
   RETURN Self

    
METHOD getGeographicMapInterface_0() CLASS FakeLayerManager
        RETURN Self:f_geographicMapInterfaceArray

    
METHOD setGeographicMapInterface_1(l_geographicMapInterfaceArray) CLASS FakeLayerManager
        Self:f_geographicMapInterfaceArray := l_geographicMapInterfaceArray
        Self:f_cachedGeographicMapCellTypes := JR_NewArray( Len( Self:f_geographicMapInterfaceArray ), NIL )
    RETURN NIL

    
METHOD geographicMapCellTypeArray_0() CLASS FakeLayerManager
        RETURN Self:f_cachedGeographicMapCellTypes



