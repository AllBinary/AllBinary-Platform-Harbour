// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.info
#include "hbclass.ch"

CREATE CLASS StoreEmailInfo INHERIT BasicEmailInfo
   VAR f_logUtil
   VAR f_storeFrontInterface
   METHOD initFields_StoreEmailInfo()
   METHOD jinit_StoreEmailInfo_3(l_storeFrontInterface, l_subject, l_textBody)
   METHOD init_0()
ENDCLASS

CREATE CLASS StoreEmailInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreEmailInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreEmailInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreEmailInfo_jstatics
   RETURN Self

METHOD initFields_StoreEmailInfo() CLASS StoreEmailInfo
   StoreEmailInfo_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreEmailInfo_3(l_storeFrontInterface, l_subject, l_textBody) CLASS StoreEmailInfo
   LOCAL l_commonStrings
        ::BasicEmailInfo:jinit_BasicEmailInfo_2( l_subject, l_textBody )
        ::initFields_StoreEmailInfo()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_storeFrontInterface := l_storeFrontInterface
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS StoreEmailInfo
   LOCAL l_contextConfigurationInterface, l_emailServerConfigurationInterface
        l_contextConfigurationInterface := Self:f_storeFrontInterface:getContextConfigurationInterface_0()
        l_emailServerConfigurationInterface := l_contextConfigurationInterface:getEmailServerConfigurationInterface_0()
        ::setEmailServerConfigurationInterface_1( l_emailServerConfigurationInterface )
    RETURN NIL



