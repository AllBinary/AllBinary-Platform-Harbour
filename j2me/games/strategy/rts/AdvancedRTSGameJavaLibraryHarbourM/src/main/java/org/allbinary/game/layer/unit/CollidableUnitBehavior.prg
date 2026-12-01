// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS CollidableUnitBehavior INHERIT CollidableRTSBehavior
   VAR f_layerPartialCellPositionsUtil
   VAR f_simpleSteeringVisitor
   METHOD initFields_CollidableUnitBehavior()
   METHOD jinit_CollidableUnitBehavior_1(l_collidable)
   METHOD collideNone_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD steer_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD chase_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideUnit_2(l_ownerLayer, l_unitLayer)
ENDCLASS

CREATE CLASS CollidableUnitBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableUnitBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableUnitBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableUnitBehavior_jstatics
   RETURN Self

METHOD initFields_CollidableUnitBehavior() CLASS CollidableUnitBehavior
   CollidableUnitBehavior_jcls()
    ::f_layerPartialCellPositionsUtil := LayerPartialCellPositionsUtil_jcls():getInstance_0()
    ::f_simpleSteeringVisitor := CollidableUnitBehavior_SimpleSteeringVisitor():jinit_CollidableUnitBehavior_Sim_3412d93e9e()
   RETURN Self

    
METHOD jinit_CollidableUnitBehavior_1(l_collidable) CLASS CollidableUnitBehavior
        ::CollidableRTSBehavior:jinit_CollidableRTSBehavior_1( l_collidable )
        ::initFields_CollidableUnitBehavior()
   RETURN Self

    
METHOD collideNone_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableUnitBehavior
   LOCAL l_rtsLayer
        ::chase_2( l_ownerLayer, l_collidableInterfaceCompositeInterface )
        l_rtsLayer := l_collidableInterfaceCompositeInterface
        IF ( l_rtsLayer:getType_0() == UnitLayer_jcls():getStaticType_0() )
            ::collideUnit_2( l_ownerLayer, l_rtsLayer )
        ENDIF
    RETURN NIL

    
METHOD steer_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableUnitBehavior
   LOCAL l_ownerUnitLayer, l_unitLayer, l_angleInfo2, l_angleInfo, l_angle
        l_ownerUnitLayer := l_ownerLayer
        l_unitLayer := l_collidableInterfaceCompositeInterface
        l_angleInfo2 := l_unitLayer:getRotationAnimationInterface_0():getAngleInfoP_0()
        l_angleInfo := l_ownerUnitLayer:getRotationAnimationInterface_0():getAngleInfoP_0()
        l_angle := JR_I32( l_angleInfo:getAngle_0() - l_angleInfo2:getAngle_0() )
        IF ( ( l_angle < 90 ) .OR. ( l_angle > 270 ) )
            RETURN .T.
        ELSEIF ( ( l_angle >= 90 ) .OR. ( l_angle <= 270 ) )
            l_ownerUnitLayer:getGameKeyEventList_0():add_1( GameKeyEventFactory_jcls():getInstance_0():getInstanceForKey_2( l_ownerUnitLayer, Canvas_jcls():f_RIGHT ) )
            RETURN .F.
        ENDIF
        Break( JR_Throwable( Exception():jinit_Exception_1( e"Error" ) ) )

    
