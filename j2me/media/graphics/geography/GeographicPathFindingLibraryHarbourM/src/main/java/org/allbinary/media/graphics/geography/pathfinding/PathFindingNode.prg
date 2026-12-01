// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingNode INHERIT JObject
   VAR f_parent
   VAR f_geographicMapCellPosition
   METHOD initFields_PathFindingNode()
   METHOD jinit_PathFindingNode_2(l_parent, l_geographicMapCellPosition)
   METHOD getParentP_0()
   METHOD setGeographicMapCellPositionP_1(l_geographicMapCellPosition)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PathFindingNode_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingNode_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingNode_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingNode_jstatics
   RETURN Self

METHOD initFields_PathFindingNode() CLASS PathFindingNode
   PathFindingNode_jcls()
    ::f_parent := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
    ::f_geographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
   RETURN Self

    
METHOD jinit_PathFindingNode_2(l_parent, l_geographicMapCellPosition) CLASS PathFindingNode
   ::JObject:jinit_JObject_0()
   ::initFields_PathFindingNode()
        Self:f_parent := l_parent
        ::setGeographicMapCellPositionP_1( l_geographicMapCellPosition )
        IF ( JR_Eq( Self:f_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No GeographicMapCellPosition" ) ) )
        ENDIF
   RETURN Self

    
METHOD getParentP_0() CLASS PathFindingNode
        RETURN Self:f_parent

    
METHOD setGeographicMapCellPositionP_1(l_geographicMapCellPosition) CLASS PathFindingNode
        Self:f_geographicMapCellPosition := l_geographicMapCellPosition
    RETURN NIL

    
METHOD toString_0() CLASS PathFindingNode
   LOCAL l_stringBuffer, l_pathFindingNode
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JR_GetClass( Self ):getName_0() )
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_COLON_SEP )
        l_stringBuffer:append_1( e" Path: " )
        l_stringBuffer:append_1( Self:f_geographicMapCellPosition:toString_0() )
        l_pathFindingNode := ::getParentP_0()
        DO WHILE ( l_pathFindingNode != NIL )
            l_stringBuffer:append_1( l_pathFindingNode:f_geographicMapCellPosition:toString_0() )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
            l_pathFindingNode := l_pathFindingNode:getParentP_0()
        ENDDO
        RETURN l_stringBuffer:toString_0()



