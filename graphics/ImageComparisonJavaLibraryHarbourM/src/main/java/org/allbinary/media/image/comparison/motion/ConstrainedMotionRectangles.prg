// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS ConstrainedMotionRectangles INHERIT MotionRectangles
   VAR f_logUtil
   VAR f_motionRectangleConstraintsInterface
   MESSAGE initFields_ConstrainedMotionRectangles METHOD jm1()
   METHOD jinit_ConstrainedMotionRectangles_2(l_motionRectangleConstraintsInterface, l_motionRectangles)
   METHOD applyMotionRectangleConstraints_1(l_motionRectangles)
   MESSAGE getMotionRectangleConstraintsInterface_0 METHOD jm2()
   MESSAGE setMotionRectangleConstraintsInterface_1 METHOD jm3(l_motionRectangleConstraintsInterface)
ENDCLASS

CREATE CLASS ConstrainedMotionRectangles_jstatics
   VAR f_NAME INIT e"constrainedMotionRectangles_"
   METHOD jclinit()
ENDCLASS

FUNCTION ConstrainedMotionRectangles_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ConstrainedMotionRectangles_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ConstrainedMotionRectangles_jstatics
   RETURN Self

METHOD jm1() CLASS ConstrainedMotionRectangles
   ConstrainedMotionRectangles_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ConstrainedMotionRectangles_2(l_motionRectangleConstraintsInterface, l_motionRectangles) CLASS ConstrainedMotionRectangles
        ::MotionRectangles:jinit_MotionRectangles_2( ConstrainedMotionRectangles_jcls():f_NAME, l_motionRectangles:getImageComparisonResult_0() )
        ::initFields_ConstrainedMotionRectangles()
        ::setMotionRectangleConstraintsInterface_1( l_motionRectangleConstraintsInterface )
   RETURN Self

    
METHOD applyMotionRectangleConstraints_1(l_motionRectangles) CLASS ConstrainedMotionRectangles
   LOCAL l_bufferedImageArray, l_bufferedImage, l_vector, l_vector2, l_size, l_index, jvforN69583, l_motionRectangle, l_rectangle, l_isTooSmall, l_isAreaTooSmall, l_isTooBig, l_isValid
        Self:f_logUtil:putF_3( ( e"Start - Size Before: " + JR_Str( l_motionRectangles:getVector_0():size_0() ) ), Self, e"applyMotionRectangleConstraints" )
        l_bufferedImageArray := l_motionRectangles:getImageComparisonResult_0():getBufferedImages_0()
        l_bufferedImage := l_bufferedImageArray[ 2 ]
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector2 := l_motionRectangles:getVector_0()
        l_size := l_vector2:size_0()
        l_index := 0
        jvforN69583 := .T.
        DO WHILE IIF( jvforN69583, ( jvforN69583 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_motionRectangle := l_vector2:get_1( l_index )
            l_rectangle := l_motionRectangle:getRectangle_0()
            l_isTooSmall := ::getMotionRectangleConstraintsInterface_0():isTooSmall_1( l_rectangle )
            IF l_isTooSmall
                LOOP
            ENDIF
            l_isAreaTooSmall := ::getMotionRectangleConstraintsInterface_0():isAreaTooSmall_1( l_rectangle )
            IF l_isAreaTooSmall
                LOOP
            ENDIF
            l_isTooBig := ::getMotionRectangleConstraintsInterface_0():isTooBig_1( l_rectangle )
            IF l_isTooBig
                LOOP
            ENDIF
            l_isValid := ::getMotionRectangleConstraintsInterface_0():isValid_3( ::getImageComparisonResult_0():getFrameTwo_0(), l_bufferedImage, l_motionRectangle:getRectangle_0() )
            IF ( ! l_isValid )
                LOOP
            ENDIF
            IF ( ( ( ( ! l_isTooSmall ) .AND. ( ! l_isAreaTooSmall ) ) .AND. ( ! l_isTooBig ) ) .AND. l_isValid )
                l_vector:add_1( l_motionRectangle )
            ENDIF
        ENDDO
        ::setVector_1( l_vector )
    RETURN NIL

    
METHOD jm2() CLASS ConstrainedMotionRectangles
        RETURN Self:f_motionRectangleConstraintsInterface

    
METHOD jm3(l_motionRectangleConstraintsInterface) CLASS ConstrainedMotionRectangles
        Self:f_motionRectangleConstraintsInterface := l_motionRectangleConstraintsInterface
    RETURN NIL



