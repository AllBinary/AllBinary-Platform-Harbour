// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS ConsolidateMotionRectangles INHERIT MotionRectangles
   VAR f_logUtil
   MESSAGE initFields_ConsolidateMotionRectangles METHOD jm1()
   METHOD jinit_ConsolidateMotionRectangles_1(l_motionRectangles)
   METHOD consolidateMotionRectangles_0()
   METHOD remove_1(l_removeVector)
ENDCLASS

CREATE CLASS ConsolidateMotionRectangles_jstatics
   VAR f_NAME INIT e"consolidatedMotionRectangles_"
   METHOD jclinit()
ENDCLASS

FUNCTION ConsolidateMotionRectangles_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ConsolidateMotionRectangles_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ConsolidateMotionRectangles_jstatics
   RETURN Self

METHOD jm1() CLASS ConsolidateMotionRectangles
   ConsolidateMotionRectangles_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ConsolidateMotionRectangles_1(l_motionRectangles) CLASS ConsolidateMotionRectangles
   LOCAL l_vector, l_size, l_index, jvforN69123, l_motionRectangle
        ::MotionRectangles:jinit_MotionRectangles_2( ConsolidateMotionRectangles_jcls():f_NAME, l_motionRectangles:getImageComparisonResult_0() )
        ::initFields_ConsolidateMotionRectangles()
        l_vector := l_motionRectangles:getVector_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN69123 := .T.
        DO WHILE IIF( jvforN69123, ( jvforN69123 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_motionRectangle := l_vector:get_1( l_index )
            l_vector:add_1( l_motionRectangle:clone_0() )
        ENDDO
        ::consolidateMotionRectangles_0()
   RETURN Self

    
METHOD consolidateMotionRectangles_0() CLASS ConsolidateMotionRectangles
   LOCAL l_vector, l_removeVector, l_size, l_index, jvforN69566, l_motionRectangle, l_i, jvforN69640, l_motionRectangle2, l_rectangle, l_rectangle2, l_x2, l_y2, l_rightX, l_bottomY
        l_vector := ::getVector_0()
        Self:f_logUtil:putF_3( ( e"Start - Size Before: " + JR_Str( l_vector:size_0() ) ), Self, e"consolidateMotionRectangleConstraints" )
        l_removeVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN69566 := .T.
        DO WHILE IIF( jvforN69566, ( jvforN69566 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_motionRectangle := l_vector:get_1( l_index )
            l_i := JR_I32( l_index + 1 )
            jvforN69640 := .T.
            DO WHILE IIF( jvforN69640, ( jvforN69640 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_vector:size_0() ) )
                l_motionRectangle2 := l_vector:get_1( l_i )
                l_rectangle := l_motionRectangle:getRectangle_0()
                l_rectangle2 := l_motionRectangle2:getRectangle_0()
                l_x2 := JR_I32( l_rectangle:f_x + l_rectangle:f_width )
                l_y2 := JR_I32( l_rectangle:f_y + l_rectangle:f_height )
                l_rightX := JR_I32( l_rectangle2:f_x + l_rectangle2:f_width )
                l_bottomY := JR_I32( l_rectangle2:f_y + l_rectangle2:f_height )
                IF ( ( ( ( l_rectangle:f_x <= l_rectangle2:f_x ) .AND. ( l_rectangle:f_y <= l_rectangle2:f_y ) ) .AND. ( l_x2 >= l_rightX ) ) .AND. ( l_y2 >= l_bottomY ) )
                    l_removeVector:add_1( l_motionRectangle2 )
                ENDIF
            ENDDO
        ENDDO
        ::remove_1( l_removeVector )
    RETURN NIL

    
METHOD remove_1(l_removeVector) CLASS ConsolidateMotionRectangles
   LOCAL l_vector, l_size, l_index, jvforN70521
        l_vector := ::getVector_0()
        l_size := l_removeVector:size_0()
        l_index := 0
        jvforN70521 := .T.
        DO WHILE IIF( jvforN70521, ( jvforN70521 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_vector:remove_1( l_removeVector:get_1( l_index ) )
        ENDDO
    RETURN NIL



