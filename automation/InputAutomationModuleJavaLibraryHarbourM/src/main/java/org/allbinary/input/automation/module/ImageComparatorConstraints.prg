// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS ImageComparatorConstraints INHERIT JObject
   VAR f_logUtil
   VAR f_avoidVector
   VAR f_maxNonMatchingPixelDeltas INIT 0
   VAR f_doImageComparisonEveryNthFrame INIT 0
   MESSAGE initFields_ImageComparatorConstraints METHOD jm1()
   METHOD jifaces()
   METHOD jinit_ImageComparatorConstraints_1(l_doImageComparisonEveryNthFrame)
   METHOD getAvoidVector_0()
   METHOD isColorAllowed_3(l_frame, l_point, l_color)
   MESSAGE isCollisionWithAvoidRectangles_1_Rectangle METHOD jm2(l_rectangle)
   MESSAGE isCollisionWithAvoidRectangles_1_GPoint METHOD jm3(l_point)
   METHOD setAvoidVector_1(l_avoidVector)
   METHOD getMaxNonMatchingPixelDeltas_0()
   METHOD setMaxNonMatchingPixelDeltas_1(l_maxNonMatchingPixelDeltas)
   METHOD isFrameAllowed_1(l_frame)
   METHOD isImageValid_1(l_bufferedImage)
   METHOD log_0()
   METHOD isCollisionWithAvoidRectangles_1(a1)
ENDCLASS

CREATE CLASS ImageComparatorConstraints_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparatorConstraints_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparatorConstraints_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparatorConstraints_jstatics
   RETURN Self

METHOD jm1() CLASS ImageComparatorConstraints
   ImageComparatorConstraints_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ImageComparatorConstraints
   RETURN " ImageComparatorConstraintsInterface " + ::JObject:jifaces()

    
METHOD jinit_ImageComparatorConstraints_1(l_doImageComparisonEveryNthFrame) CLASS ImageComparatorConstraints
   ::JObject:jinit_JObject_0()
   ::initFields_ImageComparatorConstraints()
        Self:f_doImageComparisonEveryNthFrame := l_doImageComparisonEveryNthFrame
        ::setAvoidVector_1( BasicArrayListD():jinit_BasicArrayListD_0() )
   RETURN Self

    
METHOD getAvoidVector_0() CLASS ImageComparatorConstraints
        RETURN Self:f_avoidVector

    
METHOD isColorAllowed_3(l_frame, l_point, l_color) CLASS ImageComparatorConstraints
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD jm2(l_rectangle) CLASS ImageComparatorConstraints
   LOCAL l_isCollsionWithAvoidRectangles, l_avoidVector, l_size, l_index, jvforN69186, l_avoidRectangle
        l_isCollsionWithAvoidRectangles := .F.
        l_avoidVector := ::getAvoidVector_0()
        l_size := l_avoidVector:size_0()
        l_index := 0
        jvforN69186 := .T.
        DO WHILE IIF( jvforN69186, ( jvforN69186 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_avoidRectangle := l_avoidVector:get_1( l_index )
            IF RectangleCollisionUtil_jcls():isCollision_2( l_avoidRectangle, l_rectangle )
                l_isCollsionWithAvoidRectangles := .T.
            ENDIF
        ENDDO
        RETURN l_isCollsionWithAvoidRectangles

    
METHOD jm3(l_point) CLASS ImageComparatorConstraints
   LOCAL l_isCollsionWithAvoidRectangles, l_avoidVector, l_size, l_index, jvforN69574, l_avoidRectangle
        l_isCollsionWithAvoidRectangles := .F.
        l_avoidVector := ::getAvoidVector_0()
        l_size := l_avoidVector:size_0()
        l_index := 0
        jvforN69574 := .T.
        DO WHILE IIF( jvforN69574, ( jvforN69574 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_avoidRectangle := l_avoidVector:get_1( l_index )
            IF RectangleCollisionUtil_jcls():isCollision_2( l_avoidRectangle, l_point )
                l_isCollsionWithAvoidRectangles := .T.
                EXIT
            ENDIF
        ENDDO
        RETURN l_isCollsionWithAvoidRectangles

    
METHOD setAvoidVector_1(l_avoidVector) CLASS ImageComparatorConstraints
        Self:f_avoidVector := l_avoidVector
    RETURN NIL

    
METHOD getMaxNonMatchingPixelDeltas_0() CLASS ImageComparatorConstraints
        RETURN Self:f_maxNonMatchingPixelDeltas

    
METHOD setMaxNonMatchingPixelDeltas_1(l_maxNonMatchingPixelDeltas) CLASS ImageComparatorConstraints
        Self:f_maxNonMatchingPixelDeltas := l_maxNonMatchingPixelDeltas
    RETURN NIL

    
METHOD isFrameAllowed_1(l_frame) CLASS ImageComparatorConstraints
   LOCAL l_remainder
        l_remainder := (JR_IRem( (JR_I32( l_frame + 1 )), Self:f_doImageComparisonEveryNthFrame ))
        Self:f_logUtil:putF_3( ( ( ( ( ( e" Frame: " + JR_Str( l_frame ) ) + e" remainder: " ) + JR_Str( l_remainder ) ) + e" this.doImageComparisonEveryNthFrame: " ) + JR_Str( Self:f_doImageComparisonEveryNthFrame ) ), Self, e"isCollisionWithAvoidRectangles" )
        IF ( l_remainder == 0 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isImageValid_1(l_bufferedImage) CLASS ImageComparatorConstraints
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD log_0() CLASS ImageComparatorConstraints
   LOCAL l_avoidVector, l_size, l_index, jvforN70453, l_avoidRectangle
        l_avoidVector := ::getAvoidVector_0()
        l_size := l_avoidVector:size_0()
        l_index := 0
        jvforN70453 := .T.
        DO WHILE IIF( jvforN70453, ( jvforN70453 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_avoidRectangle := l_avoidVector:get_1( l_index )
            Self:f_logUtil:putF_3( ( e"Avoid Rectangle: " + JR_Str( l_avoidRectangle ) ), Self, e"log" )
        ENDDO
    RETURN NIL


METHOD isCollisionWithAvoidRectangles_1(a1) CLASS ImageComparatorConstraints
    IF JR_IsA(a1, "Rectangle")
        RETURN ::isCollisionWithAvoidRectangles_1_Rectangle(a1)
    ENDIF
    IF JR_IsA(a1, "GPoint")
        RETURN ::isCollisionWithAvoidRectangles_1_GPoint(a1)
    ENDIF
    RETURN ::isCollisionWithAvoidRectangles_1_Rectangle(a1)


