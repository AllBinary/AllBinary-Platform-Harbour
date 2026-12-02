// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS MIDPUtil INHERIT JObject
   METHOD initFields_MIDPUtil()
   METHOD jinit_MIDPUtil_0()
   METHOD createImageWH_2(l_width, l_height)
   METHOD createImageFromByteArray_3(l_imageData, l_imageOffset, l_imageLength)
   METHOD createImageFromInputStream_1(l_inputStream)
   METHOD createPlayerFromInputStream_2(l_inputStream, l_type)
   METHOD appendItem_2(l_form, l_item)
ENDCLASS

CREATE CLASS MIDPUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MIDPUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MIDPUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MIDPUtil_jstatics
    ::f_instance := MIDPUtil():jinit_MIDPUtil_0()
   RETURN Self

METHOD initFields_MIDPUtil() CLASS MIDPUtil
   MIDPUtil_jcls()
   RETURN Self

METHOD jinit_MIDPUtil_0() CLASS MIDPUtil
   ::JObject:jinit_JObject_0()
   ::initFields_MIDPUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS MIDPUtil_jstatics
        RETURN MIDPUtil_jcls():f_instance

    
METHOD createImageWH_2(l_width, l_height) CLASS MIDPUtil
        RETURN Image_jcls():createImageWH_2( l_width, l_height )

    
METHOD createImageFromByteArray_3(l_imageData, l_imageOffset, l_imageLength) CLASS MIDPUtil
        RETURN Image_jcls():createImageFromByteArray_3( l_imageData, l_imageOffset, l_imageLength )

    
METHOD createImageFromInputStream_1(l_inputStream) CLASS MIDPUtil
        RETURN Image_jcls():createImageFromInputStream_1( l_inputStream )

    
METHOD createPlayerFromInputStream_2(l_inputStream, l_type) CLASS MIDPUtil
        RETURN Manager_jcls():createPlayerFromInputStream_2( l_inputStream, l_type )

    
METHOD appendItem_2(l_form, l_item) CLASS MIDPUtil
        RETURN l_form:appendItem_1( l_item )



