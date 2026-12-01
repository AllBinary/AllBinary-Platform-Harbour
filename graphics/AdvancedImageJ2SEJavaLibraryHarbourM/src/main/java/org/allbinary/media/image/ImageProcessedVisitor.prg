// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageProcessedVisitor INHERIT JObject
   METHOD jifaces()
   METHOD jinit_ImageProcessedVisitor_0()
   METHOD visit_3(l_generatedBufferedImage, l_nameEnding, l_index)
ENDCLASS

CREATE CLASS ImageProcessedVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageProcessedVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageProcessedVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageProcessedVisitor_jstatics
   RETURN Self

METHOD jifaces() CLASS ImageProcessedVisitor
   RETURN " ImageProcessorInputCompositeInterface " + ::JObject:jifaces()

METHOD jinit_ImageProcessedVisitor_0() CLASS ImageProcessedVisitor
   RETURN Self

    
METHOD visit_3(l_generatedBufferedImage, l_nameEnding, l_index) CLASS ImageProcessedVisitor
   Break( JR_AbstractMethod( "visit" ) )
   RETURN NIL



