// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LayerPlacer INHERIT JObject
   VAR f_enumerationUtil
   VAR f_layerInterfaceVisitor
   VAR f_dimension
   METHOD initFields_LayerPlacer()
   METHOD jinit_LayerPlacer_2(l_layerInterfaceVisitor, l_dimension)
   METHOD processList_1(l_list)
   METHOD process_1(l_layerPlacementInterface)
   METHOD getPoint_1(l_layerPlacementInterface)
ENDCLASS

CREATE CLASS LayerPlacer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerPlacer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerPlacer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerPlacer_jstatics
   RETURN Self

METHOD initFields_LayerPlacer() CLASS LayerPlacer
   LayerPlacer_jcls()
    ::f_enumerationUtil := EnumerationUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_LayerPlacer_2(l_layerInterfaceVisitor, l_dimension) CLASS LayerPlacer
   ::JObject:jinit_JObject_0()
   ::initFields_LayerPlacer()
        Self:f_layerInterfaceVisitor := l_layerInterfaceVisitor
        Self:f_dimension := l_dimension
   RETURN Self

    
METHOD processList_1(l_list) CLASS LayerPlacer
   LOCAL l_size, l_layerPlacementInterface, l_index, jvforN70013
        l_size := l_list:size_0()
        l_layerPlacementInterface := NIL
        l_index := 0
        jvforN70013 := .T.
        DO WHILE IIF( jvforN70013, ( jvforN70013 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_layerPlacementInterface := l_list:f_objectArray[ l_index + 1 ]
            ::process_1( l_layerPlacementInterface )
        ENDDO
    RETURN NIL

    
METHOD process_1(l_layerPlacementInterface) CLASS LayerPlacer
   LOCAL l_relativePoint, l_layerInterfaceFactory, l_hashtable, l_enumeration, l_point, l_layerHashtable, l_x, l_y, l_z, l_layerInterface
        l_relativePoint := ::getPoint_1( l_layerPlacementInterface )
        l_layerInterfaceFactory := LayerInterfaceFactory_jcls():getInstance_0()
        l_hashtable := l_layerPlacementInterface:getInstance_0()
        l_enumeration := l_hashtable:keys_0()
        l_point := NIL
        l_layerHashtable := NIL
        l_x := 0
        l_y := 0
        l_z := 0
        l_layerInterface := NIL
        DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
            l_point := Self:f_enumerationUtil:nextElement_1( l_enumeration )
            l_layerHashtable := l_hashtable:get_1( l_point )
            l_x := JR_I32( l_point:getX_0() + l_relativePoint:getX_0() )
            l_y := JR_I32( l_point:getY_0() + l_relativePoint:getY_0() )
            l_z := JR_I32( l_point:getZ_0() + l_relativePoint:getZ_0() )
            l_layerInterface := l_layerInterfaceFactory:getNexInstance_4( l_layerHashtable, l_x, l_y, l_z )
            Self:f_layerInterfaceVisitor:visit_1( l_layerInterface )
        ENDDO
    RETURN NIL

    
METHOD getPoint_1(l_layerPlacementInterface) CLASS LayerPlacer
   LOCAL l_pointFactory, l_layerPlacementType, l_width, l_height, l_x, l_y
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_layerPlacementType := l_layerPlacementInterface:getLayerType_0()
        IF ( JR_Eq( l_layerPlacementType, LayerPlacementTypeFactory_jcls():getInstance_0():f_MAP ) )
            l_width := l_layerPlacementInterface:getWidth_0()
            l_height := l_layerPlacementInterface:getHeight_0()
            l_x := (JR_IDiv( (JR_I32( Self:f_dimension:getX_0() - l_width )), 2 ))
            l_y := (JR_IDiv( (JR_I32( Self:f_dimension:getY_0() - l_height )), 2 ))
            RETURN l_pointFactory:createXY_2( l_x, l_y )
        ELSEIF ( JR_Eq( l_layerPlacementType, LayerPlacementTypeFactory_jcls():getInstance_0():f_UP ) )
            l_width := l_layerPlacementInterface:getWidth_0()
            l_height := l_layerPlacementInterface:getHeight_0()
            l_x := (JR_IDiv( (JR_I32( Self:f_dimension:getX_0() - l_width )), 2 ))
            l_y := JR_I32( - ( l_height ) )
            RETURN l_pointFactory:createXY_2( l_x, l_y )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"PlacementType Not Recognized" ) ) )
        ENDIF
    RETURN NIL



