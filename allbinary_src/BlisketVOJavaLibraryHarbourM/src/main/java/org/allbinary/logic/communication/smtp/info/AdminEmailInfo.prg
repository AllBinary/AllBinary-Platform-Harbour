// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.info
#include "hbclass.ch"

CREATE CLASS AdminEmailInfo INHERIT BasicEmailInfo
   VAR f_logUtil
   METHOD initFields_AdminEmailInfo()
   METHOD jinit_AdminEmailInfo_2(l_subject, l_textBody)
   METHOD init_0()
ENDCLASS

CREATE CLASS AdminEmailInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminEmailInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminEmailInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminEmailInfo_jstatics
   RETURN Self

METHOD initFields_AdminEmailInfo() CLASS AdminEmailInfo
   AdminEmailInfo_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AdminEmailInfo_2(l_subject, l_textBody) CLASS AdminEmailInfo
   LOCAL l_commonStrings
        ::BasicEmailInfo:jinit_BasicEmailInfo_2( l_subject, l_textBody )
        ::initFields_AdminEmailInfo()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS AdminEmailInfo
   LOCAL l_adminConfigurationInterface, l_contextConfigurationInterface, l_emailServerConfigurationInterface
        l_adminConfigurationInterface := AdminConfiguration():jinit_AdminConfiguration_0()
        l_contextConfigurationInterface := l_adminConfigurationInterface:getContextConfigurationInterface_0()
        l_emailServerConfigurationInterface := l_contextConfigurationInterface:getEmailServerConfigurationInterface_0()
        ::setEmailServerConfigurationInterface_1( l_emailServerConfigurationInterface )
    RETURN NIL



