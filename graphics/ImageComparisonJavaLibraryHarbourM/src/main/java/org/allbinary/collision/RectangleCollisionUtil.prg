// Generated Code Do Not Modify
// package org.allbinary.collision
#include "hbclass.ch"

CREATE CLASS RectangleCollisionUtil INHERIT JObject
   METHOD initFields_RectangleCollisionUtil()
   METHOD jinit_RectangleCollisionUtil_0()
ENDCLASS

CREATE CLASS RectangleCollisionUtil_jstatics
   METHOD jclinit()
   METHOD isCollision_2_Rectangle_GPoint(l_rectangle, l_point)
   MESSAGE isCollision_2_Rectangle_Rectangle METHOD jm1(l_rectangle1, l_rectangle2)
   METHOD isCollision_8(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2)
   METHOD isCollision_2(a1, a2)
ENDCLASS

FUNCTION RectangleCollisionUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleCollisionUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleCollisionUtil_jstatics
   RETURN Self

METHOD initFields_RectangleCollisionUtil() CLASS RectangleCollisionUtil
   RectangleCollisionUtil_jcls()
   RETURN Self

    
METHOD jinit_RectangleCollisionUtil_0() CLASS RectangleCollisionUtil
   ::JObject:jinit_JObject_0()
   ::initFields_RectangleCollisionUtil()
   RETURN Self

    
METHOD isCollision_2_Rectangle_GPoint(l_rectangle, l_point) CLASS RectangleCollisionUtil_jstatics
        IF ( ( ( ( l_point:getX_0() > (JR_I32( l_rectangle:f_x + l_rectangle:getWidth_0() )) ) .OR. ( l_point:getY_0() > (JR_I32( l_rectangle:f_y + l_rectangle:getHeight_0() )) ) ) .OR. ( l_point:getX_0() < l_rectangle:f_x ) ) .OR. ( l_point:getY_0() < l_rectangle:f_y ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD jm1(l_rectangle1, l_rectangle2) CLASS RectangleCollisionUtil_jstatics
        RETURN RectangleCollisionUtil_jcls():isCollision_8( l_rectangle1:f_x, l_rectangle1:f_y, JR_I32( l_rectangle1:f_x + l_rectangle1:f_width ), JR_I32( l_rectangle1:f_y + l_rectangle1:f_height ), l_rectangle2:f_x, l_rectangle2:f_y, JR_I32( l_rectangle2:f_x + l_rectangle2:f_width ), JR_I32( l_rectangle2:f_y + l_rectangle2:f_height ) )

    
METHOD isCollision_8(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2) CLASS RectangleCollisionUtil_jstatics
        IF ( ( ( ( l_rect2X1 >= l_rectX2 ) .OR. ( l_rect2Y1 >= l_rectY2 ) ) .OR. ( l_rect2X2 <= l_rectX1 ) ) .OR. ( l_rect2Y2 <= l_rectY1 ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL


METHOD isCollision_2(a1, a2) CLASS RectangleCollisionUtil_jstatics
    IF JR_IsA(a1, "Rectangle") .AND. JR_IsA(a2, "GPoint")
        RETURN ::isCollision_2_Rectangle_GPoint(a1, a2)
    ENDIF
    IF JR_IsA(a1, "Rectangle") .AND. JR_IsA(a2, "Rectangle")
        RETURN ::isCollision_2_Rectangle_Rectangle(a1, a2)
    ENDIF
    RETURN ::isCollision_2_Rectangle_GPoint(a1, a2)


