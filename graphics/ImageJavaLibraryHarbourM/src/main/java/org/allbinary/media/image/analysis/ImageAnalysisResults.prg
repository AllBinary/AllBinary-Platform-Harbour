// Generated Code Do Not Modify
// package org.allbinary.media.image.analysis
#include "hbclass.ch"

CREATE CLASS ImageAnalysisResults INHERIT JObject
   VAR f_imageColorRangeResults
   VAR f_imageColorResults
   VAR f_averageAmbientLevel INIT 0.0
   METHOD initFields_ImageAnalysisResults()
   METHOD jinit_ImageAnalysisResults_0()
   METHOD getImageColorRangeResults_0()
   METHOD setImageColorRangeResults_1(l_imageColorRangeResults)
   METHOD getAverageAmbientLevel_0()
   METHOD setAverageAmbientLevel_1(l_averageAmbientLevel)
   METHOD getImageColorResults_0()
   METHOD setImageColorResults_1(l_imageColorResults)
ENDCLASS

CREATE CLASS ImageAnalysisResults_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageAnalysisResults_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageAnalysisResults_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageAnalysisResults_jstatics
   RETURN Self

METHOD initFields_ImageAnalysisResults() CLASS ImageAnalysisResults
   ImageAnalysisResults_jcls()
   RETURN Self

    
METHOD jinit_ImageAnalysisResults_0() CLASS ImageAnalysisResults
   ::JObject:jinit_JObject_0()
   ::initFields_ImageAnalysisResults()
        Self:f_imageColorRangeResults := ImageColorRangeResults():jinit_ImageColorRangeResults_0()
        Self:f_imageColorResults := ImageColorResults():jinit_ImageColorResults_0()
   RETURN Self

    
METHOD getImageColorRangeResults_0() CLASS ImageAnalysisResults
        RETURN Self:f_imageColorRangeResults

    
METHOD setImageColorRangeResults_1(l_imageColorRangeResults) CLASS ImageAnalysisResults
        Self:f_imageColorRangeResults := l_imageColorRangeResults
    RETURN NIL

    
METHOD getAverageAmbientLevel_0() CLASS ImageAnalysisResults
        RETURN Self:f_averageAmbientLevel

    
METHOD setAverageAmbientLevel_1(l_averageAmbientLevel) CLASS ImageAnalysisResults
        Self:f_averageAmbientLevel := l_averageAmbientLevel
    RETURN NIL

    
METHOD getImageColorResults_0() CLASS ImageAnalysisResults
        RETURN Self:f_imageColorResults

    
METHOD setImageColorResults_1(l_imageColorResults) CLASS ImageAnalysisResults
        Self:f_imageColorResults := l_imageColorResults
    RETURN NIL



