// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicTextEmailHelper INHERIT TagHelper
   VAR f_abeClientInformation
   VAR f_hashMap
   VAR f_pageContext
   METHOD initFields_BasicTextEmailHelper()
   METHOD jinit_BasicTextEmailHelper_2(l_hashMap, l_pageContext)
   METHOD send_0()
ENDCLASS

CREATE CLASS BasicTextEmailHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTextEmailHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTextEmailHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTextEmailHelper_jstatics
   RETURN Self

METHOD initFields_BasicTextEmailHelper() CLASS BasicTextEmailHelper
   BasicTextEmailHelper_jcls()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicTextEmailHelper_2(l_hashMap, l_pageContext) CLASS BasicTextEmailHelper
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_BasicTextEmailHelper()
        Self:f_pageContext := l_pageContext
        Self:f_hashMap := l_hashMap
   RETURN Self

    
METHOD send_0() CLASS BasicTextEmailHelper
   LOCAL l_adminEmailSubject, l_adminEmailTextBody, l_adminBasicEmailInfo, l_adminEmailInfo, l_adminUserEmailEventHandler
        l_adminEmailSubject := Self:f_hashMap:get_1( e"Subject" )
        l_adminEmailTextBody := Self:f_hashMap:get_1( e"Body" )
        l_adminBasicEmailInfo := AdminEmailInfo():jinit_AdminEmailInfo_2( l_adminEmailSubject, l_adminEmailTextBody )
        l_adminEmailInfo := EmailInfo():jinit_EmailInfo_1( l_adminBasicEmailInfo )
        l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, UserEmailEventNameData_jcls():f_INSTALLER )
        l_adminUserEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_INSTALLER, l_adminEmailInfo )
    RETURN NIL



