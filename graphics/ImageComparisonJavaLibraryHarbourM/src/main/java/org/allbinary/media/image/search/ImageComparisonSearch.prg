// Generated Code Do Not Modify
// package org.allbinary.media.image.search
#include "hbclass.ch"

CREATE CLASS ImageComparisonSearch INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_isSameHeight INIT .F.
   VAR f_isSameWidth INIT .F.
   VAR f_pixelsThatMatch INIT 0
   VAR f_pixelsIgnored INIT 0
   VAR f_imageHeight INIT 0
   VAR f_imageWidth INIT 0
   VAR f_tolerance INIT 0
   VAR f_nonMatchingPixelVector
   VAR f_bufferedImages
   VAR f_matchingPercent INIT 0.0
   METHOD initFields_ImageComparisonSearch()
   METHOD jinit_ImageComparisonSearch_3(l_bufferedImage, l_bufferedImage2, l_tolerance)
   METHOD getMatchingPercent_0()
   METHOD add_1(l_pixel)
   METHOD getNonMatchingPixelVector_0()
   METHOD toString_0()
   METHOD getBufferedImages_0()
   METHOD setBufferedImages_1(l_bufferedImages)
   METHOD getTolerance_0()
   METHOD setTolerance_1(l_tolerance)
ENDCLASS

CREATE CLASS ImageComparisonSearch_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonSearch_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonSearch_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonSearch_jstatics
   RETURN Self

METHOD initFields_ImageComparisonSearch() CLASS ImageComparisonSearch
   ImageComparisonSearch_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_matchingPercent := JR_F32( JR_I32( - ( 1 ) ) )
   RETURN Self

    
METHOD jinit_ImageComparisonSearch_3(l_bufferedImage, l_bufferedImage2, l_tolerance) CLASS ImageComparisonSearch
   LOCAL l_imageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageComparisonSearch()
        Self:f_nonMatchingPixelVector := BasicArrayListD():jinit_BasicArrayListD_0()
        ::setBufferedImages_1( JR_NewArray( 2, NIL ) )
        ::getBufferedImages_0()[ 1 ] := l_bufferedImage
        ::getBufferedImages_0()[ 2 ] := l_bufferedImage2
        Self:f_imageHeight := l_bufferedImage:getHeight_0()
        Self:f_imageWidth := l_bufferedImage:getWidth_0()
        IF ( l_bufferedImage:getHeight_0() != l_bufferedImage2:getHeight_0() )
            Self:f_isSameHeight := .F.
            IF ( Self:f_imageHeight > l_bufferedImage2:getHeight_0() )
                Self:f_imageHeight := l_bufferedImage2:getHeight_0()
            ENDIF
        ELSE
            Self:f_isSameHeight := .T.
        ENDIF
        IF ( l_bufferedImage:getWidth_0() != l_bufferedImage2:getWidth_0() )
            Self:f_isSameWidth := .F.
            IF ( Self:f_imageWidth > l_bufferedImage2:getWidth_0() )
                Self:f_imageWidth := l_bufferedImage2:getWidth_0()
            ENDIF
        ELSE
            Self:f_isSameWidth := .T.
        ENDIF
        IF ( ( ! Self:f_isSameWidth ) .OR. ( ! Self:f_isSameHeight ) )
            l_imageUtil := ImageUtil_jcls():getInstance_0()
            Self:f_logUtil:putF_3( e"Images were not the same size? Most likely a resolution change.", Self, Self:f_commonStrings:f_CONSTRUCTOR )
            Self:f_logUtil:putF_3( ( e"1: " + l_imageUtil:toString_1( l_bufferedImage ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
            Self:f_logUtil:putF_3( ( e"2: " + l_imageUtil:toString_1( l_bufferedImage2 ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD getMatchingPercent_0() CLASS ImageComparisonSearch
        IF ( Self:f_matchingPercent == JR_F32( JR_I32( - ( 1 ) ) ) )
            Self:f_matchingPercent := JR_F32( JR_FDiv( JR_F32( Self:f_pixelsThatMatch ), JR_F32( (JR_I32( Self:f_imageWidth * Self:f_imageHeight )) ) ) )
        ENDIF
        RETURN Self:f_matchingPercent

    
METHOD add_1(l_pixel) CLASS ImageComparisonSearch
        Self:f_nonMatchingPixelVector:add_1( l_pixel )
    RETURN NIL

    
METHOD getNonMatchingPixelVector_0() CLASS ImageComparisonSearch
        RETURN Self:f_nonMatchingPixelVector

    
METHOD toString_0() CLASS ImageComparisonSearch
        RETURN ( ( ( ( ( ( ( ( e"ImageComparisonInfo: " + e" Number Of Matching Pixels: " ) + JR_Str( Self:f_pixelsThatMatch ) ) + e"\nNumber Of Non-Matching Pixels: " ) + JR_Str( ::getNonMatchingPixelVector_0():size_0() ) ) + e"\nNumber Of Pixels Ignored: " ) + JR_Str( Self:f_pixelsIgnored ) ) + e"\nMatching Percentage: " ) + JR_FloatString( ::getMatchingPercent_0() ) )

    
METHOD getBufferedImages_0() CLASS ImageComparisonSearch
        RETURN Self:f_bufferedImages

    
METHOD setBufferedImages_1(l_bufferedImages) CLASS ImageComparisonSearch
        Self:f_bufferedImages := l_bufferedImages
    RETURN NIL

    
METHOD getTolerance_0() CLASS ImageComparisonSearch
        RETURN Self:f_tolerance

    
METHOD setTolerance_1(l_tolerance) CLASS ImageComparisonSearch
        Self:f_tolerance := l_tolerance
    RETURN NIL



