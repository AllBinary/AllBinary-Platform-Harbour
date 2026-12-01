// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ImageComparisonResultsListener INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ImageComparisonResultsListener_0 METHOD jm1()
   METHOD onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent)
ENDCLASS

CREATE CLASS ImageComparisonResultsListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonResultsListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonResultsListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonResultsListener_jstatics
   RETURN Self

METHOD jifaces() CLASS ImageComparisonResultsListener
   RETURN " BasicEventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ImageComparisonResultsListener
   RETURN Self

    
METHOD onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent) CLASS ImageComparisonResultsListener
   Break( JR_AbstractMethod( "onImageComparisonResultsEvent" ) )
   RETURN NIL



