// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS ImageFactory INHERIT JObject
   METHOD initFields_ImageFactory()
   METHOD jinit_ImageFactory_0()
   METHOD createImageUrl_1(l_url)
   METHOD createImage_3(l_caller, l_width, l_height)
   METHOD createImageFromInputStream_2(l_key, l_inputStream)
   METHOD createImageFromInputStream_1(l_inputStream)
ENDCLASS

CREATE CLASS ImageFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageFactory_jstatics
    ::f_instance := ImageFactory():jinit_ImageFactory_0()
   RETURN Self

METHOD initFields_ImageFactory() CLASS ImageFactory
   ImageFactory_jcls()
   RETURN Self

METHOD jinit_ImageFactory_0() CLASS ImageFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ImageFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageFactory_jstatics
        RETURN ImageFactory_jcls():f_instance

    
METHOD createImageUrl_1(l_url) CLASS ImageFactory
        RETURN Image_jcls():createImage_1( l_url )

    
METHOD createImage_3(l_caller, l_width, l_height) CLASS ImageFactory
        RETURN MIDPUtil_jcls():getInstance_0():createImageWH_2( l_width, l_height )

    
METHOD createImageFromInputStream_2(l_key, l_inputStream) CLASS ImageFactory
   LOCAL l_image
        l_image := MIDPUtil_jcls():getInstance_0():createImageFromInputStream_1( l_inputStream )
        RETURN l_image

    
METHOD createImageFromInputStream_1(l_inputStream) CLASS ImageFactory
        RETURN MIDPUtil_jcls():getInstance_0():createImageFromInputStream_1( l_inputStream )



