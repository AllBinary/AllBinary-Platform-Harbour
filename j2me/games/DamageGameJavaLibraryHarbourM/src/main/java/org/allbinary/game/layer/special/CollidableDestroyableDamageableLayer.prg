// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS CollidableDestroyableDamageableLayer INHERIT CollidableCompositeLayer
   VAR f_groupInterface
   VAR f_readyForExplosion_2 INIT .F.
   VAR f_initWidth INIT 0
   VAR f_initHeight INIT 0
   VAR f_initX INIT 0
   VAR f_initY INIT 0
   VAR f_initZ INIT 0
   VAR f_partInterfaceArrayP
   VAR f_pickupBehavior
   VAR f_allBinaryGameLayerManagerP
   VAR f_isDraggable INIT .F.
   VAR f_isDragged INIT .F.
   VAR f_isDropped INIT .F.
   MESSAGE initFields_CollidableDestroyable_89e34f9e86 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CollidableDestroyableDamageableLayer_4 METHOD jm2(l_groupInterface, l_name, l_layerInfo, l_viewPosition)
   METHOD initPosition_0()
   METHOD initPositionXYZ_3(l_x, l_y, l_z)
   METHOD paint_1(l_graphics)
   METHOD damage_2(l_damage, l_damageType)
   METHOD getDamage_1(l_damageType)
   METHOD isDestroyed_0()
   METHOD getGroupInterface_0()
   METHOD setGroupInterface_1(l_teamInterface)
   MESSAGE setAllBinaryGameLayerManager_1 METHOD jm3(l_allBinaryGameLayerManager)
   METHOD isReadyForExplosion_0()
   METHOD setReadyForExplosion_1(l_isReadyForExplosion)
   METHOD getInitWidth_0()
   METHOD getInitHeight_0()
   METHOD getInitX_0()
   METHOD getInitY_0()
   METHOD up_0()
   METHOD down_0()
   METHOD right_0()
   METHOD left_0()
   METHOD strafeLeft_0()
   METHOD strafeRight_0()
   METHOD fire_2(l_layerManager, l_gameKeyEvent)
   METHOD special1_2(l_layerManager, l_gameKeyEvent)
   METHOD special2_2(l_layerManager, l_gameKeyEvent)
   METHOD special3_2(l_layerManager, l_gameKeyEvent)
   METHOD special4_2(l_layerManager, l_gameKeyEvent)
   METHOD special5_2(l_layerManager, l_gameKeyEvent)
   METHOD upAnalog_1(l_yAnalogValue)
   METHOD downAnalog_1(l_yAnalogValue)
   METHOD rightAnalog_1(l_xAnalogValue)
   METHOD leftAnalog_1(l_xAnalogValue)
   METHOD rightTrigger_3(l_layerManager, l_gameKeyEvent, l_xAnalogValue)
   METHOD leftTrigger_3(l_layerManager, l_gameKeyEvent, l_xAnalogValue)
   METHOD onDestroyed_1(l_destroyedEvent)
   METHOD getPickupBehavior_0()
   METHOD setPickupBehavior_1(l_pickupBehavior)
   METHOD addPart_1(l_pickedUpLayerInterfaceFactoryInterface)
   METHOD setPartInterfaceArray_1(l_partInterfaceArray)
   METHOD getPartInterfaceArray_0()
   METHOD toStringAppend_1(l_stringBuffer)
   METHOD toString_0()
ENDCLASS

CREATE CLASS CollidableDestroyableDamageableLayer_jstatics
   VAR f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER
   VAR f_READYFOREXPLOSION_17 INIT e"ReadyForExplosion: "
   METHOD jclinit()
   METHOD getNullInstance_0()
ENDCLASS

FUNCTION CollidableDestroyableDamageableLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableDestroyableDamageableLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableDestroyableDamageableLayer_jstatics
    ::f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS CollidableDestroyableDamageableLayer
   CollidableDestroyableDamageableLayer_jcls()
    ::f_partInterfaceArrayP := PartInterfaceUtil_jcls():getZeroArray_0()
    ::f_allBinaryGameLayerManagerP := AllBinaryGameLayerManager_jcls():getNullInstance_0()
    ::f_isDraggable := .F.
    ::f_isDragged := .F.
    ::f_isDropped := .F.
   RETURN Self

METHOD jifaces() CLASS CollidableDestroyableDamageableLayer
   RETURN " DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface " + ::CollidableCompositeLayer:jifaces()

    
METHOD getNullInstance_0() CLASS CollidableDestroyableDamageableLayer_jstatics
        IF ( JR_Eq( CollidableDestroyableDamageableLayer_jcls():f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            CollidableDestroyableDamageableLayer_jcls():f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER := CollidableDestroyableDamageableLayer():jinit_CollidableDestroyableDamageableLayer_4( BasicGroupFactory_jcls():getInstance_0():f_NONE_ARRAY, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, RectangleFactory_jcls():f_SINGLETON, ViewPositionBase_jcls():f_NULL_VIEW_POSITION )
        ENDIF
        RETURN CollidableDestroyableDamageableLayer_jcls():f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER

    
METHOD jm2(l_groupInterface, l_name, l_layerInfo, l_viewPosition) CLASS CollidableDestroyableDamageableLayer
        ::CollidableCompositeLayer:jinit_CollidableCompositeLayer_4( l_name, l_layerInfo, l_viewPosition, CollidableNeverCollideBehaviorFactory_jcls():getInstance_0() )
        ::initFields_CollidableDestroyable_89e34f9e86()
        Self:f_initWidth := l_layerInfo:getWidth_0()
        Self:f_initHeight := l_layerInfo:getHeight_0()
        Self:f_groupInterface := l_groupInterface
        Self:f_pickupBehavior := PickupBehavior_jcls():getNullInstance_0()
   RETURN Self

    
METHOD initPosition_0() CLASS CollidableDestroyableDamageableLayer
        ::setPosition_3( Self:f_initX, Self:f_initY, Self:f_initZ )
    RETURN NIL

    
METHOD initPositionXYZ_3(l_x, l_y, l_z) CLASS CollidableDestroyableDamageableLayer
        Self:f_initX := l_x
        Self:f_initY := l_y
        Self:f_initZ := l_z
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS CollidableDestroyableDamageableLayer
        ::CollidableCompositeLayer:paint_1( l_graphics )
    RETURN NIL

    
METHOD damage_2(l_damage, l_damageType) CLASS CollidableDestroyableDamageableLayer
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD getDamage_1(l_damageType) CLASS CollidableDestroyableDamageableLayer
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD isDestroyed_0() CLASS CollidableDestroyableDamageableLayer
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD getGroupInterface_0() CLASS CollidableDestroyableDamageableLayer
        RETURN Self:f_groupInterface

    
METHOD setGroupInterface_1(l_teamInterface) CLASS CollidableDestroyableDamageableLayer
        Self:f_groupInterface := l_teamInterface
    RETURN NIL

    
METHOD jm3(l_allBinaryGameLayerManager) CLASS CollidableDestroyableDamageableLayer
        Self:f_allBinaryGameLayerManagerP := l_allBinaryGameLayerManager
        IF ( Self:f_allBinaryGameLayerManagerP == NIL )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
        ENDIF
    RETURN NIL

    
METHOD isReadyForExplosion_0() CLASS CollidableDestroyableDamageableLayer
        RETURN Self:f_readyForExplosion_2

    
METHOD setReadyForExplosion_1(l_isReadyForExplosion) CLASS CollidableDestroyableDamageableLayer
        Self:f_readyForExplosion_2 := l_isReadyForExplosion
    RETURN NIL

    
METHOD getInitWidth_0() CLASS CollidableDestroyableDamageableLayer
        RETURN Self:f_initWidth

    
METHOD getInitHeight_0() CLASS CollidableDestroyableDamageableLayer
        RETURN Self:f_initHeight

    
METHOD getInitX_0() CLASS CollidableDestroyableDamageableLayer
        RETURN Self:f_initX

    
METHOD getInitY_0() CLASS CollidableDestroyableDamageableLayer
        RETURN Self:f_initY

    
METHOD up_0() CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD down_0() CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD right_0() CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD left_0() CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD strafeLeft_0() CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD strafeRight_0() CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD fire_2(l_layerManager, l_gameKeyEvent) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD special1_2(l_layerManager, l_gameKeyEvent) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD special2_2(l_layerManager, l_gameKeyEvent) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD special3_2(l_layerManager, l_gameKeyEvent) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD special4_2(l_layerManager, l_gameKeyEvent) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD special5_2(l_layerManager, l_gameKeyEvent) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD upAnalog_1(l_yAnalogValue) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD downAnalog_1(l_yAnalogValue) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD rightAnalog_1(l_xAnalogValue) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD leftAnalog_1(l_xAnalogValue) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD rightTrigger_3(l_layerManager, l_gameKeyEvent, l_xAnalogValue) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD leftTrigger_3(l_layerManager, l_gameKeyEvent, l_xAnalogValue) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD onDestroyed_1(l_destroyedEvent) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD getPickupBehavior_0() CLASS CollidableDestroyableDamageableLayer
        RETURN Self:f_pickupBehavior

    
METHOD setPickupBehavior_1(l_pickupBehavior) CLASS CollidableDestroyableDamageableLayer
        Self:f_pickupBehavior := l_pickupBehavior
    RETURN NIL

    
METHOD addPart_1(l_pickedUpLayerInterfaceFactoryInterface) CLASS CollidableDestroyableDamageableLayer
    RETURN NIL

    
METHOD setPartInterfaceArray_1(l_partInterfaceArray) CLASS CollidableDestroyableDamageableLayer
        Self:f_partInterfaceArrayP := l_partInterfaceArray
    RETURN NIL

    
METHOD getPartInterfaceArray_0() CLASS CollidableDestroyableDamageableLayer
        RETURN Self:f_partInterfaceArrayP

    
METHOD toStringAppend_1(l_stringBuffer) CLASS CollidableDestroyableDamageableLayer
   LOCAL l_commonSeps, l_positionStrings, l_groupInterfaceArray, l_size, l_index, jvforN81306, l_pickupBehavior
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_positionStrings := PositionStrings_jcls():getInstance_0()
        ::CollidableCompositeLayer:toStringAppend_1( l_stringBuffer )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_groupInterfaceArray := ::getGroupInterface_0()
        l_size := Len( l_groupInterfaceArray )
        l_index := 0
        jvforN81306 := .T.
        DO WHILE IIF( jvforN81306, ( jvforN81306 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_stringBuffer:append_1( l_groupInterfaceArray[ l_index + 1 ]:toString_0() )
            l_stringBuffer:append_1( l_commonSeps:f_COMMA )
        ENDDO
        l_pickupBehavior := ::getPickupBehavior_0()
        IF ( l_pickupBehavior != NIL )
            l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
            l_stringBuffer:append_1( l_pickupBehavior:toString_0() )
        ENDIF
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( CollidableDestroyableDamageableLayer_jcls():f_READYFOREXPLOSION_17 )
        l_stringBuffer:appendboolean_1( Self:f_readyForExplosion_2 )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( Self:f_commonStrings:f_INIT )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_X_LABEL )
        l_stringBuffer:appendint_1( Self:f_initX )
        l_stringBuffer:append_1( l_positionStrings:f_Y_LABEL )
        l_stringBuffer:appendint_1( Self:f_initX )
        l_stringBuffer:append_1( l_positionStrings:f_Z_LABEL )
        l_stringBuffer:appendint_1( Self:f_initZ )
    RETURN NIL

    
METHOD toString_0() CLASS CollidableDestroyableDamageableLayer
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        ::toStringAppend_1( l_stringBuffer )
        RETURN l_stringBuffer:toString_0()



