// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS NullRTSFormInputFactory INHERIT JObject
   METHOD initFields_NullRTSFormInputFactory()
   METHOD jinit_NullRTSFormInputFactory_0()
ENDCLASS

CREATE CLASS NullRTSFormInputFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullRTSFormInputFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRTSFormInputFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRTSFormInputFactory_jstatics
    ::f_SINGLETON := RTSFormInput():jinit_RTSFormInput_1( BasicGroupFactory_jcls():getInstance_0():f_NONE_ARRAY )
   RETURN Self

METHOD initFields_NullRTSFormInputFactory() CLASS NullRTSFormInputFactory
   NullRTSFormInputFactory_jcls()
   RETURN Self

METHOD jinit_NullRTSFormInputFactory_0() CLASS NullRTSFormInputFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NullRTSFormInputFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS NullRTSFormInputFactory_jstatics
        RETURN NullRTSFormInputFactory_jcls():f_SINGLETON



