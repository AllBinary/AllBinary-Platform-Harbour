// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS RTSFormInput INHERIT JObject
   VAR f_logUtil
   VAR f_groupCommonFactory
   VAR f_hashtable
   VAR f_newUnconstructedRTSLayerInterfaceArray
   VAR f_groupInterfaceArray
   VAR f_selectedGeographicCellPosition
   VAR f_stickyItemSelected INIT .F.
   VAR f_selectedStickyItemIndex INIT 0
   VAR f_selectedStickyItem
   METHOD initFields_RTSFormInput()
   METHOD jinit_RTSFormInput_1(l_groupInterfaceArray)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point)
   METHOD process_1(l_layerManager)
   METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
   METHOD processSticky_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point)
   METHOD processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
   METHOD getItemAt_2(l_rtsPlayerLayerInterface, l_point)
   METHOD getIndexAt_2(l_rtsPlayerLayerInterface, l_point)
   METHOD getInstance_3(l_layerManager, l_aItem, l_geographicMapCellPosition)
   METHOD getSelectedGeographicCellPosition_0()
   METHOD setSelectedGeographicCellPosition_1(l_selectedGeographicCellPosition)
   METHOD isStickyItemSelected_0()
   METHOD setStickyItemSelected_1(l_stickyItemSelected)
   METHOD getSelectedStickyItem_0()
   METHOD setSelectedStickyItem_1(l_selectedStickyItem)
   METHOD getSelectedStickyItemIndex_0()
   METHOD setSelectedStickyItemIndex_1(l_selectedStickyItemIndex)
   METHOD getHashtable_0()
ENDCLASS

CREATE CLASS RTSFormInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSFormInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSFormInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSFormInput_jstatics
   RETURN Self

METHOD initFields_RTSFormInput() CLASS RTSFormInput
   RTSFormInput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_groupCommonFactory := GroupCommonFactory_jcls():getInstance_0()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
    ::f_newUnconstructedRTSLayerInterfaceArray := JR_NewArray( 7, NIL )
    ::f_selectedGeographicCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_selectedStickyItem := ABCustomItem_jcls():getNullInstance_0()
   RETURN Self

    
METHOD jinit_RTSFormInput_1(l_groupInterfaceArray) CLASS RTSFormInput
   LOCAL l_size, l_index, jvforN83602
   ::JObject:jinit_JObject_0()
   ::initFields_RTSFormInput()
        l_size := Len( Self:f_newUnconstructedRTSLayerInterfaceArray )
        l_index := 0
        jvforN83602 := .T.
        DO WHILE IIF( jvforN83602, ( jvforN83602 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_newUnconstructedRTSLayerInterfaceArray[ l_index + 1 ] := CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
        ENDDO
        Self:f_groupInterfaceArray := l_groupInterfaceArray
        Self:f_hashtable:put_2( DirectionFactory_jcls():getInstance_0():f_NAME, DirectionFactory_jcls():getInstance_0():f_DOWN )
        IF ( l_groupInterfaceArray != NIL )
            Self:f_hashtable:put_2( Self:f_groupCommonFactory:f_ID, l_groupInterfaceArray )
        ENDIF
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS RTSFormInput
    RETURN NIL

    
METHOD processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) CLASS RTSFormInput
   LOCAL l_index, l_scrollSelectionForm, l_item
        l_index := ::getIndexAt_2( l_rtsPlayerLayerInterface, l_point )
        IF ( l_index < 0 )
            RETURN NIL
        ENDIF
        l_scrollSelectionForm := l_rtsPlayerLayerInterface:getCurrentScrollSelectionForm_0()
        l_item := l_scrollSelectionForm:get_1( l_index )
        IF ( l_item == NIL )
            RETURN NIL
        ENDIF
        ::processGameSpecific_5( l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index )
    RETURN NIL

    
METHOD process_1(l_layerManager) CLASS RTSFormInput
        ::setAllBinaryGameLayerManager_1( l_layerManager )
    RETURN NIL

    
METHOD processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) CLASS RTSFormInput
    RETURN NIL

    
