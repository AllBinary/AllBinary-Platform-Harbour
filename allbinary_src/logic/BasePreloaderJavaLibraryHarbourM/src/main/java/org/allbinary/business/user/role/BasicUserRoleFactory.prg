// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS BasicUserRoleFactory INHERIT JObject
   VAR f_INACTIVITYTIMEOUT INIT 0
   VAR f_CUSTOMERTIMEOUT INIT 0
   VAR f_CUSTOMERMAXSESSIONTIME INIT 0
   VAR f_MAXSESSIONTIME INIT 0
   VAR f_INSTALLER
   VAR f_ADMINISTRATOR
   VAR f_CUSTOMER
   VAR f_SUBSCRIBERCUSTOMER
   VAR f_WHOLESALECUSTOMER
   VAR f_STOREMANAGER
   VAR f_PRODUCTMANAGER
   VAR f_CUSTOMERMANAGER
   VAR f_PAYMENTMANAGER
   VAR f_ORDERMANAGER
   VAR f_WEBMANAGER
   VAR f_REVIEWER
   VAR f_SHIPPING
   VAR f_ADJUSTER
   VAR f_WORKFLOWEDITOR
   VAR f_WIZARD
   VAR f_VIEWEDITOR
   METHOD initFields_BasicUserRoleFactory()
   METHOD jinit_BasicUserRoleFactory_0()
ENDCLASS

CREATE CLASS BasicUserRoleFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicUserRoleFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicUserRoleFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicUserRoleFactory_jstatics
    ::f_instance := BasicUserRoleFactory():jinit_BasicUserRoleFactory_0()
   RETURN Self

METHOD initFields_BasicUserRoleFactory() CLASS BasicUserRoleFactory
   BasicUserRoleFactory_jcls()
    ::f_INACTIVITYTIMEOUT := 360000000
    ::f_CUSTOMERTIMEOUT := 360000000
    ::f_CUSTOMERMAXSESSIONTIME := 360000000
    ::f_MAXSESSIONTIME := 360000000
    ::f_INSTALLER := BasicUserRole():jinit_BasicUserRole_4( e"Installer", 16, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_ADMINISTRATOR := BasicUserRole():jinit_BasicUserRole_4( e"Administrator", 0, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_CUSTOMER := BasicUserRole():jinit_BasicUserRole_5( e"CustomerUser", e"Customer User", 1, Self:f_CUSTOMERTIMEOUT, Self:f_CUSTOMERMAXSESSIONTIME )
    ::f_SUBSCRIBERCUSTOMER := BasicUserRole():jinit_BasicUserRole_5( e"SubscriberUser", e"Subscriber User", 2, Self:f_CUSTOMERTIMEOUT, Self:f_CUSTOMERMAXSESSIONTIME )
    ::f_WHOLESALECUSTOMER := BasicUserRole():jinit_BasicUserRole_5( e"WholesaleUser", e"Wholesale User", 3, Self:f_CUSTOMERTIMEOUT, Self:f_CUSTOMERMAXSESSIONTIME )
    ::f_STOREMANAGER := BasicUserRole():jinit_BasicUserRole_5( e"StoreManager", e"Store Manager", 4, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_PRODUCTMANAGER := BasicUserRole():jinit_BasicUserRole_5( e"ProductManager", e"Product Manager", 5, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_CUSTOMERMANAGER := BasicUserRole():jinit_BasicUserRole_5( e"UserManager", e"User Manager", 6, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_PAYMENTMANAGER := BasicUserRole():jinit_BasicUserRole_5( e"PaymentManager", e"Payment Manager", 7, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_ORDERMANAGER := BasicUserRole():jinit_BasicUserRole_5( e"OrderManager", e"Order Manager", 8, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_WEBMANAGER := BasicUserRole():jinit_BasicUserRole_5( e"WebManager", e"Web Manager", 9, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_REVIEWER := BasicUserRole():jinit_BasicUserRole_4( e"Reviewer", 10, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_SHIPPING := BasicUserRole():jinit_BasicUserRole_4( e"Shipping", 11, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_ADJUSTER := BasicUserRole():jinit_BasicUserRole_4( e"Adjuster", 12, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_WORKFLOWEDITOR := BasicUserRole():jinit_BasicUserRole_5( e"WorkFlowEditor", e"WorkFlow Editor", 13, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_WIZARD := BasicUserRole():jinit_BasicUserRole_5( e"WizardUser", e"Wizard User", 14, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
    ::f_VIEWEDITOR := BasicUserRole():jinit_BasicUserRole_5( e"ViewEditor", e"View Editor", 15, Self:f_MAXSESSIONTIME, Self:f_INACTIVITYTIMEOUT )
   RETURN Self

METHOD jinit_BasicUserRoleFactory_0() CLASS BasicUserRoleFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicUserRoleFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicUserRoleFactory_jstatics
        RETURN BasicUserRoleFactory_jcls():f_instance



