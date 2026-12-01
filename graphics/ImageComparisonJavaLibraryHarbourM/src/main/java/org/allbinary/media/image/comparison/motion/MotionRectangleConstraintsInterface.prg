// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS MotionRectangleConstraintsInterface INHERIT JObject
   MESSAGE jinit_MotionRectangleConstraintsInterface_0 METHOD jm1()
   METHOD getMaxMotionRectangles_0()
   METHOD getMinDimension_0()
   METHOD getMinArea_0()
   METHOD getMaxDimension_0()
   METHOD isTooSmall_1(l_rectangle)
   METHOD isAreaTooSmall_1(l_rectangle)
   METHOD isTooBig_1(l_rectangle)
   METHOD isValid_3(l_frame, l_bufferedImage, l_rectangle)
ENDCLASS

CREATE CLASS MotionRectangleConstraintsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRectangleConstraintsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRectangleConstraintsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRectangleConstraintsInterface_jstatics
   RETURN Self

METHOD jm1() CLASS MotionRectangleConstraintsInterface
   RETURN Self

    
METHOD getMaxMotionRectangles_0() CLASS MotionRectangleConstraintsInterface
   Break( JR_AbstractMethod( "getMaxMotionRectangles" ) )
   RETURN NIL

    
METHOD getMinDimension_0() CLASS MotionRectangleConstraintsInterface
   Break( JR_AbstractMethod( "getMinDimension" ) )
   RETURN NIL

    
METHOD getMinArea_0() CLASS MotionRectangleConstraintsInterface
   Break( JR_AbstractMethod( "getMinArea" ) )
   RETURN NIL

    
METHOD getMaxDimension_0() CLASS MotionRectangleConstraintsInterface
   Break( JR_AbstractMethod( "getMaxDimension" ) )
   RETURN NIL

    
METHOD isTooSmall_1(l_rectangle) CLASS MotionRectangleConstraintsInterface
   Break( JR_AbstractMethod( "isTooSmall" ) )
   RETURN NIL

    
METHOD isAreaTooSmall_1(l_rectangle) CLASS MotionRectangleConstraintsInterface
   Break( JR_AbstractMethod( "isAreaTooSmall" ) )
   RETURN NIL

    
METHOD isTooBig_1(l_rectangle) CLASS MotionRectangleConstraintsInterface
   Break( JR_AbstractMethod( "isTooBig" ) )
   RETURN NIL

    
METHOD isValid_3(l_frame, l_bufferedImage, l_rectangle) CLASS MotionRectangleConstraintsInterface
   Break( JR_AbstractMethod( "isValid" ) )
   RETURN NIL



