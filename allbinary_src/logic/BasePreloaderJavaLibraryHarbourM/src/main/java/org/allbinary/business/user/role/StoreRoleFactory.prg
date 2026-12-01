// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS StoreRoleFactory INHERIT JObject
   VAR f_roles
   VAR f_subscriberRoles
   VAR f_wholesaleRoles
   METHOD initFields_StoreRoleFactory()
   METHOD jinit_StoreRoleFactory_0()
   METHOD getRoles_0()
   METHOD getSubscriberRoles_0()
   METHOD getWholesaleRoles_0()
ENDCLASS

CREATE CLASS StoreRoleFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreRoleFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreRoleFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreRoleFactory_jstatics
    ::f_instance := StoreRoleFactory():jinit_StoreRoleFactory_0()
   RETURN Self

METHOD initFields_StoreRoleFactory() CLASS StoreRoleFactory
   StoreRoleFactory_jcls()
    ::f_roles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_subscriberRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_wholesaleRoles := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS StoreRoleFactory_jstatics
        RETURN StoreRoleFactory_jcls():f_instance

    
METHOD jinit_StoreRoleFactory_0() CLASS StoreRoleFactory
   LOCAL l_basicUserRoleFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreRoleFactory()
        l_basicUserRoleFactory := BasicUserRoleFactory_jcls():getInstance_0()
        Self:f_roles:add_1( l_basicUserRoleFactory:f_CUSTOMER )
        Self:f_roles:add_1( l_basicUserRoleFactory:f_SUBSCRIBERCUSTOMER )
        Self:f_roles:add_1( l_basicUserRoleFactory:f_WHOLESALECUSTOMER )
        Self:f_subscriberRoles:add_1( l_basicUserRoleFactory:f_SUBSCRIBERCUSTOMER )
        Self:f_wholesaleRoles:add_1( l_basicUserRoleFactory:f_WHOLESALECUSTOMER )
   RETURN Self

    
METHOD getRoles_0() CLASS StoreRoleFactory
        RETURN Self:f_roles

    
METHOD getSubscriberRoles_0() CLASS StoreRoleFactory
        RETURN Self:f_subscriberRoles

    
METHOD getWholesaleRoles_0() CLASS StoreRoleFactory
        RETURN Self:f_wholesaleRoles



