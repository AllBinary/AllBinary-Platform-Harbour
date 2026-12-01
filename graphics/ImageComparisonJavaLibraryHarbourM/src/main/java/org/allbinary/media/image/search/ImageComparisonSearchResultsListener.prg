// Generated Code Do Not Modify
// package org.allbinary.media.image.search
#include "hbclass.ch"

CREATE CLASS ImageComparisonSearchResultsListener INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ImageComparisonSearchResultsListener_0 METHOD jm1()
   MESSAGE onImageComparisonResultsEvent_1 METHOD jm2(l_imageComparisonSearchResultsEvent)
ENDCLASS

CREATE CLASS ImageComparisonSearchResultsListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonSearchResultsListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonSearchResultsListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonSearchResultsListener_jstatics
   RETURN Self

METHOD jifaces() CLASS ImageComparisonSearchResultsListener
   RETURN " BasicEventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ImageComparisonSearchResultsListener
   RETURN Self

    
METHOD jm2(l_imageComparisonSearchResultsEvent) CLASS ImageComparisonSearchResultsListener
   Break( JR_AbstractMethod( "onImageComparisonResultsEvent" ) )
   RETURN NIL



