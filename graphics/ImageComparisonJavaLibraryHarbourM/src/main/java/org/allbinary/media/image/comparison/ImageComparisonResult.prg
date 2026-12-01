// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ImageComparisonResult INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_bufferedImages
   VAR f_name
   VAR f_isSameHeight INIT .F.
   VAR f_isSameWidth INIT .F.
   VAR f_imageHeight INIT 0
   VAR f_imageWidth INIT 0
   VAR f_nonMatchingPixelVector
   VAR f_frameOne
   VAR f_frameTwo
   VAR f_pixelsThatMatch INIT 0
   VAR f_pixelsIgnored INIT 0
   VAR f_tolerance INIT 0
   VAR f_matchingPercent INIT 0.0
   METHOD initFields_ImageComparisonResult()
   METHOD jinit_ImageComparisonResult_6(l_name, l_bufferedImage, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance)
   METHOD getMatchingPercent_0()
   METHOD add_1(l_pixel)
   METHOD getNonMatchingPixelVector_0()
   METHOD toString_0()
   METHOD getBufferedImages_0()
   METHOD getTolerance_0()
   METHOD setTolerance_1(l_tolerance)
   METHOD getFrameOne_0()
   METHOD getFrameTwo_0()
ENDCLASS

CREATE CLASS ImageComparisonResult_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonResult_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonResult_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonResult_jstatics
   RETURN Self

METHOD initFields_ImageComparisonResult() CLASS ImageComparisonResult
   ImageComparisonResult_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_bufferedImages := JR_NewArray( 2, NIL )
    ::f_matchingPercent := JR_F32( JR_I32( - ( 1 ) ) )
   RETURN Self

    
METHOD jinit_ImageComparisonResult_6(l_name, l_bufferedImage, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance) CLASS ImageComparisonResult
   LOCAL l_imageHeight, l_imageWidth, l_imageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageComparisonResult()
        Self:f_name := l_name
        Self:f_nonMatchingPixelVector := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_bufferedImages[ 1 ] := l_bufferedImage
        Self:f_bufferedImages[ 2 ] := l_bufferedImage2
        Self:f_frameOne := l_frameOne
        Self:f_frameTwo := l_frameTwo
        ::setTolerance_1( 0 )
        l_imageHeight := l_bufferedImage:getHeight_0()
        l_imageWidth := l_bufferedImage:getWidth_0()
        IF ( l_bufferedImage:getHeight_0() != l_bufferedImage2:getHeight_0() )
            Self:f_isSameHeight := .F.
            IF ( l_imageHeight > l_bufferedImage2:getHeight_0() )
                l_imageHeight := l_bufferedImage2:getHeight_0()
            ENDIF
        ELSE
            Self:f_isSameHeight := .T.
        ENDIF
        IF ( l_bufferedImage:getWidth_0() != l_bufferedImage2:getWidth_0() )
            Self:f_isSameWidth := .F.
            IF ( l_imageWidth > l_bufferedImage2:getWidth_0() )
                l_imageWidth := l_bufferedImage2:getWidth_0()
            ENDIF
        ELSE
            Self:f_isSameWidth := .T.
        ENDIF
        Self:f_imageWidth := l_imageWidth
        Self:f_imageHeight := l_imageHeight
        IF ( ( ! Self:f_isSameWidth ) .OR. ( ! Self:f_isSameHeight ) )
            l_imageUtil := ImageUtil_jcls():getInstance_0()
            Self:f_logUtil:putF_3( e"Images were not the same size? Most likely a resolution change.", Self, Self:f_commonStrings:f_CONSTRUCTOR )
            Self:f_logUtil:putF_3( ( e"1: " + l_imageUtil:toString_1( l_bufferedImage ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
            Self:f_logUtil:putF_3( ( e"2: " + l_imageUtil:toString_1( l_bufferedImage2 ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD getMatchingPercent_0() CLASS ImageComparisonResult
        IF ( Self:f_matchingPercent == JR_F32( JR_I32( - ( 1 ) ) ) )
            Self:f_matchingPercent := JR_F32( JR_FDiv( JR_F32( Self:f_pixelsThatMatch ), JR_F32( (JR_I32( Self:f_imageWidth * Self:f_imageHeight )) ) ) )
        ENDIF
        RETURN Self:f_matchingPercent

    
METHOD add_1(l_pixel) CLASS ImageComparisonResult
        Self:f_nonMatchingPixelVector:add_1( l_pixel )
    RETURN NIL

    
METHOD getNonMatchingPixelVector_0() CLASS ImageComparisonResult
        RETURN Self:f_nonMatchingPixelVector

    
METHOD toString_0() CLASS ImageComparisonResult
        RETURN StringMaker():jinit_StringMaker_0():append_1( e"ImageComparisonInfo: " ):append_1( Self:f_name ):append_1( e" Number Of Matching Pixels: " ):appendint_1( Self:f_pixelsThatMatch ):append_1( e"\nNumber Of Non-Matching Pixels: " ):appendint_1( ::getNonMatchingPixelVector_0():size_0() ):append_1( e"\nNumber Of Pixels Ignored: " ):appendint_1( Self:f_pixelsIgnored ):append_1( e"\nMatching Percentage: " ):appendfloat_1( ::getMatchingPercent_0() ):toString_0()

    
METHOD getBufferedImages_0() CLASS ImageComparisonResult
        RETURN Self:f_bufferedImages

    
METHOD getTolerance_0() CLASS ImageComparisonResult
        RETURN Self:f_tolerance

    
METHOD setTolerance_1(l_tolerance) CLASS ImageComparisonResult
        Self:f_tolerance := l_tolerance
    RETURN NIL

    
METHOD getFrameOne_0() CLASS ImageComparisonResult
        RETURN Self:f_frameOne

    
METHOD getFrameTwo_0() CLASS ImageComparisonResult
        RETURN Self:f_frameTwo



