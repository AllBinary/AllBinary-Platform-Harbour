// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImagesRatioUtil INHERIT JObject
   VAR f_logUtil
   VAR f_imageUtil
   METHOD initFields_ImagesRatioUtil()
   METHOD jinit_ImagesRatioUtil_0()
   METHOD isEqual_2(l_bufferedImageArray, l_totalImages)
   METHOD getAverage_2(l_bufferedImageArray, l_totalImages)
   METHOD fudge_2(l_bufferedImage, l_ratio)
   METHOD fudge_3(l_bufferedImageArray, l_totalImages, l_ratio)
ENDCLASS

CREATE CLASS ImagesRatioUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImagesRatioUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImagesRatioUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImagesRatioUtil_jstatics
    ::f_instance := ImagesRatioUtil():jinit_ImagesRatioUtil_0()
   RETURN Self

METHOD initFields_ImagesRatioUtil() CLASS ImagesRatioUtil
   ImagesRatioUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_imageUtil := ImageUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ImagesRatioUtil_jstatics
        RETURN ImagesRatioUtil_jcls():f_instance

    
METHOD jinit_ImagesRatioUtil_0() CLASS ImagesRatioUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImagesRatioUtil()
   RETURN Self

    
METHOD isEqual_2(l_bufferedImageArray, l_totalImages) CLASS ImagesRatioUtil
   LOCAL l_end, l_ratio, l_index, jvforN69546
        l_end := l_totalImages
        IF ( Len( l_bufferedImageArray ) < l_totalImages )
            l_end := Len( l_bufferedImageArray )
        ENDIF
        l_ratio := (JR_FDiv( JR_D( l_bufferedImageArray[ 1 ]:getWidth_0() ), JR_D( l_bufferedImageArray[ 1 ]:getHeight_0() ) ))
        l_index := 1
        jvforN69546 := .T.
        DO WHILE IIF( jvforN69546, ( jvforN69546 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_end ) )
            IF ( l_ratio != (JR_FDiv( JR_D( l_bufferedImageArray[ l_index + 1 ]:getWidth_0() ), JR_D( l_bufferedImageArray[ l_index + 1 ]:getHeight_0() ) )) )
                RETURN .F.
            ENDIF
        ENDDO
        RETURN .T.

    
METHOD getAverage_2(l_bufferedImageArray, l_totalImages) CLASS ImagesRatioUtil
   LOCAL l_ratio, l_end, l_index, jvforN69936
        l_ratio := 0.0
        l_end := l_totalImages
        IF ( Len( l_bufferedImageArray ) < l_totalImages )
            l_end := Len( l_bufferedImageArray )
        ENDIF
        l_index := 0
        jvforN69936 := .T.
        DO WHILE IIF( jvforN69936, ( jvforN69936 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_end ) )
            l_ratio := ( l_ratio + (JR_FDiv( JR_D( l_bufferedImageArray[ l_index + 1 ]:getWidth_0() ), JR_D( l_bufferedImageArray[ l_index + 1 ]:getHeight_0() ) )) )
        ENDDO
        RETURN (JR_FDiv( l_ratio, JR_D( l_end ) ))

    
