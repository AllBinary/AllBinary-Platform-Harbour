// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageProcessorInput INHERIT JObject
   VAR f_bufferedImageArray
   VAR f_files
   METHOD initFields_ImageProcessorInput()
   METHOD jinit_ImageProcessorInput_2(l_files, l_bufferedImageArray)
   METHOD getBufferedImageArray_0()
   METHOD getFiles_0()
ENDCLASS

CREATE CLASS ImageProcessorInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageProcessorInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageProcessorInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageProcessorInput_jstatics
   RETURN Self

METHOD initFields_ImageProcessorInput() CLASS ImageProcessorInput
   ImageProcessorInput_jcls()
   RETURN Self

    
METHOD jinit_ImageProcessorInput_2(l_files, l_bufferedImageArray) CLASS ImageProcessorInput
        ::JObject:jinit_JObject_0(  )
        ::initFields_ImageProcessorInput()
        Self:f_bufferedImageArray := l_bufferedImageArray
        Self:f_files := l_files
   RETURN Self

    
METHOD getBufferedImageArray_0() CLASS ImageProcessorInput
        RETURN Self:f_bufferedImageArray

    
METHOD getFiles_0() CLASS ImageProcessorInput
        RETURN Self:f_files



