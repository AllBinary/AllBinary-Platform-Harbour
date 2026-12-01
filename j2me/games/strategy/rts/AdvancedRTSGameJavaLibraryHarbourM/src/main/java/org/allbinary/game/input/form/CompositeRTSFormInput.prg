// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS CompositeRTSFormInput INHERIT RTSFormInput
   VAR f_rtsFormInputArray
   VAR f_itemIndex
   VAR f_isPrimaryWaypointCreator INIT .F.
   METHOD initFields_CompositeRTSFormInput()
   METHOD jinit_CompositeRTSFormInput_3(l_groupInterface, l_isPrimaryWaypointCreator, l_itemIndex)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point)
   METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
   METHOD processSticky_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point)
   METHOD processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
   METHOD getSelectedStickyItemIndex_0()
   METHOD isStickyItemSelected_0()
   METHOD setStickyItemSelected_1(l_stickyItemSelected)
   METHOD getSelectedStickyItem_0()
   METHOD setSelectedStickyItem_1(l_selectedStickyItem)
ENDCLASS

CREATE CLASS CompositeRTSFormInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompositeRTSFormInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompositeRTSFormInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompositeRTSFormInput_jstatics
   RETURN Self

METHOD initFields_CompositeRTSFormInput() CLASS CompositeRTSFormInput
   CompositeRTSFormInput_jcls()
   RETURN Self

    
METHOD jinit_CompositeRTSFormInput_3(l_groupInterface, l_isPrimaryWaypointCreator, l_itemIndex) CLASS CompositeRTSFormInput
        ::RTSFormInput:jinit_RTSFormInput_1( l_groupInterface )
        ::initFields_CompositeRTSFormInput()
        Self:f_itemIndex := l_itemIndex
        Self:f_isPrimaryWaypointCreator := l_isPrimaryWaypointCreator
        Self:f_rtsFormInputArray := JR_NewArray( 2, NIL )
        Self:f_rtsFormInputArray[ 1 ] := WaypointRTSFormInput():jinit_WaypointRTSFormInput_2( Self:f_groupInterfaceArray, l_isPrimaryWaypointCreator )
        Self:f_rtsFormInputArray[ 2 ] := UnitRTSFormInput():jinit_UnitRTSFormInput_1( Self:f_groupInterfaceArray )
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS CompositeRTSFormInput
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface, l_size, l_index, jvforN80917
        ::RTSFormInput:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_size := Len( Self:f_rtsFormInputArray )
        l_index := 0
        jvforN80917 := .T.
        DO WHILE IIF( jvforN80917, ( jvforN80917 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_rtsFormInputArray[ l_index + 1 ]:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        ENDDO
    RETURN NIL

    
METHOD processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) CLASS CompositeRTSFormInput
   LOCAL l_scrollSelectionForm, l_index
        l_scrollSelectionForm := l_rtsPlayerLayerInterface:getCurrentScrollSelectionForm_0()
        l_index := l_scrollSelectionForm:getSelectedIndexForPoint_1( l_point )
        IF ( ::isStickyItemSelected_0() .AND. ( JR_Eq( l_associatedRtsLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) )
            IF ( ::getSelectedStickyItemIndex_0() <= Self:f_itemIndex[ 1 ] )
                Self:f_rtsFormInputArray[ 1 ]:processAtPoint_4( l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point )
            ENDIF
        ELSEIF ( l_index > Self:f_itemIndex[ 1 ] )
            Self:f_rtsFormInputArray[ 2 ]:processAtPoint_4( l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point )
        ENDIF
    RETURN NIL

    
METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) CLASS CompositeRTSFormInput
   LOCAL l_commonStrings
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( ( ( ( CommonLabels_jcls():getInstance_0():f_INDEX_LABEL + JR_Str( l_index ) ) + e" > " ) + JR_Str( Self:f_itemIndex[ 1 ] ) ), Self, l_commonStrings:f_PROCESS )
        IF ( ::isStickyItemSelected_0() .AND. ( JR_Eq( l_associatedRtsLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) )
            IF ( ::getSelectedStickyItemIndex_0() <= Self:f_itemIndex[ 1 ] )
                Self:f_rtsFormInputArray[ 1 ]:processGameSpecific_5( l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index )
            ENDIF
        ELSEIF ( l_index > Self:f_itemIndex[ 1 ] )
            Self:f_rtsFormInputArray[ 2 ]:processGameSpecific_5( l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index )
        ENDIF
    RETURN NIL

    
METHOD processSticky_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) CLASS CompositeRTSFormInput
        RETURN Self:f_rtsFormInputArray[ 1 ]:processSticky_4( l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point )

    
METHOD processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) CLASS CompositeRTSFormInput
        Self:f_rtsFormInputArray[ 1 ]:processStickyGameSpecific_5( l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index )
    RETURN NIL

    
METHOD getSelectedStickyItemIndex_0() CLASS CompositeRTSFormInput
        RETURN Self:f_rtsFormInputArray[ 1 ]:getSelectedStickyItemIndex_0()

    
METHOD isStickyItemSelected_0() CLASS CompositeRTSFormInput
        RETURN Self:f_rtsFormInputArray[ 1 ]:isStickyItemSelected_0()

    
METHOD setStickyItemSelected_1(l_stickyItemSelected) CLASS CompositeRTSFormInput
        Self:f_rtsFormInputArray[ 1 ]:setStickyItemSelected_1( l_stickyItemSelected )
    RETURN NIL

    
METHOD getSelectedStickyItem_0() CLASS CompositeRTSFormInput
        RETURN Self:f_rtsFormInputArray[ 1 ]:getSelectedStickyItem_0()

    
METHOD setSelectedStickyItem_1(l_selectedStickyItem) CLASS CompositeRTSFormInput
        Self:f_rtsFormInputArray[ 1 ]:setSelectedStickyItem_1( l_selectedStickyItem )
    RETURN NIL



