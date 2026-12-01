// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS SelectAdvancedRTSLayerVisitor INHERIT Visitor
   VAR f_selectedRTSLayersPlayerGameInput
   MESSAGE initFields_SelectAdvancedRTSLayerVisitor METHOD jm1()
   MESSAGE jinit_SelectAdvancedRTSLayerVisitor_1 METHOD jm2(l_selectedRTSLayersPlayerGameInput)
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS SelectAdvancedRTSLayerVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectAdvancedRTSLayerVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectAdvancedRTSLayerVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectAdvancedRTSLayerVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS SelectAdvancedRTSLayerVisitor
   SelectAdvancedRTSLayerVisitor_jcls()
   RETURN Self

    
METHOD jm2(l_selectedRTSLayersPlayerGameInput) CLASS SelectAdvancedRTSLayerVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_SelectAdvancedRTSLayerVisitor()
        Self:f_selectedRTSLayersPlayerGameInput := l_selectedRTSLayersPlayerGameInput
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS SelectAdvancedRTSLayerVisitor
   LOCAL l_selectedLayer, l_rtsGameLayer, l_assignWaypointsUtil, l_list, l_currentRTSLayer, l_unitLayer, l_index, jvforN78927
        l_selectedLayer := l_anyType
        IF ( ( ! JR_Eq( l_selectedLayer, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) .AND. ( l_selectedLayer:getType_0() == BuildingLayer_jcls():getStaticType_0() ) )
            l_rtsGameLayer := l_selectedLayer
            l_assignWaypointsUtil := AssignWaypointsUtil_jcls():getInstance_0()
            l_list := Self:f_selectedRTSLayersPlayerGameInput:getSelectedBasicArrayList_0()
            l_currentRTSLayer := NIL
            l_unitLayer := NIL
            l_index := JR_I32( l_list:size_0() - 1 )
            jvforN78927 := .T.
            DO WHILE IIF( jvforN78927, ( jvforN78927 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_currentRTSLayer := l_list:get_1( l_index )
                IF ( l_currentRTSLayer:getType_0() == UnitLayer_jcls():getStaticType_0() )
                    l_unitLayer := l_currentRTSLayer
                    l_unitLayer:setParentLayer_1( l_rtsGameLayer )
                    l_assignWaypointsUtil:set_2( l_unitLayer, l_rtsGameLayer )
                ENDIF
            ENDDO
        ENDIF
        RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT



