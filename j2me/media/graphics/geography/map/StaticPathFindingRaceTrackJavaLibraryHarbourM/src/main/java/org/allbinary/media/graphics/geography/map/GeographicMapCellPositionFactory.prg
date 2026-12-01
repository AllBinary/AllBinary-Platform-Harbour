// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionFactory INHERIT GeographicMapCellPositionBaseFactory
   VAR f_logUtil
   MESSAGE initFields_GeographicMapCellPositionFactory METHOD jm1()
   MESSAGE jinit_GeographicMapCellPositionFactory_0 METHOD jm2()
   METHOD getInstance_1(l_geographicMapInterface)
ENDCLASS

CREATE CLASS GeographicMapCellPositionFactory_jstatics
   VAR f_hashtable
   METHOD jclinit()
   METHOD getHashtable_0()
ENDCLASS

FUNCTION GeographicMapCellPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionFactory_jstatics
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionFactory
   GeographicMapCellPositionFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS GeographicMapCellPositionFactory
   ::GeographicMapCellPositionBaseFactory:jinit_GeographicMapCellPositionBaseFactory_0()
   ::initFields_GeographicMapCellPositionFactory()
   RETURN Self

    
METHOD getInstance_1(l_geographicMapInterface) CLASS GeographicMapCellPositionFactory
   LOCAL l_commonStrings, l_allBinaryTiledLayer, l_geographicMapCellPositionFactoryCanBeNull
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_geographicMapCellPositionFactoryCanBeNull := GeographicMapCellPositionFactory_jcls():f_hashtable:get_1( l_allBinaryTiledLayer:getDataId_0() )
        IF ( l_geographicMapCellPositionFactoryCanBeNull == NIL )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Creating GeographicMapCellPositionFactory for TileLayer: " ):appendint_1( l_allBinaryTiledLayer:getDataId_0():intValue_0() ):toString_0(), Self, l_commonStrings:f_GET_INSTANCE )
            l_geographicMapCellPositionFactoryCanBeNull := BasicGeographicMapCellPositionFactory():jinit_BasicGeographicMapCellPosi_6199047d90( l_geographicMapInterface )
            GeographicMapCellPositionFactory_jcls():f_hashtable:put_2( l_allBinaryTiledLayer:getDataId_0(), l_geographicMapCellPositionFactoryCanBeNull )
            RETURN l_geographicMapCellPositionFactoryCanBeNull
        ELSE
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Reusing GeographicMapCellPositionFactory for TileLayer: " ):appendint_1( l_allBinaryTiledLayer:getDataId_0():intValue_0() ):toString_0(), Self, l_commonStrings:f_GET_INSTANCE )
            RETURN l_geographicMapCellPositionFactoryCanBeNull
        ENDIF
    RETURN NIL

    
METHOD getHashtable_0() CLASS GeographicMapCellPositionFactory_jstatics
        RETURN GeographicMapCellPositionFactory_jcls():f_hashtable