METHOD chase_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableUnitBehavior
   LOCAL l_rtsLayer, l_ownerUnitLayer, l_list
        l_rtsLayer := l_collidableInterfaceCompositeInterface
        IF ( l_rtsLayer:getType_0() == UnitLayer_jcls():getStaticType_0() )
            IF ( ! Self:f_simpleSteeringVisitor:getList_0():contains_1( l_collidableInterfaceCompositeInterface ) )
                Self:f_simpleSteeringVisitor:getList_0():add_1( l_collidableInterfaceCompositeInterface )
            ENDIF
            l_ownerUnitLayer := l_ownerLayer
            l_list := l_ownerUnitLayer:getUnitWaypointBehavior_0():getSteeringVisitorList_0()
            IF ( ! l_list:contains_1( Self:f_simpleSteeringVisitor ) )
                l_list:add_1( Self:f_simpleSteeringVisitor )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD collideUnit_2(l_ownerLayer, l_unitLayer) CLASS CollidableUnitBehavior
   LOCAL l_ownerUnitLayer, l_partialPositionList, l_geographicMapCompositeInterface, l_geographicMapInterface, l_basicGeographicMap, l_dropCellPositionHistory, l_tiledLayerUtil, l_tiledLayer, l_diff, l_x, l_y
        l_ownerUnitLayer := l_ownerLayer
        l_partialPositionList := UnitLayer_jcls():getPartialpositionlist_0()
        l_geographicMapCompositeInterface := l_ownerUnitLayer:f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_basicGeographicMap := l_geographicMapInterface
        l_dropCellPositionHistory := DropCellPositionHistory_jcls():getInstance_0()
        l_tiledLayerUtil := TiledLayerUtil_jcls():getInstance_0()
        l_tiledLayer := l_basicGeographicMap:getAllBinaryTiledLayer_0()
        IF ( ( l_ownerLayer:getXP_0() < l_unitLayer:getXP_0() ) .AND. ( l_ownerLayer:getX2_0() > l_unitLayer:getXP_0() ) )
            l_diff := JR_I32( l_ownerLayer:getWidth_0() + 1 )
            Self:f_layerPartialCellPositionsUtil:getAllDXY_5( l_basicGeographicMap, l_ownerLayer, JR_I32( - ( l_diff ) ), 0, l_partialPositionList )
            IF ( ! l_dropCellPositionHistory:anyCellPositionWithDrop_1( l_partialPositionList ) )
                l_x := JR_I32( l_unitLayer:getXP_0() - l_diff )
                l_y := l_ownerLayer:getYP_0()
                l_x := l_tiledLayerUtil:keepOnMapX_3( l_tiledLayer, l_x, l_ownerLayer:getWidth_0() )
                l_y := l_tiledLayerUtil:keepOnMapY_3( l_tiledLayer, l_y, l_ownerLayer:getHeight_0() )
                l_ownerLayer:setPosition_3( l_x, l_y, l_ownerLayer:getZP_0() )
            ENDIF
            Self:f_layerPartialCellPositionsUtil:getAllDXY_5( l_basicGeographicMap, l_unitLayer, l_diff, 0, l_partialPositionList )
            IF ( ! l_dropCellPositionHistory:anyCellPositionWithDrop_1( l_partialPositionList ) )
                l_x := JR_I32( l_unitLayer:getXP_0() + l_diff )
                l_y := l_unitLayer:getYP_0()
                l_x := l_tiledLayerUtil:keepOnMapX_3( l_tiledLayer, l_x, l_unitLayer:getWidth_0() )
                l_y := l_tiledLayerUtil:keepOnMapY_3( l_tiledLayer, l_y, l_unitLayer:getHeight_0() )
                l_unitLayer:setPosition_3( l_x, l_y, l_unitLayer:getZP_0() )
            ENDIF
        ENDIF
        IF ( ( l_ownerLayer:getYP_0() < l_unitLayer:getYP_0() ) .AND. ( l_ownerLayer:getY2_0() > l_unitLayer:getYP_0() ) )
            l_diff := JR_I32( l_ownerLayer:getHeight_0() + 1 )
            Self:f_layerPartialCellPositionsUtil:getAllDXY_5( l_basicGeographicMap, l_ownerLayer, 0, JR_I32( - ( l_diff ) ), l_partialPositionList )
            IF ( ! l_dropCellPositionHistory:anyCellPositionWithDrop_1( l_partialPositionList ) )
                l_x := l_ownerLayer:getXP_0()
                l_y := JR_I32( l_unitLayer:getYP_0() - l_diff )
                l_x := l_tiledLayerUtil:keepOnMapX_3( l_tiledLayer, l_x, l_ownerLayer:getWidth_0() )
                l_y := l_tiledLayerUtil:keepOnMapY_3( l_tiledLayer, l_y, l_ownerLayer:getHeight_0() )
                l_ownerLayer:setPosition_3( l_x, l_y, l_ownerLayer:getZP_0() )
            ENDIF
            Self:f_layerPartialCellPositionsUtil:getAllDXY_5( l_basicGeographicMap, l_unitLayer, 0, l_diff, l_partialPositionList )
            IF ( ! l_dropCellPositionHistory:anyCellPositionWithDrop_1( l_partialPositionList ) )
                l_x := l_unitLayer:getXP_0()
                l_y := JR_I32( l_unitLayer:getYP_0() + l_diff )
                l_x := l_tiledLayerUtil:keepOnMapX_3( l_tiledLayer, l_x, l_unitLayer:getWidth_0() )
                l_y := l_tiledLayerUtil:keepOnMapY_3( l_tiledLayer, l_y, l_unitLayer:getHeight_0() )
                l_unitLayer:setPosition_3( l_x, l_y, l_unitLayer:getZP_0() )
            ENDIF
        ENDIF
    RETURN NIL


CREATE CLASS CollidableUnitBehavior_SimpleSteeringVisitor INHERIT SteeringVisitor
   MESSAGE initFields_CollidableUnitBehavio_9610cf14f4 METHOD jm1()
   MESSAGE jinit_CollidableUnitBehavior_Sim_3412d93e9e METHOD jm2()
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS CollidableUnitBehavior_SimpleSteeringVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableUnitBehavior_SimpleSteeringVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableUnitBehavior_SimpleSteeringVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableUnitBehavior_SimpleSteeringVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableUnitBehavior_SimpleSteeringVisitor
   CollidableUnitBehavior_SimpleSteeringVisitor_jcls()
   RETURN Self

METHOD jm2() CLASS CollidableUnitBehavior_SimpleSteeringVisitor
   ::SteeringVisitor:jinit_SteeringVisitor_0()
   ::initFields_CollidableUnitBehavio_9610cf14f4()
   RETURN Self

        
METHOD visit_1(l_anyType) CLASS CollidableUnitBehavior_SimpleSteeringVisitor
   LOCAL l_logUtil, l_ownerLayer, l_allbinaryLayer, l_clear, jvrv, jvx := "", jvcN86941, l_e, l_commonStrings
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_ownerLayer := l_anyType
                IF ( ::getList_0():size_0() > 0 )
                    l_allbinaryLayer := ::getList_0():get_1( 0 )
                    l_clear := ::steer_2( l_ownerLayer, l_allbinaryLayer )
                    IF l_clear
                        ::getList_0():clear_0()
                        jvrv := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                    jvrv := BooleanFactory_jcls():getInstance_0():f_TRUE
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
                jvrv := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
                jvx := "r"
                Break( JR_Esc() )
            RECOVER USING jvcN86941
                IF ValType( jvcN86941 ) != "C"
                    jvcN86941 := JR_Caught( jvcN86941 )
                    IF JR_InstanceOf( jvcN86941, "Exception" )
                    l_e := jvcN86941
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"visit", l_e )
                RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT
                    ELSE
                        Break( jvcN86941 )
                    ENDIF
                ENDIF
            END SEQUENCE
            IF jvx == "r"
                RETURN jvrv
            ENDIF
            IF jvx == "r"
                RETURN jvrv
            ENDIF
            IF jvx == "r"
                RETURN jvrv
            ENDIF
        RETURN NIL



