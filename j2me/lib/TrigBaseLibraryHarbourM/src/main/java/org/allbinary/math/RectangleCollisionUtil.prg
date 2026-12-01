// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS RectangleCollisionUtil INHERIT JObject
   METHOD initFields_RectangleCollisionUtil()
   METHOD jinit_RectangleCollisionUtil_0()
   METHOD isCollision_8(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2)
   METHOD isInside_6(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_x, l_y)
ENDCLASS

CREATE CLASS RectangleCollisionUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RectangleCollisionUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleCollisionUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleCollisionUtil_jstatics
    ::f_instance := RectangleCollisionUtil():jinit_RectangleCollisionUtil_0()
   RETURN Self

METHOD initFields_RectangleCollisionUtil() CLASS RectangleCollisionUtil
   RectangleCollisionUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS RectangleCollisionUtil_jstatics
        RETURN RectangleCollisionUtil_jcls():f_instance

    
METHOD jinit_RectangleCollisionUtil_0() CLASS RectangleCollisionUtil
   ::JObject:jinit_JObject_0()
   ::initFields_RectangleCollisionUtil()
   RETURN Self

    
METHOD isCollision_8(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2) CLASS RectangleCollisionUtil
        IF ( ( ( ( l_rect2X1 >= l_rectX2 ) .OR. ( l_rect2Y1 >= l_rectY2 ) ) .OR. ( l_rect2X2 <= l_rectX1 ) ) .OR. ( l_rect2Y2 <= l_rectY1 ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD isInside_6(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_x, l_y) CLASS RectangleCollisionUtil
        IF ( ( ( ( l_x >= l_rectX2 ) .OR. ( l_y >= l_rectY2 ) ) .OR. ( l_x <= l_rectX1 ) ) .OR. ( l_y <= l_rectY1 ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL



