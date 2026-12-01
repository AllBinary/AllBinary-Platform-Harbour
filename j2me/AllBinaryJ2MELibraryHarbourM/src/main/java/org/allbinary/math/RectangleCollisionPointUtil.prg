// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS RectangleCollisionPointUtil INHERIT JObject
   MESSAGE initFields_RectangleCollisionPointUtil METHOD jm1()
   METHOD jinit_RectangleCollisionPointUtil_0()
ENDCLASS

CREATE CLASS RectangleCollisionPointUtil_jstatics
   METHOD jclinit()
   METHOD allPointsInside_5(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_list)
   METHOD allPointsInsideCell_7(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_list, l_xCellSize, l_yCellSize)
ENDCLASS

FUNCTION RectangleCollisionPointUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleCollisionPointUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleCollisionPointUtil_jstatics
   RETURN Self

METHOD jm1() CLASS RectangleCollisionPointUtil
   RectangleCollisionPointUtil_jcls()
   RETURN Self

    
METHOD jinit_RectangleCollisionPointUtil_0() CLASS RectangleCollisionPointUtil
   ::JObject:jinit_JObject_0()
   ::initFields_RectangleCollisionPointUtil()
   RETURN Self

    
METHOD allPointsInside_5(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_list) CLASS RectangleCollisionPointUtil_jstatics
   LOCAL l_rectangleCollisionUtil, l_point, l_index
        l_rectangleCollisionUtil := RectangleCollisionUtil_jcls():getInstance_0()
        l_point := NIL
        l_index := l_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_point := l_list:f_objectArray[ l_index + 1 ]
            IF ( ! l_rectangleCollisionUtil:isInside_6( l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_point:getX_0(), l_point:getY_0() ) )
                RETURN .F.
            ENDIF
        ENDDO
        RETURN .T.

    
METHOD allPointsInsideCell_7(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_list, l_xCellSize, l_yCellSize) CLASS RectangleCollisionPointUtil_jstatics
   LOCAL l_rectangleCollisionUtil, l_point, l_index
        l_rectangleCollisionUtil := RectangleCollisionUtil_jcls():getInstance_0()
        l_point := NIL
        l_index := l_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_point := l_list:f_objectArray[ l_index + 1 ]
            IF ( ! l_rectangleCollisionUtil:isInside_6( l_rectX1, l_rectY1, l_rectX2, l_rectY2, JR_I32( l_point:getX_0() * l_xCellSize ), JR_I32( l_point:getY_0() * l_yCellSize ) ) )
                RETURN .F.
            ENDIF
        ENDDO
        RETURN .T.



