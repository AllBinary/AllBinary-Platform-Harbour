// Generated Code Do Not Modify
// package org.allbinary.logic
#include "hbclass.ch"

CREATE CLASS PropertyInitUtil INHERIT JObject
   METHOD initFields_PropertyInitUtil()
   METHOD jinit_PropertyInitUtil_0()
ENDCLASS

CREATE CLASS PropertyInitUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_1(l_value)
ENDCLASS

FUNCTION PropertyInitUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PropertyInitUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PropertyInitUtil_jstatics
    ::f_instance := PropertyInitUtil():jinit_PropertyInitUtil_0()
   RETURN Self

METHOD initFields_PropertyInitUtil() CLASS PropertyInitUtil
   PropertyInitUtil_jcls()
   RETURN Self

METHOD jinit_PropertyInitUtil_0() CLASS PropertyInitUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PropertyInitUtil()
   RETURN Self

    
METHOD getInstance_1(l_value) CLASS PropertyInitUtil_jstatics
   LOCAL l_commonStrings, l_logUtil
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"PropertyInitUtil: " ):appendint_1( l_value ):toString_0(), l_logUtil, l_commonStrings:f_CONSTRUCTOR )
        RETURN PropertyInitUtil_jcls():f_instance



