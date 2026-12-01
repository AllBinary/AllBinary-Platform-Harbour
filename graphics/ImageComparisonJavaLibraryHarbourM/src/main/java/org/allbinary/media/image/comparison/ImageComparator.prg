// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ImageComparator INHERIT JObject
   VAR f_imageComparatorConstraintsInterface
   METHOD initFields_ImageComparator()
   METHOD jinit_ImageComparator_1(l_imageComparatorConstraintsInterface)
   METHOD process_2(l_imageComparisonInfo, l_point)
   METHOD compare_5(l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance)
   METHOD compare_6(l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance, l_name)
ENDCLASS

CREATE CLASS ImageComparator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparator_jstatics
   RETURN Self

METHOD initFields_ImageComparator() CLASS ImageComparator
   ImageComparator_jcls()
   RETURN Self

    
METHOD jinit_ImageComparator_1(l_imageComparatorConstraintsInterface) CLASS ImageComparator
   ::JObject:jinit_JObject_0()
   ::initFields_ImageComparator()
        Self:f_imageComparatorConstraintsInterface := l_imageComparatorConstraintsInterface
   RETURN Self

    
METHOD process_2(l_imageComparisonInfo, l_point) CLASS ImageComparator
   LOCAL l_isCollsionWithAvoidRectangles, l_rgb1, l_rgb2, l_automaticCacheInterface, l_colorInteger, l_colorCacheable, l_color, l_colorInteger2, l_colorCacheable2, l_color2
        l_isCollsionWithAvoidRectangles := Self:f_imageComparatorConstraintsInterface:isCollisionWithAvoidRectangles_1( l_point )
        IF ( ! l_isCollsionWithAvoidRectangles )
            l_rgb1 := l_imageComparisonInfo:getBufferedImages_0()[ 1 ]:getRGB_2( l_point:getX_0(), l_point:getY_0() )
            l_rgb2 := l_imageComparisonInfo:getBufferedImages_0()[ 2 ]:getRGB_2( l_point:getX_0(), l_point:getY_0() )
            l_automaticCacheInterface := ColorCacheFactory_jcls():getInstance_0()
            l_colorInteger := Integer_jcls():valueOf_1( l_rgb1 )
            l_colorCacheable := l_automaticCacheInterface:get_1( l_colorInteger )
            l_color := l_colorCacheable:getColor_0()
            l_colorInteger2 := Integer_jcls():valueOf_1( l_rgb2 )
            l_colorCacheable2 := l_automaticCacheInterface:get_1( l_colorInteger )
            l_color2 := l_colorCacheable:getColor_0()
            IF ( Self:f_imageComparatorConstraintsInterface:isColorAllowed_3( 0, l_point, l_color ) .OR. Self:f_imageComparatorConstraintsInterface:isColorAllowed_3( 1, l_point, l_color2 ) )
                IF ( Math_jcls():abs_1( JR_I32( l_rgb1 - l_rgb2 ) ) <= l_imageComparisonInfo:getTolerance_0() )
                    l_imageComparisonInfo:f_pixelsThatMatch++
                ELSE
                    l_imageComparisonInfo:add_1( PixelDeltaFactory_jcls():getInstance_4( l_point:getX_0(), l_point:getY_0(), l_rgb1, l_rgb2 ) )
                ENDIF
            ENDIF
        ELSE
            l_imageComparisonInfo:f_pixelsIgnored++
        ENDIF
    RETURN NIL

    
METHOD compare_5(l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance) CLASS ImageComparator
        RETURN ::compare_6( l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )

    
METHOD compare_6(l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance, l_name) CLASS ImageComparator
   LOCAL l_imageComparisonInfo, l_indexY, jvforN70221, l_indexX, jvforN70229
        IF ( ( l_bufferedImage1 == NIL ) .OR. ( l_bufferedImage2 == NIL ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Input images must not be null." ) ) )
        ENDIF
        l_imageComparisonInfo := ImageComparisonResult():jinit_ImageComparisonResult_6( l_name, l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance )
        l_indexY := 0
        jvforN70221 := .T.
        DO WHILE IIF( jvforN70221, ( jvforN70221 := .F., .T. ), ( l_indexY++, .T. ) ) .AND. ( ( l_indexY < l_imageComparisonInfo:f_imageHeight ) )
            l_indexX := 0
            jvforN70229 := .T.
            DO WHILE IIF( jvforN70229, ( jvforN70229 := .F., .T. ), ( l_indexX++, .T. ) ) .AND. ( ( l_indexX < l_imageComparisonInfo:f_imageWidth ) )
                ::process_2( l_imageComparisonInfo, PointFactory_jcls():getInstance_0():createXY_2( l_indexX, l_indexY ) )
                IF ( l_imageComparisonInfo:getNonMatchingPixelVector_0():size_0() > Self:f_imageComparatorConstraintsInterface:getMaxNonMatchingPixelDeltas_0() )
                    EXIT
                ENDIF
            ENDDO
        ENDDO
        RETURN l_imageComparisonInfo



