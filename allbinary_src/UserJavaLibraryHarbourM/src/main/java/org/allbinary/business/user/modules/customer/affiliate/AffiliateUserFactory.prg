// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.customer.affiliate
#include "hbclass.ch"

CREATE CLASS AffiliateUserFactory INHERIT JObject
   METHOD initFields_AffiliateUserFactory()
   METHOD jifaces()
   METHOD jinit_AffiliateUserFactory_0()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS AffiliateUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AffiliateUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AffiliateUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AffiliateUserFactory_jstatics
   RETURN Self

METHOD initFields_AffiliateUserFactory() CLASS AffiliateUserFactory
   AffiliateUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS AffiliateUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_AffiliateUserFactory_0() CLASS AffiliateUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AffiliateUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AffiliateUserFactory
        RETURN AffiliateUser():jinit_AffiliateUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS AffiliateUserFactory
        RETURN AffiliateUser():jinit_AffiliateUser_1( l_hashMap )



