// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageProcessorInputCompositeInterface INHERIT JObject
   MESSAGE jinit_ImageProcessorInputComposi_8cb232302c METHOD jm1()
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
ENDCLASS

CREATE CLASS ImageProcessorInputCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageProcessorInputCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageProcessorInputCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageProcessorInputCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ImageProcessorInputCompositeInterface
   RETURN Self

    
METHOD getImageProcessorInput_0() CLASS ImageProcessorInputCompositeInterface
   Break( JR_AbstractMethod( "getImageProcessorInput" ) )
   RETURN NIL

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS ImageProcessorInputCompositeInterface
   Break( JR_AbstractMethod( "setImageProcessorInput" ) )
   RETURN NIL



