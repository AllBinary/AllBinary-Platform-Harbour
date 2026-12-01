// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.customer.wholesale
#include "hbclass.ch"

CREATE CLASS WholesaleUserFactory INHERIT JObject
   METHOD initFields_WholesaleUserFactory()
   METHOD jifaces()
   METHOD jinit_WholesaleUserFactory_0()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS WholesaleUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WholesaleUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WholesaleUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WholesaleUserFactory_jstatics
   RETURN Self

METHOD initFields_WholesaleUserFactory() CLASS WholesaleUserFactory
   WholesaleUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS WholesaleUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_WholesaleUserFactory_0() CLASS WholesaleUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_WholesaleUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS WholesaleUserFactory
        RETURN WholesaleUser():jinit_WholesaleUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS WholesaleUserFactory
        RETURN WholesaleUser():jinit_WholesaleUser_1( l_hashMap )



