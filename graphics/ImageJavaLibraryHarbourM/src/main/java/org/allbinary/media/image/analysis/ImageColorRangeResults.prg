// Generated Code Do Not Modify
// package org.allbinary.media.image.analysis
#include "hbclass.ch"

CREATE CLASS ImageColorRangeResults INHERIT JObject
   VAR f_colorRangeInterface
   VAR f_matchingPixelsChecked INIT 0
   VAR f_totalPixelsChecked INIT 0
   METHOD initFields_ImageColorRangeResults()
   METHOD jinit_ImageColorRangeResults_0()
   METHOD getColorRangeInterface_0()
   METHOD setColorRangeInterface_1(l_colorRangeInterface)
   METHOD getMatchingPixelsChecked_0()
   METHOD setMatchingPixelsChecked_1(l_matchingPixelsChecked)
   METHOD addMatchingPixelsChecked_0()
   METHOD getTotalPixelsChecked_0()
   METHOD addTotalPixelsChecked_0()
   METHOD setTotalPixelsChecked_1(l_totalPixelsChecked)
   METHOD getPercent_0()
ENDCLASS

CREATE CLASS ImageColorRangeResults_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageColorRangeResults_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageColorRangeResults_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageColorRangeResults_jstatics
   RETURN Self

METHOD initFields_ImageColorRangeResults() CLASS ImageColorRangeResults
   ImageColorRangeResults_jcls()
   RETURN Self

    
METHOD jinit_ImageColorRangeResults_0() CLASS ImageColorRangeResults
   ::JObject:jinit_JObject_0()
   ::initFields_ImageColorRangeResults()
        ::setColorRangeInterface_1( ColorRange():jinit_ColorRange_0() )
   RETURN Self

    
METHOD getColorRangeInterface_0() CLASS ImageColorRangeResults
        RETURN Self:f_colorRangeInterface

    
METHOD setColorRangeInterface_1(l_colorRangeInterface) CLASS ImageColorRangeResults
        Self:f_colorRangeInterface := l_colorRangeInterface
    RETURN NIL

    
METHOD getMatchingPixelsChecked_0() CLASS ImageColorRangeResults
        RETURN Self:f_matchingPixelsChecked

    
METHOD setMatchingPixelsChecked_1(l_matchingPixelsChecked) CLASS ImageColorRangeResults
        Self:f_matchingPixelsChecked := l_matchingPixelsChecked
    RETURN NIL

    
METHOD addMatchingPixelsChecked_0() CLASS ImageColorRangeResults
        Self:f_matchingPixelsChecked++
    RETURN NIL

    
METHOD getTotalPixelsChecked_0() CLASS ImageColorRangeResults
        RETURN Self:f_totalPixelsChecked

    
METHOD addTotalPixelsChecked_0() CLASS ImageColorRangeResults
        Self:f_totalPixelsChecked++
    RETURN NIL

    
METHOD setTotalPixelsChecked_1(l_totalPixelsChecked) CLASS ImageColorRangeResults
        Self:f_totalPixelsChecked := l_totalPixelsChecked
    RETURN NIL

    
METHOD getPercent_0() CLASS ImageColorRangeResults
        RETURN (JR_F32( JR_FDiv( JR_F32( ::getMatchingPixelsChecked_0() ), JR_F32( ::getTotalPixelsChecked_0() ) ) ))



