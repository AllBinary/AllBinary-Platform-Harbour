// Generated Code Do Not Modify
// package org.allbinary.logic
#include "hbclass.ch"

CREATE CLASS NullUtil INHERIT JObject
   VAR f_NULL_OBJECT
   VAR f_NULL_CLASS
   VAR f_NULL_OBJECT_ARRAY
   VAR f_NULL_CHAR_ARRAY
   VAR f_NULL_BYTE_ARRAY
   VAR f_NULL_SHORT_ARRAY_ARRAY
   VAR f_NULL_INT_ARRAY
   VAR f_NULL_INT_ARRAY_ARRAY
   VAR f_NULL_INT_ARRAY_ARRAY_ARRAY
   VAR f_NULL_FLOAT_ARRAY
   METHOD initFields_NullUtil()
   METHOD jinit_NullUtil_0()
ENDCLASS

CREATE CLASS NullUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullUtil_jstatics
    ::f_instance := NullUtil():jinit_NullUtil_0()
   RETURN Self

METHOD initFields_NullUtil() CLASS NullUtil
   NullUtil_jcls()
    ::f_NULL_OBJECT := JObject():jinit_JObject_0()
    ::f_NULL_CLASS := JR_GetClass( Self:f_NULL_OBJECT )
    ::f_NULL_OBJECT_ARRAY := JR_NewArray( 0, NIL )
    ::f_NULL_CHAR_ARRAY := JR_NewArray( 0, 0 )
    ::f_NULL_BYTE_ARRAY := JR_NewArray( 0, 0 )
    ::f_NULL_SHORT_ARRAY_ARRAY := JR_NewArray2( 0, 0, 0 )
    ::f_NULL_INT_ARRAY := JR_NewArray( 0, 0 )
    ::f_NULL_INT_ARRAY_ARRAY := JR_NewArray2( 0, 0, 0 )
    ::f_NULL_INT_ARRAY_ARRAY_ARRAY := JR_NewArray3( 0, 0, 0, 0 )
    ::f_NULL_FLOAT_ARRAY := JR_NewArray( 0, 0.0 )
   RETURN Self

METHOD jinit_NullUtil_0() CLASS NullUtil
   ::JObject:jinit_JObject_0()
   ::initFields_NullUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS NullUtil_jstatics
        RETURN NullUtil_jcls():f_instance



