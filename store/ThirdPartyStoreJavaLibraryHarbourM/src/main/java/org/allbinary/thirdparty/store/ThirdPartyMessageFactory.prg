// Generated Code Do Not Modify
// package org.allbinary.thirdparty.store
#include "hbclass.ch"

CREATE CLASS ThirdPartyMessageFactory INHERIT JObject
   VAR f_AUTHORIZED
   VAR f_NOT_AUTHORIZED
   VAR f_LINKAGE_ERROR
   METHOD initFields_ThirdPartyMessageFactory()
   METHOD jinit_ThirdPartyMessageFactory_0()
ENDCLASS

CREATE CLASS ThirdPartyMessageFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThirdPartyMessageFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThirdPartyMessageFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThirdPartyMessageFactory_jstatics
    ::f_instance := ThirdPartyMessageFactory():jinit_ThirdPartyMessageFactory_0()
   RETURN Self

METHOD initFields_ThirdPartyMessageFactory() CLASS ThirdPartyMessageFactory
   ThirdPartyMessageFactory_jcls()
    ::f_AUTHORIZED := e"Authorized"
    ::f_NOT_AUTHORIZED := e"Not Authorized"
    ::f_LINKAGE_ERROR := e"Linkage Error"
   RETURN Self

METHOD jinit_ThirdPartyMessageFactory_0() CLASS ThirdPartyMessageFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ThirdPartyMessageFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ThirdPartyMessageFactory_jstatics
        RETURN ThirdPartyMessageFactory_jcls():f_instance



