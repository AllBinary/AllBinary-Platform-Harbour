// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointLayer INHERIT AdvancedRTSGameLayer
   METHOD initFields_WaypointLayer()
   METHOD jinit_WaypointLayer_10(l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y)
   METHOD construct_1(l_rtsPlayerLayerInterface)
   METHOD paint_1(l_graphics)
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD damage_2(l_damage, l_damageType)
   METHOD getDamage_1(l_damageType)
   METHOD setDestroyed_1(l_destroyed)
   METHOD getType_0()
   METHOD isSelfUpgradeable_0()
ENDCLASS

CREATE CLASS WaypointLayer_jstatics
   METHOD jclinit()
   METHOD getStaticType_0()
ENDCLASS

FUNCTION WaypointLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointLayer_jstatics
   RETURN Self

METHOD initFields_WaypointLayer() CLASS WaypointLayer
   WaypointLayer_jcls()
   RETURN Self

    
METHOD jinit_WaypointLayer_10(l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y) CLASS WaypointLayer
        ::AdvancedRTSGameLayer:jinit_AdvancedRTSGameLayer_18( l_remoteInfo, l_parentLayer, AdvancedRTSProperties_jcls():createProperties_0(), l_groupInterface, l_rootName, l_name, Health():jinit_Health_1( 1000 ), NullRTSFormInputFactory_jcls():getInstance_0(), l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y, TileLayerPositionIntoViewPosition():jinit_TileLayerPositionIntoViewPosition_0() )
        ::initFields_WaypointLayer()
        ::setCollidableInferface_1( CollidableWaypointBehavior():jinit_CollidableWaypointBehavior_1( .T. ) )
        ::getWaypointBehavior_0():setWaypoint_1( Waypoint():jinit_Waypoint_2( Self, AttackSound_jcls():getInstance_0() ) )
        ::setAnimationInterface_1( Self:f_indexedButShouldBeRotationAnim_b6bfe62e77 )
   RETURN Self

    
METHOD construct_1(l_rtsPlayerLayerInterface) CLASS WaypointLayer
        Self:f_percentCompleteP := 100
        ::initVisibility_1( l_rtsPlayerLayerInterface )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS WaypointLayer
        IF ::isVisible_0()
            ::AdvancedRTSGameLayer:paint_1( l_graphics )
        ENDIF
    RETURN NIL

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS WaypointLayer
   LOCAL jvcN79855, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_indexedButShouldBeRotationAnim_b6bfe62e77:nextFrame_0()
        RECOVER USING jvcN79855
            IF ValType( jvcN79855 ) != "C"
                jvcN79855 := JR_Caught( jvcN79855 )
                IF JR_InstanceOf( jvcN79855, "Exception" )
                l_e := jvcN79855
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"processTick", l_e )
                ELSE
                    Break( jvcN79855 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD damage_2(l_damage, l_damageType) CLASS WaypointLayer
    RETURN NIL

    
METHOD getDamage_1(l_damageType) CLASS WaypointLayer
        RETURN 0

    
METHOD setDestroyed_1(l_destroyed) CLASS WaypointLayer
        ::AdvancedRTSGameLayer:setDestroyed_1( l_destroyed )
        IF ::isDestroyed_0()
            WaypointCellPositionHistory_jcls():getInstance_0():removeLayer_1( Self )
        ENDIF
    RETURN NIL

    
METHOD getType_0() CLASS WaypointLayer
        RETURN WaypointLayer_jcls():getStaticType_0()

    
METHOD getStaticType_0() CLASS WaypointLayer_jstatics
        RETURN 4

    
METHOD isSelfUpgradeable_0() CLASS WaypointLayer
        RETURN .F.



