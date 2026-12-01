// Generated Code Do Not Modify
// package org.allbinary.input.media.image
#include "hbclass.ch"

CREATE CLASS InputImageType INHERIT JObject
   VAR f_name
   VAR f_index INIT 0
   METHOD initFields_InputImageType()
   METHOD jinit_InputImageType_2(l_name, l_index)
   METHOD toString_0()
   METHOD getName_0()
   METHOD getIndex_0()
ENDCLASS

CREATE CLASS InputImageType_jstatics
   VAR f_hashMap
   VAR f_TYPE_VECTOR
   VAR f_CAPTURE
   VAR f_COMPARISON
   VAR f_MOTION
   METHOD jclinit()
   METHOD getInstance_1(l_imageTypeString)
   METHOD getAllAsVector_0()
ENDCLASS

FUNCTION InputImageType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputImageType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputImageType_jstatics
    ::f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
    ::f_TYPE_VECTOR := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_CAPTURE := InputImageType():jinit_InputImageType_2( e"Capture", 0 )
    ::f_COMPARISON := InputImageType():jinit_InputImageType_2( e"Comparison", 1 )
    ::f_MOTION := InputImageType():jinit_InputImageType_2( e"Motion", 2 )
   RETURN Self

METHOD initFields_InputImageType() CLASS InputImageType
   InputImageType_jcls()
   RETURN Self

    
METHOD jinit_InputImageType_2(l_name, l_index) CLASS InputImageType
   ::JObject:jinit_JObject_0()
   ::initFields_InputImageType()
        Self:f_name := l_name
        Self:f_index := l_index
        InputImageType_jcls():f_TYPE_VECTOR:add_1( Self )
        InputImageType_jcls():f_hashMap:put_2( ::getName_0(), Self )
   RETURN Self

    
METHOD toString_0() CLASS InputImageType
        RETURN ( e"ImageType: " + ::getName_0() )

    
METHOD getName_0() CLASS InputImageType
        RETURN Self:f_name

    
METHOD getInstance_1(l_imageTypeString) CLASS InputImageType_jstatics
        RETURN InputImageType_jcls():f_hashMap:get_1( l_imageTypeString )

    
METHOD getAllAsVector_0() CLASS InputImageType_jstatics
        RETURN InputImageType_jcls():f_TYPE_VECTOR

    
METHOD getIndex_0() CLASS InputImageType
        RETURN Self:f_index



