// Generated Code Do Not Modify
// package org.allbinary.media.image.analysis
#include "hbclass.ch"

CREATE CLASS ImageColorResults INHERIT JObject
   VAR f_colorRange
   VAR f_colorAverage
   METHOD initFields_ImageColorResults()
   METHOD jinit_ImageColorResults_0()
   METHOD getColorRange_0()
   METHOD setColorRange_1(l_colorRange)
   METHOD getColorAverage_0()
   METHOD setColorAverage_1(l_colorAverage)
ENDCLASS

CREATE CLASS ImageColorResults_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageColorResults_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageColorResults_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageColorResults_jstatics
   RETURN Self

METHOD initFields_ImageColorResults() CLASS ImageColorResults
   ImageColorResults_jcls()
   RETURN Self

    
METHOD jinit_ImageColorResults_0() CLASS ImageColorResults
   ::JObject:jinit_JObject_0()
   ::initFields_ImageColorResults()
        ::setColorRange_1( ColorRange():jinit_ColorRange_0() )
        ::getColorRange_0():setMaxRed_1( JR_I32( - ( 1 ) ) )
        ::getColorRange_0():setMaxGreen_1( JR_I32( - ( 1 ) ) )
        ::getColorRange_0():setMaxBlue_1( JR_I32( - ( 1 ) ) )
        ::getColorRange_0():setMinRed_1( 256 )
        ::getColorRange_0():setMinGreen_1( 256 )
        ::getColorRange_0():setMinBlue_1( 256 )
        ::setColorAverage_1( ColorAverage():jinit_ColorAverage_0() )
   RETURN Self

    
METHOD getColorRange_0() CLASS ImageColorResults
        RETURN Self:f_colorRange

    
METHOD setColorRange_1(l_colorRange) CLASS ImageColorResults
        Self:f_colorRange := l_colorRange
    RETURN NIL

    
METHOD getColorAverage_0() CLASS ImageColorResults
        RETURN Self:f_colorAverage

    
METHOD setColorAverage_1(l_colorAverage) CLASS ImageColorResults
        Self:f_colorAverage := l_colorAverage
    RETURN NIL