METHOD fudge_2(l_bufferedImage, l_ratio) CLASS ImagesRatioUtil
   LOCAL l_imageRatio, l_point, l_newHeight, l_newWidth, l_commonLabels, l_newBufferedImage, l_g, l_firstColumnBufferedImage, l_lastColumnBufferedImage, l_index, jvforN71326, l_firstRowBufferedImage, l_lastRowBufferedImage, jvforN71767
        l_imageRatio := (JR_FDiv( JR_D( l_bufferedImage:getWidth_0() ), JR_D( l_bufferedImage:getHeight_0() ) ))
        l_point := Point():jinit_Point_0()
        l_newHeight := l_bufferedImage:getHeight_0()
        l_newWidth := l_bufferedImage:getWidth_0()
        IF ( l_ratio > l_imageRatio )
            l_newWidth := JR_D2I( (( JR_D( l_bufferedImage:getHeight_0() ) * l_ratio )) )
            l_point:f_x := JR_IDiv( (JR_I32( l_newWidth - l_bufferedImage:getWidth_0() )), 2 )
        ELSE
            l_newHeight := JR_D2I( (JR_FDiv( JR_D( l_bufferedImage:getWidth_0() ), l_ratio )) )
            l_point:f_y := JR_IDiv( (JR_I32( l_newHeight - l_bufferedImage:getHeight_0() )), 2 )
        ENDIF
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        Self:f_logUtil:putF_3( ( ( ( ( ( ( ( ( ( l_commonLabels:f_WIDTH_LABEL + JR_Str( l_bufferedImage:getWidth_0() ) ) + e" newWidth: " ) + JR_Str( l_newWidth ) ) + l_commonLabels:f_HEIGHT_LABEL ) + JR_Str( l_bufferedImage:getHeight_0() ) ) + e" newHeight: " ) + JR_Str( l_newHeight ) ) + e" needed ratio: " ) + JR_Str( (JR_FDiv( JR_D( l_newWidth ), JR_D( l_newHeight ) )) ) ), Self, e"fudge" )
        l_newBufferedImage := Self:f_imageUtil:create_2( l_newWidth, l_newHeight )
        l_g := l_newBufferedImage:createGraphics_0()
        IF ( l_point:f_x > 0 )
            l_firstColumnBufferedImage := l_bufferedImage:getSubimage_4( 0, 0, 1, l_bufferedImage:getHeight_0() )
            l_lastColumnBufferedImage := l_bufferedImage:getSubimage_4( JR_I32( l_bufferedImage:getWidth_0() - 1 ), 0, 1, l_bufferedImage:getHeight_0() )
            Self:f_logUtil:putF_3( e"Draw some columns to fill in gap", Self, e"fudge" )
            l_index := 0
            jvforN71326 := .T.
            DO WHILE IIF( jvforN71326, ( jvforN71326 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_point:f_x ) )
                l_g:drawImage_4( l_firstColumnBufferedImage, l_index, 0, NIL )
                l_g:drawImage_4( l_lastColumnBufferedImage, JR_I32( l_newWidth - l_index ), 0, NIL )
            ENDDO
        ENDIF
        IF ( l_point:f_y > 0 )
            l_firstRowBufferedImage := l_bufferedImage:getSubimage_4( 0, 0, l_bufferedImage:getWidth_0(), 1 )
            l_lastRowBufferedImage := l_bufferedImage:getSubimage_4( 0, JR_I32( l_bufferedImage:getHeight_0() - 1 ), l_bufferedImage:getWidth_0(), 1 )
            Self:f_logUtil:putF_3( e"Draw some rows to fill in gap", Self, e"fudge" )
            l_index := 0
            jvforN71767 := .T.
            DO WHILE IIF( jvforN71767, ( jvforN71767 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_point:f_y ) )
                l_g:drawImage_4( l_firstRowBufferedImage, 0, l_index, NIL )
                l_g:drawImage_4( l_lastRowBufferedImage, 0, JR_I32( l_newHeight - l_index ), NIL )
            ENDDO
        ENDIF
        l_g:drawImage_6( l_bufferedImage, l_point:f_x, l_point:f_y, l_bufferedImage:getWidth_0(), l_bufferedImage:getHeight_0(), NIL )
        RETURN l_newBufferedImage

    
METHOD fudge_3(l_bufferedImageArray, l_totalImages, l_ratio) CLASS ImagesRatioUtil
   LOCAL l_end, l_fudgedBufferedImageArray, l_index, jvforN72313
        l_end := l_totalImages
        IF ( Len( l_bufferedImageArray ) < l_totalImages )
            l_end := Len( l_bufferedImageArray )
        ENDIF
        l_fudgedBufferedImageArray := JR_NewArray( l_end, NIL )
        l_index := 0
        jvforN72313 := .T.
        DO WHILE IIF( jvforN72313, ( jvforN72313 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_end ) )
            l_fudgedBufferedImageArray[ l_index + 1 ] := ::fudge_2( l_bufferedImageArray[ l_index + 1 ], l_ratio )
        ENDDO
        RETURN l_fudgedBufferedImageArray



