// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapInterface INHERIT JObject
   METHOD jinit_GeographicMapInterface_0()
   METHOD getId_0()
   METHOD getName_0()
   METHOD reset_0()
   METHOD getAllBinaryTiledLayer_0()
   METHOD getCellPositionsAt_3(l_layer, l_currentCellPositionArray, l_cellPositionArray)
   METHOD getCellPositionAtXY_2(l_x, l_y)
   METHOD getCellPositionAtXYNoThrow_2(l_x, l_y)
   METHOD getCellTypeFromMapCellTypeInt_1(l_cellTypeId)
   METHOD getCellTypeAtXY_2(l_x, l_y)
   METHOD getCellTypeAt_1(l_geographicMapCellPosition)
   METHOD getGeographicMapCellPositionFactory_0()
   MESSAGE getGeographicMapCellPositionFact_21535f59ff METHOD jm1()
   METHOD getForegroundBasicColor_0()
   METHOD getBackgroundBasicColor_0()
ENDCLASS

CREATE CLASS GeographicMapInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapInterface_jstatics
   RETURN Self

METHOD jinit_GeographicMapInterface_0() CLASS GeographicMapInterface
   RETURN Self

    
METHOD getId_0() CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getId" ) )
   RETURN NIL

    
METHOD getName_0() CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD reset_0() CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "reset" ) )
   RETURN NIL

    
METHOD getAllBinaryTiledLayer_0() CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getAllBinaryTiledLayer" ) )
   RETURN NIL

    
METHOD getCellPositionsAt_3(l_layer, l_currentCellPositionArray, l_cellPositionArray) CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getCellPositionsAt" ) )
   RETURN NIL

    
METHOD getCellPositionAtXY_2(l_x, l_y) CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getCellPositionAtXY" ) )
   RETURN NIL

    
METHOD getCellPositionAtXYNoThrow_2(l_x, l_y) CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getCellPositionAtXYNoThrow" ) )
   RETURN NIL

    
METHOD getCellTypeFromMapCellTypeInt_1(l_cellTypeId) CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getCellTypeFromMapCellTypeInt" ) )
   RETURN NIL

    
METHOD getCellTypeAtXY_2(l_x, l_y) CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getCellTypeAtXY" ) )
   RETURN NIL

    
METHOD getCellTypeAt_1(l_geographicMapCellPosition) CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getCellTypeAt" ) )
   RETURN NIL

    
METHOD getGeographicMapCellPositionFactory_0() CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getGeographicMapCellPositionFactory" ) )
   RETURN NIL

    
METHOD jm1() CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getGeographicMapCellPositionFactoryInterface" ) )
   RETURN NIL

    
METHOD getForegroundBasicColor_0() CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getForegroundBasicColor" ) )
   RETURN NIL

    
METHOD getBackgroundBasicColor_0() CLASS GeographicMapInterface
   Break( JR_AbstractMethod( "getBackgroundBasicColor" ) )
   RETURN NIL



