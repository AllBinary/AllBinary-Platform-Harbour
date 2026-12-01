// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
#include "hbclass.ch"

CREATE CLASS DropCellPositionHistory INHERIT JObject
   VAR f_cellPositionFactory
   VAR f_positionList
   VAR f_layerList
   METHOD initFields_DropCellPositionHistory()
   METHOD jinit_DropCellPositionHistory_0()
   METHOD add_2(l_cellPosition, l_layerInterface)
   METHOD addAll_2(l_list, l_layerInterface)
   METHOD remove_1(l_cellPosition)
   METHOD removeAll_1(l_layerInterface)
   METHOD clear_0()
   METHOD isCellPositionWithDrop_1(l_cellPosition)
   METHOD anyCellPositionWithDrop_1(l_list)
   METHOD getCellPositionWithDrop_1(l_list)
   METHOD getLayerInterface_1(l_cellPosition)
ENDCLASS

CREATE CLASS DropCellPositionHistory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DropCellPositionHistory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DropCellPositionHistory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DropCellPositionHistory_jstatics
    ::f_SINGLETON := DropCellPositionHistory():jinit_DropCellPositionHistory_0()
   RETURN Self

METHOD initFields_DropCellPositionHistory() CLASS DropCellPositionHistory
   DropCellPositionHistory_jcls()
    ::f_cellPositionFactory := CellPositionFactory_jcls():getInstance_0()
    ::f_positionList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_layerList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_DropCellPositionHistory_0() CLASS DropCellPositionHistory
   ::JObject:jinit_JObject_0()
   ::initFields_DropCellPositionHistory()
   RETURN Self

    
METHOD getInstance_0() CLASS DropCellPositionHistory_jstatics
        RETURN DropCellPositionHistory_jcls():f_SINGLETON

    
METHOD add_2(l_cellPosition, l_layerInterface) CLASS DropCellPositionHistory
        Self:f_positionList:add_1( l_cellPosition )
        Self:f_layerList:add_1( l_layerInterface )
    RETURN NIL

    
METHOD addAll_2(l_list, l_layerInterface) CLASS DropCellPositionHistory
   LOCAL l_index, jvforN69154
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN69154 := .T.
        DO WHILE IIF( jvforN69154, ( jvforN69154 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            ::add_2( l_list:get_1( l_index ), l_layerInterface )
        ENDDO
    RETURN NIL

    
METHOD remove_1(l_cellPosition) CLASS DropCellPositionHistory
   LOCAL l_index
        l_index := Self:f_positionList:indexOf_1( l_cellPosition )
        IF ( l_index >= 0 )
            Self:f_positionList:removeAt_1( l_index )
            Self:f_layerList:removeAt_1( l_index )
        ENDIF
    RETURN NIL

    
METHOD removeAll_1(l_layerInterface) CLASS DropCellPositionHistory
   LOCAL l_index
        l_index := 0
        DO WHILE ( l_index != JR_I32( - ( 1 ) ) )
            l_index := Self:f_layerList:indexOf_1( l_layerInterface )
            IF ( l_index >= 0 )
                Self:f_positionList:removeAt_1( l_index )
                Self:f_layerList:removeAt_1( l_index )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD clear_0() CLASS DropCellPositionHistory
        Self:f_positionList:clear_0()
        Self:f_layerList:clear_0()
    RETURN NIL

    
METHOD isCellPositionWithDrop_1(l_cellPosition) CLASS DropCellPositionHistory
        RETURN Self:f_positionList:contains_1( l_cellPosition )

    
METHOD anyCellPositionWithDrop_1(l_list) CLASS DropCellPositionHistory
   LOCAL l_index, jvforN70005
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN70005 := .T.
        DO WHILE IIF( jvforN70005, ( jvforN70005 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF ::isCellPositionWithDrop_1( l_list:get_1( l_index ) )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD getCellPositionWithDrop_1(l_list) CLASS DropCellPositionHistory
   LOCAL l_cellPosition, l_index, jvforN70257
        l_cellPosition := NIL
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN70257 := .T.
        DO WHILE IIF( jvforN70257, ( jvforN70257 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_cellPosition := l_list:get_1( l_index )
            IF ::isCellPositionWithDrop_1( l_cellPosition )
                RETURN l_cellPosition
            ENDIF
        ENDDO
        RETURN Self:f_cellPositionFactory:f_NONE

    
METHOD getLayerInterface_1(l_cellPosition) CLASS DropCellPositionHistory
   LOCAL l_index
        l_index := Self:f_positionList:indexOf_1( l_cellPosition )
        IF ( l_index >= 0 )
            RETURN Self:f_layerList:get_1( l_index )
        ELSE
            RETURN AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
        ENDIF
    RETURN NIL



