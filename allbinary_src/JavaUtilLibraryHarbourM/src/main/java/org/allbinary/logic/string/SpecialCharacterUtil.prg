// Generated Code Do Not Modify
// package org.allbinary.logic.string
#include "hbclass.ch"

CREATE CLASS SpecialCharacterUtil INHERIT JObject
   METHOD initFields_SpecialCharacterUtil()
   METHOD jinit_SpecialCharacterUtil_0()
ENDCLASS

CREATE CLASS SpecialCharacterUtil_jstatics
   METHOD jclinit()
   METHOD getHashMap_0()
ENDCLASS

FUNCTION SpecialCharacterUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialCharacterUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialCharacterUtil_jstatics
   RETURN Self

METHOD initFields_SpecialCharacterUtil() CLASS SpecialCharacterUtil
   SpecialCharacterUtil_jcls()
   RETURN Self

METHOD jinit_SpecialCharacterUtil_0() CLASS SpecialCharacterUtil
   ::JObject:jinit_JObject_0()
   ::initFields_SpecialCharacterUtil()
   RETURN Self

    
METHOD getHashMap_0() CLASS SpecialCharacterUtil_jstatics
   LOCAL l_commonSeps, l_commonPhoneStrings, l_stringUtil, l_hashMap
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( e"!", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"@", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( l_commonPhoneStrings:f_POUND, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"$", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"%", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"^", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( l_commonSeps:f_AMPERSAND, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( l_commonPhoneStrings:f_STAR, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( l_commonSeps:f_PARENTHESIS_OPEN, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( l_commonSeps:f_PARENTHESIS_CLOSE, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( l_commonSeps:f_DASH, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( l_commonSeps:f_UNDERSCORE, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( MathData_jcls():getInstance_0():f_PLUS, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( l_commonSeps:f_EQUALS, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"\\", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"|", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e",", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"<", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e">", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"?", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( AbPathData_jcls():getInstance_0():f_SEPARATOR, l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"~", l_stringUtil:f_EMPTY_STRING )
        l_hashMap:put_2( e"`", l_stringUtil:f_EMPTY_STRING )
        RETURN l_hashMap



