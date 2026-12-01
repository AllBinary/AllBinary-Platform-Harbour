// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS UserRoleFactory INHERIT JObject
   VAR f_basicUserRoleFactory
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
   METHOD initFields_UserRoleFactory()
   METHOD jinit_UserRoleFactory_0()
ENDCLASS

CREATE CLASS UserRoleFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UserRoleFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserRoleFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserRoleFactory_jstatics
    ::f_instance := UserRoleFactory():jinit_UserRoleFactory_0()
   RETURN Self

METHOD initFields_UserRoleFactory() CLASS UserRoleFactory
   UserRoleFactory_jcls()
    ::f_basicUserRoleFactory := BasicUserRoleFactory_jcls():getInstance_0()
    ::f_INSTALLER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_INSTALLER, NIL )
    ::f_ADMINISTRATOR := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_ADMINISTRATOR, AdminUserFactory():jinit_AdminUserFactory_0() )
    ::f_CUSTOMER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_CUSTOMER, UserFactory():jinit_UserFactory_0() )
    ::f_SUBSCRIBERCUSTOMER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_SUBSCRIBERCUSTOMER, SubscriberUserFactory():jinit_SubscriberUserFactory_0() )
    ::f_WHOLESALECUSTOMER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_WHOLESALECUSTOMER, WholesaleUserFactory():jinit_WholesaleUserFactory_0() )
    ::f_STOREMANAGER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_STOREMANAGER, StoreAdminUserFactory():jinit_StoreAdminUserFactory_0() )
    ::f_PRODUCTMANAGER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_PRODUCTMANAGER, ProductStoreAdminUserFactory():jinit_ProductStoreAdminUserFactory_0() )
    ::f_CUSTOMERMANAGER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_CUSTOMERMANAGER, CustomerStoreAdminUserFactory():jinit_CustomerStoreAdminUserFactory_0() )
    ::f_PAYMENTMANAGER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_PAYMENTMANAGER, PaymentStoreAdminUserFactory():jinit_PaymentStoreAdminUserFactory_0() )
    ::f_ORDERMANAGER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_ORDERMANAGER, OrderStoreAdminUserFactory():jinit_OrderStoreAdminUserFactory_0() )
    ::f_WEBMANAGER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_WEBMANAGER, WebStoreAdminUserFactory():jinit_WebStoreAdminUserFactory_0() )
    ::f_REVIEWER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_REVIEWER, ReviewOrderStoreAdminUserFactory():jinit_ReviewOrderStoreAdminUserFactory_0() )
    ::f_SHIPPING := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_SHIPPING, ShipOrderStoreAdminUserFactory():jinit_ShipOrderStoreAdminUserFactory_0() )
    ::f_ADJUSTER := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_ADJUSTER, AdjustOrderStoreAdminUserFactory():jinit_AdjustOrderStoreAdminUserFactory_0() )
    ::f_WORKFLOWEDITOR := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_WORKFLOWEDITOR, WorkflowEditorWebStoreAdminUserFactory():jinit_WorkflowEditorWebStoreAdmi_7eb3589d04() )
    ::f_WIZARD := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_WIZARD, WizardWebStoreAdminUserFactory():jinit_WizardWebStoreAdminUserFactory_0() )
    ::f_VIEWEDITOR := UserRoleB():jinit_UserRoleB_2( Self:f_basicUserRoleFactory:f_VIEWEDITOR, ViewEditorWebStoreAdminUserFactory():jinit_ViewEditorWebStoreAdminUserFactory_0() )
   RETURN Self

METHOD jinit_UserRoleFactory_0() CLASS UserRoleFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UserRoleFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS UserRoleFactory_jstatics
        RETURN UserRoleFactory_jcls():f_instance



