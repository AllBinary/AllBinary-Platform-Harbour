// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.customer.affiliate
#include "hbclass.ch"

CREATE CLASS AffiliateUser INHERIT User
   VAR f_affiliateSales
   METHOD initFields_AffiliateUser()
   METHOD jinit_AffiliateUser_0()
   METHOD jinit_AffiliateUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
   METHOD isSessionValid_0()
ENDCLASS

CREATE CLASS AffiliateUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AffiliateUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AffiliateUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AffiliateUser_jstatics
   RETURN Self

METHOD initFields_AffiliateUser() CLASS AffiliateUser
   AffiliateUser_jcls()
   RETURN Self

    
METHOD jinit_AffiliateUser_0() CLASS AffiliateUser
        ::User:jinit_User_0(  )
        ::initFields_AffiliateUser()
        Self:f_affiliateSales := AffiliateSales():jinit_AffiliateSales_0()
   RETURN Self

    
METHOD jinit_AffiliateUser_1(l_userHashMap) CLASS AffiliateUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_AffiliateUser()
        Self:f_affiliateSales := AffiliateSales():jinit_AffiliateSales_0()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS AffiliateUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS AffiliateUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL

    
METHOD isSessionValid_0() CLASS AffiliateUser
        RETURN Self:f_affiliateSales:isValid_0()



