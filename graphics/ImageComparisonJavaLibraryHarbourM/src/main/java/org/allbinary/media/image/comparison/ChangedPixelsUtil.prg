// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ChangedPixelsUtil INHERIT JObject
   METHOD initFields_ChangedPixelsUtil()
   METHOD jinit_ChangedPixelsUtil_0()
ENDCLASS

CREATE CLASS ChangedPixelsUtil_jstatics
   VAR f_START_X INIT 0
   VAR f_START_Y INIT 0
   VAR f_OFFSET INIT 0
   VAR f_SCAN_SIZE INIT 0
   VAR f_CLEAR_INT_ARRAY
   METHOD jclinit()
   METHOD generateBufferedImageChacheables_1(l_imageComparisonInfo)
ENDCLASS

FUNCTION ChangedPixelsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ChangedPixelsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ChangedPixelsUtil_jstatics
    ::f_CLEAR_INT_ARRAY := JR_NewArray( JR_I32( 1800 * 1600 ), 0 )
   RETURN Self

METHOD initFields_ChangedPixelsUtil() CLASS ChangedPixelsUtil
   ChangedPixelsUtil_jcls()
   RETURN Self

    
METHOD jinit_ChangedPixelsUtil_0() CLASS ChangedPixelsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ChangedPixelsUtil()
   RETURN Self

    
METHOD generateBufferedImageChacheables_1(l_imageComparisonInfo) CLASS ChangedPixelsUtil_jstatics
   LOCAL l_bufferedImageCacheables, l_originalBufferedImage, l_bufferedImageInfo, l_poolInterface, l_index, jvforN68477, l_bufferedImageCacheable, l_vector, l_size, jvforN68917, l_pixelDelta
        l_bufferedImageCacheables := NIL
        l_originalBufferedImage := l_imageComparisonInfo:getBufferedImages_0()[ 1 ]
        l_bufferedImageCacheables := JR_NewArray( 2, NIL )
        l_bufferedImageInfo := BufferedImageInfoFactory_jcls():getInstance_3( l_imageComparisonInfo:f_imageWidth, l_imageComparisonInfo:f_imageHeight, l_originalBufferedImage:getType_0() )
        l_poolInterface := BufferedImagePoolSingleton_jcls():getInstance_0()
        l_index := 0
        jvforN68477 := .T.
        DO WHILE IIF( jvforN68477, ( jvforN68477 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageCacheables ) ) )
            l_bufferedImageCacheable := l_poolInterface:remove_1( l_bufferedImageInfo )
            l_bufferedImageCacheables[ l_index + 1 ] := l_bufferedImageCacheable
            l_bufferedImageCacheables[ l_index + 1 ]:getBufferedImage_0():setRGB_7( ChangedPixelsUtil_jcls():f_START_X, ChangedPixelsUtil_jcls():f_START_Y, l_bufferedImageInfo:getWidth_0(), l_bufferedImageInfo:getHeight_0(), ChangedPixelsUtil_jcls():f_CLEAR_INT_ARRAY, ChangedPixelsUtil_jcls():f_OFFSET, ChangedPixelsUtil_jcls():f_SCAN_SIZE )
        ENDDO
        l_vector := l_imageComparisonInfo:getNonMatchingPixelVector_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN68917 := .T.
        DO WHILE IIF( jvforN68917, ( jvforN68917 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_pixelDelta := l_vector:get_1( l_index )
            IF ( l_pixelDelta:getColorDelta_0() == NIL )
                System_jcls():f_out:print_1( e"ColorDelta" )
                System_jcls():exit_1( 0 )
            ENDIF
            l_bufferedImageCacheables[ 1 ]:getBufferedImage_0():setRGB_3( l_pixelDelta:getPoint_0():getX_0(), l_pixelDelta:getPoint_0():getY_0(), l_pixelDelta:getColorDelta_0():getRgb1_0() )
            l_bufferedImageCacheables[ 2 ]:getBufferedImage_0():setRGB_3( l_pixelDelta:getPoint_0():getX_0(), l_pixelDelta:getPoint_0():getY_0(), l_pixelDelta:getColorDelta_0():getRgb2_0() )
        ENDDO
        RETURN l_bufferedImageCacheables