METHOD processSticky_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) CLASS RTSFormInput
   LOCAL l_index, l_scrollSelectionForm, l_item
        l_index := ::getIndexAt_2( l_rtsPlayerLayerInterface, l_point )
        IF ( l_index < 0 )
            RETURN .F.
        ENDIF
        l_scrollSelectionForm := l_rtsPlayerLayerInterface:getCurrentScrollSelectionForm_0()
        l_item := l_scrollSelectionForm:get_1( l_index )
        IF ( l_item == NIL )
            RETURN .F.
        ENDIF
        ::processStickyGameSpecific_5( l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index )
        RETURN .T.

    
METHOD processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) CLASS RTSFormInput
    RETURN NIL

    
METHOD getItemAt_2(l_rtsPlayerLayerInterface, l_point) CLASS RTSFormInput
   LOCAL l_scrollSelectionForm
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Point: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_point ) ):toString_0(), Self, e"getItemAt" )
        l_scrollSelectionForm := l_rtsPlayerLayerInterface:getCurrentScrollSelectionForm_0()
        RETURN l_scrollSelectionForm:getSelectedItem_1( l_point )

    
METHOD getIndexAt_2(l_rtsPlayerLayerInterface, l_point) CLASS RTSFormInput
   LOCAL l_scrollSelectionForm
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Point: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_point ) ):toString_0(), Self, e"getItemAt" )
        l_scrollSelectionForm := l_rtsPlayerLayerInterface:getCurrentScrollSelectionForm_0()
        RETURN l_scrollSelectionForm:getSelectedIndexForPoint_1( l_point )

    
METHOD getInstance_3(l_layerManager, l_aItem, l_geographicMapCellPosition) CLASS RTSFormInput
   LOCAL l_item, l_layerInterfaceFactoryInterface, l_cellPoint
        l_item := l_aItem
        l_layerInterfaceFactoryInterface := l_item:getLayerInterfaceFactoryInterface_0()
        l_cellPoint := l_geographicMapCellPosition:getPoint_0()
        IF ( l_layerInterfaceFactoryInterface != NIL )
            Self:f_hashtable:put_2( AllBinaryGameLayerManager_jcls():f_ID, l_layerManager )
            RETURN l_layerInterfaceFactoryInterface:getNextInstance_4( ::getHashtable_0(), l_cellPoint:getX_0(), l_cellPoint:getY_0(), l_cellPoint:getZ_0() )
        ENDIF
        RETURN CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()

    
METHOD getSelectedGeographicCellPosition_0() CLASS RTSFormInput
        RETURN Self:f_selectedGeographicCellPosition

    
METHOD setSelectedGeographicCellPosition_1(l_selectedGeographicCellPosition) CLASS RTSFormInput
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Selected GeographicMapCellPosition: " ):append_1( l_selectedGeographicCellPosition:toString_0() ):toString_0(), Self, e"setSelectedGeographicCellPosition" )
        Self:f_selectedGeographicCellPosition := l_selectedGeographicCellPosition
    RETURN NIL

    
METHOD isStickyItemSelected_0() CLASS RTSFormInput
        RETURN Self:f_stickyItemSelected

    
METHOD setStickyItemSelected_1(l_stickyItemSelected) CLASS RTSFormInput
        Self:f_stickyItemSelected := l_stickyItemSelected
    RETURN NIL

    
METHOD getSelectedStickyItem_0() CLASS RTSFormInput
        RETURN Self:f_selectedStickyItem

    
METHOD setSelectedStickyItem_1(l_selectedStickyItem) CLASS RTSFormInput
        Self:f_selectedStickyItem := l_selectedStickyItem
    RETURN NIL

    
METHOD getSelectedStickyItemIndex_0() CLASS RTSFormInput
        RETURN Self:f_selectedStickyItemIndex

    
METHOD setSelectedStickyItemIndex_1(l_selectedStickyItemIndex) CLASS RTSFormInput
        Self:f_selectedStickyItemIndex := l_selectedStickyItemIndex
    RETURN NIL

    
METHOD getHashtable_0() CLASS RTSFormInput
        RETURN Self:f_hashtable



