// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS ClientInformationFactory INHERIT JObject
   METHOD initFields_ClientInformationFactory()
   METHOD jinit_ClientInformationFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS ClientInformationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ClientInformationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ClientInformationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ClientInformationFactory_jstatics
   RETURN Self

METHOD initFields_ClientInformationFactory() CLASS ClientInformationFactory
   ClientInformationFactory_jcls()
   RETURN Self

METHOD jinit_ClientInformationFactory_0() CLASS ClientInformationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ClientInformationFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ClientInformationFactory
   LOCAL l_logUtil, l_commonStrings, l_stringUtil
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_logUtil:putF_3( l_commonStrings:f_NOT_IMPLEMENTED, Self, l_commonStrings:f_GET_INSTANCE )
        l_stringUtil := StringUtil_jcls():getInstance_0()
        RETURN ClientInformation():jinit_ClientInformation_4( l_stringUtil:f_NULL_STRING, l_stringUtil:f_NULL_STRING, l_stringUtil:f_NULL_STRING, l_stringUtil:f_NULL_STRING )



