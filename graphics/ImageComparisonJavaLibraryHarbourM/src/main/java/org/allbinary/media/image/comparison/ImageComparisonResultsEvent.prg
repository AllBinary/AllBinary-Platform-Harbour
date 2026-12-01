// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ImageComparisonResultsEvent INHERIT AllBinaryEventObject
   VAR f_imageComparisonResult
   MESSAGE initFields_ImageComparisonResultsEvent METHOD jm1()
   METHOD jinit_ImageComparisonResultsEvent_2(l_anyType, l_imageComparisonInfo)
   METHOD getImageComparisonResult_0()
   METHOD setImageComparisonResult_1(l_imageComparisonResult)
ENDCLASS

CREATE CLASS ImageComparisonResultsEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonResultsEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonResultsEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonResultsEvent_jstatics
   RETURN Self

METHOD jm1() CLASS ImageComparisonResultsEvent
   ImageComparisonResultsEvent_jcls()
   RETURN Self

    
METHOD jinit_ImageComparisonResultsEvent_2(l_anyType, l_imageComparisonInfo) CLASS ImageComparisonResultsEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_ImageComparisonResultsEvent()
        ::setImageComparisonResult_1( l_imageComparisonInfo )
   RETURN Self

    
METHOD getImageComparisonResult_0() CLASS ImageComparisonResultsEvent
        RETURN Self:f_imageComparisonResult

    
METHOD setImageComparisonResult_1(l_imageComparisonResult) CLASS ImageComparisonResultsEvent
        Self:f_imageComparisonResult := l_imageComparisonResult
    RETURN NIL



