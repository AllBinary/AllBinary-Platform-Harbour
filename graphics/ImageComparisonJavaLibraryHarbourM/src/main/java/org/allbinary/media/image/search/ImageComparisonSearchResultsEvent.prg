// Generated Code Do Not Modify
// package org.allbinary.media.image.search
#include "hbclass.ch"

CREATE CLASS ImageComparisonSearchResultsEvent INHERIT AllBinaryEventObject
   VAR f_imageComparisonSearch
   MESSAGE initFields_ImageComparisonSearchResultsEvent METHOD jm1()
   MESSAGE jinit_ImageComparisonSearchResultsEvent_2 METHOD jm2(l_anyType, l_imageComparisonSearch)
   METHOD getImageComparisonSearch_0()
   METHOD setImageComparisonSearch_1(l_imageComparisonSearch)
ENDCLASS

CREATE CLASS ImageComparisonSearchResultsEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonSearchResultsEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonSearchResultsEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonSearchResultsEvent_jstatics
   RETURN Self

METHOD jm1() CLASS ImageComparisonSearchResultsEvent
   ImageComparisonSearchResultsEvent_jcls()
   RETURN Self

    
METHOD jm2(l_anyType, l_imageComparisonSearch) CLASS ImageComparisonSearchResultsEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_ImageComparisonSearchResultsEvent()
        ::setImageComparisonSearch_1( l_imageComparisonSearch )
   RETURN Self

    
METHOD getImageComparisonSearch_0() CLASS ImageComparisonSearchResultsEvent
        RETURN Self:f_imageComparisonSearch

    
METHOD setImageComparisonSearch_1(l_imageComparisonSearch) CLASS ImageComparisonSearchResultsEvent
        Self:f_imageComparisonSearch := l_imageComparisonSearch
    RETURN NIL



