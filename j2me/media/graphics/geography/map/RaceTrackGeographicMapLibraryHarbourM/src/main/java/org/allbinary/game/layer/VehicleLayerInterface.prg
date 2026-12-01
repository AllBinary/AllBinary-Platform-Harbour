// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS VehicleLayerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_VehicleLayerInterface_0()
   METHOD getGameKeyEventList_0()
   METHOD getSpeedBasicDecimal_0()
   METHOD isReadyForExplosion_0()
   METHOD getRotationAnimationInterface_0()
   METHOD setRotationAnimationInterface_1(l_animationInterface)
   METHOD isDestroyed_0()
   METHOD isFinish_0()
   METHOD getFinalPosition_0()
   METHOD handleFinish_0()
   METHOD getGeographicMapCellPositionTracking_0()
   METHOD getGeographicMapCellHistoryArray_0()
   METHOD setGeographicMapCellHistoryArray_1(l_geographicMapCellHistory)
ENDCLASS

CREATE CLASS VehicleLayerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VehicleLayerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VehicleLayerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VehicleLayerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS VehicleLayerInterface
   RETURN " LayerInterface VehiclePropertiesCompositeInterface " + ::JObject:jifaces()

METHOD jinit_VehicleLayerInterface_0() CLASS VehicleLayerInterface
   RETURN Self

    
METHOD getGameKeyEventList_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "getGameKeyEventList" ) )
   RETURN NIL

    
METHOD getSpeedBasicDecimal_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "getSpeedBasicDecimal" ) )
   RETURN NIL

    
METHOD isReadyForExplosion_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "isReadyForExplosion" ) )
   RETURN NIL

    
METHOD getRotationAnimationInterface_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "getRotationAnimationInterface" ) )
   RETURN NIL

    
METHOD setRotationAnimationInterface_1(l_animationInterface) CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "setRotationAnimationInterface" ) )
   RETURN NIL

    
METHOD isDestroyed_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "isDestroyed" ) )
   RETURN NIL

    
METHOD isFinish_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "isFinish" ) )
   RETURN NIL

    
METHOD getFinalPosition_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "getFinalPosition" ) )
   RETURN NIL

    
METHOD handleFinish_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "handleFinish" ) )
   RETURN NIL

    
METHOD getGeographicMapCellPositionTracking_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "getGeographicMapCellPositionTracking" ) )
   RETURN NIL

    
METHOD getGeographicMapCellHistoryArray_0() CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "getGeographicMapCellHistoryArray" ) )
   RETURN NIL

    
METHOD setGeographicMapCellHistoryArray_1(l_geographicMapCellHistory) CLASS VehicleLayerInterface
   Break( JR_AbstractMethod( "setGeographicMapCellHistoryArray" ) )
   RETURN NIL



