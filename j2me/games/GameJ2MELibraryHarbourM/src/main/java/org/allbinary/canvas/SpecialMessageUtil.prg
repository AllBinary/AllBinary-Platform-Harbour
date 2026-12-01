// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS SpecialMessageUtil INHERIT JObject
   METHOD initFields_SpecialMessageUtil()
   METHOD jinit_SpecialMessageUtil_0()
   METHOD get_0()
ENDCLASS

CREATE CLASS SpecialMessageUtil_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SpecialMessageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialMessageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialMessageUtil_jstatics
    ::f_SINGLETON := SpecialMessageUtil():jinit_SpecialMessageUtil_0()
   RETURN Self

METHOD initFields_SpecialMessageUtil() CLASS SpecialMessageUtil
   SpecialMessageUtil_jcls()
   RETURN Self

METHOD jinit_SpecialMessageUtil_0() CLASS SpecialMessageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_SpecialMessageUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS SpecialMessageUtil_jstatics
        RETURN SpecialMessageUtil_jcls():f_SINGLETON

    
METHOD get_0() CLASS SpecialMessageUtil
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JMemory_jcls():getInfo_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( GameStatisticsFactory_jcls():getInstance_0():toString_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( e" Option: " )
        IF Features_jcls():getInstance_0():isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL_AUTO_SELECT )
            l_stringBuffer:append_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL_AUTO_SELECT:getName_0() )
        ELSE
            l_stringBuffer:append_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL_MINIMUM:getName_0() )
        ENDIF
        RETURN l_stringBuffer:toString_0()



