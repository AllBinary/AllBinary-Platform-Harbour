// Generated Code Do Not Modify
// package org.allbinary.media.image.analysis
#include "hbclass.ch"

CREATE CLASS ImageAnalysis INHERIT JObject
   VAR f_logUtil
   METHOD initFields_ImageAnalysis()
   METHOD jinit_ImageAnalysis_0()
   METHOD process_2(l_bufferedImageArray, l_colorRangeInterface)
ENDCLASS

CREATE CLASS ImageAnalysis_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD process_2(l_bufferedImage, l_colorRangeInterface)
   METHOD processColorRangeResults_3(l_imageAnalysisResults, l_colorRangeInterface, l_color)
   METHOD processImageColorResults_3(l_imageColorResults, l_colorRangeInterface, l_color)
ENDCLASS

FUNCTION ImageAnalysis_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageAnalysis_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageAnalysis_jstatics
    ::f_instance := ImageAnalysis():jinit_ImageAnalysis_0()
   RETURN Self

METHOD initFields_ImageAnalysis() CLASS ImageAnalysis
   ImageAnalysis_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageAnalysis_jstatics
        RETURN ImageAnalysis_jcls():f_instance

    
METHOD jinit_ImageAnalysis_0() CLASS ImageAnalysis
   ::JObject:jinit_JObject_0()
   ::initFields_ImageAnalysis()
   RETURN Self

    
METHOD process_2(l_bufferedImageArray, l_colorRangeInterface) CLASS ImageAnalysis
   LOCAL l_commonStrings, l_imageAnalysisResultsArray, l_index, jvforN69383
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START + l_colorRangeInterface:toString_0() ), Self, l_commonStrings:f_PROCESS )
        l_imageAnalysisResultsArray := JR_NewArray( Len( l_bufferedImageArray ), NIL )
        l_index := 0
        jvforN69383 := .T.
        DO WHILE IIF( jvforN69383, ( jvforN69383 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
            l_imageAnalysisResultsArray[ l_index + 1 ] := ImageAnalysis_jcls():process_2( l_bufferedImageArray[ l_index + 1 ], l_colorRangeInterface )
        ENDDO
        RETURN l_imageAnalysisResultsArray

    
METHOD process_2(l_bufferedImage, l_colorRangeInterface) CLASS ImageAnalysis_jstatics
   LOCAL l_imageAnalysisResults, l_redTotal, l_greenTotal, l_blueTotal, l_indexY, jvforN69762, l_indexX, jvforN69770, l_keyInteger, l_colorCacheable, l_color, l_totalPixels, l_colorAverage
        l_imageAnalysisResults := ImageAnalysisResults():jinit_ImageAnalysisResults_0()
        l_redTotal := 0
        l_greenTotal := 0
        l_blueTotal := 0
        l_indexY := 0
        jvforN69762 := .T.
        DO WHILE IIF( jvforN69762, ( jvforN69762 := .F., .T. ), ( l_indexY++, .T. ) ) .AND. ( ( l_indexY < l_bufferedImage:getHeight_0() ) )
            l_indexX := 0
            jvforN69770 := .T.
            DO WHILE IIF( jvforN69770, ( jvforN69770 := .F., .T. ), ( l_indexX++, .T. ) ) .AND. ( ( l_indexX < l_bufferedImage:getWidth_0() ) )
                l_keyInteger := Integer_jcls():valueOf_1( l_bufferedImage:getRGB_2( l_indexX, l_indexY ) )
                l_colorCacheable := ColorCacheFactory_jcls():getInstance_0():get_1( l_keyInteger )
                l_color := l_colorCacheable:getColor_0()
                ImageAnalysis_jcls():processColorRangeResults_3( l_imageAnalysisResults, l_colorRangeInterface, l_color )
                ImageAnalysis_jcls():processImageColorResults_3( l_imageAnalysisResults:getImageColorResults_0(), l_colorRangeInterface, l_color )
                l_redTotal := JR_I64( l_redTotal + l_color:getRed_0() )
                l_greenTotal := JR_I64( l_greenTotal + l_color:getGreen_0() )
                l_blueTotal := JR_I64( l_blueTotal + l_color:getBlue_0() )
            ENDDO
        ENDDO
        l_totalPixels := l_imageAnalysisResults:getImageColorRangeResults_0():getTotalPixelsChecked_0()
        l_colorAverage := l_imageAnalysisResults:getImageColorResults_0():getColorAverage_0()
        l_colorAverage:setAvgRed_1( JR_F32( JR_FDiv( JR_F32( l_redTotal ), JR_F32( l_totalPixels ) ) ) )
        l_colorAverage:setAvgGreen_1( JR_F32( JR_FDiv( JR_F32( l_greenTotal ), JR_F32( l_totalPixels ) ) ) )
        l_colorAverage:setAvgBlue_1( JR_F32( JR_FDiv( JR_F32( l_blueTotal ), JR_F32( l_totalPixels ) ) ) )
        RETURN l_imageAnalysisResults

    
METHOD processColorRangeResults_3(l_imageAnalysisResults, l_colorRangeInterface, l_color) CLASS ImageAnalysis_jstatics
        IF l_colorRangeInterface:isInRange_1( l_color )
            l_imageAnalysisResults:getImageColorRangeResults_0():addMatchingPixelsChecked_0()
        ELSE
        ENDIF
        l_imageAnalysisResults:getImageColorRangeResults_0():addTotalPixelsChecked_0()
    RETURN NIL

    
METHOD processImageColorResults_3(l_imageColorResults, l_colorRangeInterface, l_color) CLASS ImageAnalysis_jstatics
        IF ( l_color:getRed_0() < l_imageColorResults:getColorRange_0():getMinRed_0() )
            l_imageColorResults:getColorRange_0():setMinRed_1( l_color:getRed_0() )
        ENDIF
        IF ( l_color:getGreen_0() < l_imageColorResults:getColorRange_0():getMinGreen_0() )
            l_imageColorResults:getColorRange_0():setMinGreen_1( l_color:getGreen_0() )
        ENDIF
        IF ( l_color:getBlue_0() < l_imageColorResults:getColorRange_0():getMinBlue_0() )
            l_imageColorResults:getColorRange_0():setMinBlue_1( l_color:getBlue_0() )
        ENDIF
        IF ( l_color:getRed_0() > l_imageColorResults:getColorRange_0():getMaxRed_0() )
            l_imageColorResults:getColorRange_0():setMaxRed_1( l_color:getRed_0() )
        ENDIF
        IF ( l_color:getGreen_0() > l_imageColorResults:getColorRange_0():getMaxGreen_0() )
            l_imageColorResults:getColorRange_0():setMaxGreen_1( l_color:getGreen_0() )
        ENDIF
        IF ( l_color:getBlue_0() > l_imageColorResults:getColorRange_0():getMaxBlue_0() )
            l_imageColorResults:getColorRange_0():setMaxBlue_1( l_color:getBlue_0() )
        ENDIF
    RETURN NIL



