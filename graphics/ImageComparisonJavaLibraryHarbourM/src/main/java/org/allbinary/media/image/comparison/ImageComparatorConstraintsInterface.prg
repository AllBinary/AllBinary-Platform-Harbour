// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ImageComparatorConstraintsInterface INHERIT JObject
   MESSAGE jinit_ImageComparatorConstraintsInterface_0 METHOD jm1()
   MESSAGE getMaxNonMatchingPixelDeltas_0 METHOD jm2()
   MESSAGE isCollisionWithAvoidRectangles_1_Rectangle METHOD jm3(l_rectangle)
   MESSAGE isCollisionWithAvoidRectangles_1_GPoint METHOD jm4(l_point)
   METHOD isColorAllowed_3(l_frame, l_point, l_color)
   METHOD isImageValid_1(l_bufferedImage)
   METHOD isFrameAllowed_1(l_frame)
   MESSAGE isCollisionWithAvoidRectangles_1 METHOD jm5(a1)
ENDCLASS

CREATE CLASS ImageComparatorConstraintsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparatorConstraintsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparatorConstraintsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparatorConstraintsInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ImageComparatorConstraintsInterface
   RETURN Self

    
METHOD jm2() CLASS ImageComparatorConstraintsInterface
   Break( JR_AbstractMethod( "getMaxNonMatchingPixelDeltas" ) )
   RETURN NIL

    
METHOD jm3(l_rectangle) CLASS ImageComparatorConstraintsInterface
   Break( JR_AbstractMethod( "isCollisionWithAvoidRectangles" ) )
   RETURN NIL

    
METHOD jm4(l_point) CLASS ImageComparatorConstraintsInterface
   Break( JR_AbstractMethod( "isCollisionWithAvoidRectangles" ) )
   RETURN NIL

    
METHOD isColorAllowed_3(l_frame, l_point, l_color) CLASS ImageComparatorConstraintsInterface
   Break( JR_AbstractMethod( "isColorAllowed" ) )
   RETURN NIL

    
METHOD isImageValid_1(l_bufferedImage) CLASS ImageComparatorConstraintsInterface
   Break( JR_AbstractMethod( "isImageValid" ) )
   RETURN NIL

    
METHOD isFrameAllowed_1(l_frame) CLASS ImageComparatorConstraintsInterface
   Break( JR_AbstractMethod( "isFrameAllowed" ) )
   RETURN NIL


METHOD jm5(a1) CLASS ImageComparatorConstraintsInterface
    IF JR_IsA(a1, "Rectangle")
        RETURN ::isCollisionWithAvoidRectangles_1_Rectangle(a1)
    ENDIF
    IF JR_IsA(a1, "GPoint")
        RETURN ::isCollisionWithAvoidRectangles_1_GPoint(a1)
    ENDIF
    RETURN ::isCollisionWithAvoidRectangles_1_Rectangle(a1)


