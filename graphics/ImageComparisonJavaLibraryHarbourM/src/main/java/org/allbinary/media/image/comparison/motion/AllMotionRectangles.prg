// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS AllMotionRectangles INHERIT MotionRectangles
   METHOD initFields_AllMotionRectangles()
   METHOD jinit_AllMotionRectangles_1(l_imageComparisonResult)
   METHOD createMotionRectangles_1(l_imageComparisonInfo)
   METHOD addPixelDeltaToExistingMotionRectangle_1(l_pixelDelta)
   METHOD addPixelDeltaToAMotionRectangle_1(l_pixelDelta)
   METHOD shouldPixelDeltaPartOfMotionRectangle_2(l_motionRectangle, l_pixelDelta)
   METHOD isPixelDeltaLikelyPartOfMotionRectangle_2(l_motionRectangle, l_pixelDelta)
ENDCLASS

CREATE CLASS AllMotionRectangles_jstatics
   VAR f_NAME INIT e"allMotionRectangles_"
   METHOD jclinit()
ENDCLASS

FUNCTION AllMotionRectangles_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllMotionRectangles_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllMotionRectangles_jstatics
   RETURN Self

METHOD initFields_AllMotionRectangles() CLASS AllMotionRectangles
   AllMotionRectangles_jcls()
   RETURN Self

    
METHOD jinit_AllMotionRectangles_1(l_imageComparisonResult) CLASS AllMotionRectangles
        ::MotionRectangles:jinit_MotionRectangles_2( AllMotionRectangles_jcls():f_NAME, l_imageComparisonResult )
        ::initFields_AllMotionRectangles()
        ::createMotionRectangles_1( l_imageComparisonResult )
   RETURN Self

    
METHOD createMotionRectangles_1(l_imageComparisonInfo) CLASS AllMotionRectangles
   LOCAL l_vector, l_size, l_index, jvforN67933, l_pixelDelta
        l_vector := l_imageComparisonInfo:getNonMatchingPixelVector_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN67933 := .T.
        DO WHILE IIF( jvforN67933, ( jvforN67933 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_pixelDelta := l_vector:get_1( l_index )
            ::addPixelDeltaToAMotionRectangle_1( l_pixelDelta )
        ENDDO
    RETURN NIL

    
METHOD addPixelDeltaToExistingMotionRectangle_1(l_pixelDelta) CLASS AllMotionRectangles
   LOCAL l_vector, l_size, l_index, jvforN68251, l_motionRectangle, l_newWidth, l_newHeight
        l_vector := ::getVector_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN68251 := .T.
        DO WHILE IIF( jvforN68251, ( jvforN68251 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_motionRectangle := l_vector:get_1( l_index )
            IF ::shouldPixelDeltaPartOfMotionRectangle_2( l_motionRectangle, l_pixelDelta )
                l_newWidth := JR_I32( l_pixelDelta:getPoint_0():getX_0() - l_motionRectangle:getRectangle_0():f_x )
                l_newHeight := JR_I32( l_pixelDelta:getPoint_0():getY_0() - l_motionRectangle:getRectangle_0():f_y )
                IF ( l_newWidth < l_motionRectangle:getRectangle_0():f_width )
                    l_newWidth := l_motionRectangle:getRectangle_0():f_width
                ENDIF
                IF ( l_newHeight < l_motionRectangle:getRectangle_0():f_height )
                    l_newHeight := l_motionRectangle:getRectangle_0():f_height
                ENDIF
                l_motionRectangle:getRectangle_0():setSize_2( l_newWidth, l_newHeight )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD addPixelDeltaToAMotionRectangle_1(l_pixelDelta) CLASS AllMotionRectangles
   LOCAL l_newRectangle, l_motionRectangle
        IF ( ! ::addPixelDeltaToExistingMotionRectangle_1( l_pixelDelta ) )
            l_newRectangle := Rectangle():jinit_Rectangle_4( l_pixelDelta:getPoint_0():getX_0(), l_pixelDelta:getPoint_0():getY_0(), 1, 1 )
            l_motionRectangle := MotionRectangle():jinit_MotionRectangle_1( l_newRectangle )
            l_motionRectangle:getPixelDeltaVector_0():add_1( l_pixelDelta )
            ::getVector_0():add_1( l_motionRectangle )
        ENDIF
    RETURN NIL

    
METHOD shouldPixelDeltaPartOfMotionRectangle_2(l_motionRectangle, l_pixelDelta) CLASS AllMotionRectangles
   LOCAL l_isPixelLeftOfTheRectangle
        l_isPixelLeftOfTheRectangle := .F.
        IF ( l_motionRectangle:getRectangle_0():f_y > l_pixelDelta:getPoint_0():getY_0() )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"PixelAboveTheRectangle" ) ) )
        ENDIF
        IF ( l_motionRectangle:getRectangle_0():f_x > l_pixelDelta:getPoint_0():getX_0() )
            l_isPixelLeftOfTheRectangle := .T.
        ENDIF
        IF ( ! l_isPixelLeftOfTheRectangle )
            RETURN ::isPixelDeltaLikelyPartOfMotionRectangle_2( l_motionRectangle, l_pixelDelta )
        ENDIF
        RETURN .F.

    
METHOD isPixelDeltaLikelyPartOfMotionRectangle_2(l_motionRectangle, l_pixelDelta) CLASS AllMotionRectangles
   LOCAL l_maxX, l_maxY, l_horizontalDistance, l_verticalDistance
        l_maxX := JR_I32( l_motionRectangle:getRectangle_0():f_x + l_motionRectangle:getRectangle_0():f_width )
        l_maxY := JR_I32( l_motionRectangle:getRectangle_0():f_y + l_motionRectangle:getRectangle_0():f_height )
        l_horizontalDistance := JR_I32( l_pixelDelta:getPoint_0():getX_0() - l_maxX )
        l_verticalDistance := JR_I32( l_pixelDelta:getPoint_0():getY_0() - l_maxY )
        IF ( ( l_horizontalDistance < Self:f_MAX_PIXEL_DISTANCE_THRESHOLD ) .AND. ( l_verticalDistance < Self:f_MAX_PIXEL_DISTANCE_THRESHOLD ) )
            RETURN .T.
        ENDIF
        RETURN .F.



