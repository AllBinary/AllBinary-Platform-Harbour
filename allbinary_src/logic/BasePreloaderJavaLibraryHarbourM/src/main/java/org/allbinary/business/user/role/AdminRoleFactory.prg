// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS AdminRoleFactory INHERIT JObject
   VAR f_adminRoles
   VAR f_storeAdminRoles
   VAR f_storeManagementRoles
   VAR f_productManagementRoles
   VAR f_reviewManagementRoles
   VAR f_customerManagementRoles
   VAR f_workflowManagementRoles
   VAR f_orderManagementRoles
   VAR f_adjusterManagementRoles
   VAR f_shippingManagementRoles
   VAR f_webManagementRoles
   METHOD initFields_AdminRoleFactory()
   METHOD jinit_AdminRoleFactory_0()
   METHOD getProductManagementRoles_0()
   METHOD getAdminRoles_0()
   METHOD getStoreAdminRoles_0()
   METHOD getStoreManagementRoles_0()
   METHOD getReviewManagementRoles_0()
   METHOD getCustomerManagementRoles_0()
   METHOD getWorkflowManagementRoles_0()
   METHOD getWebManagementRoles_0()
   METHOD getShippingManagementRoles_0()
   METHOD getAdjusterManagementRoles_0()
   METHOD getOrderManagementRoles_0()
ENDCLASS

CREATE CLASS AdminRoleFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdminRoleFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminRoleFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminRoleFactory_jstatics
    ::f_instance := AdminRoleFactory():jinit_AdminRoleFactory_0()
   RETURN Self

METHOD initFields_AdminRoleFactory() CLASS AdminRoleFactory
   AdminRoleFactory_jcls()
    ::f_adminRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_storeAdminRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_storeManagementRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_productManagementRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_reviewManagementRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_customerManagementRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_workflowManagementRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_orderManagementRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_adjusterManagementRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_shippingManagementRoles := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_webManagementRoles := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AdminRoleFactory_jstatics
        RETURN AdminRoleFactory_jcls():f_instance

    
METHOD jinit_AdminRoleFactory_0() CLASS AdminRoleFactory
   LOCAL l_basicUserRoleFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AdminRoleFactory()
        l_basicUserRoleFactory := BasicUserRoleFactory_jcls():getInstance_0()
        Self:f_adminRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_storeAdminRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_storeAdminRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_storeManagementRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_storeManagementRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_storeManagementRoles:add_1( l_basicUserRoleFactory:f_CUSTOMERMANAGER )
        Self:f_storeManagementRoles:add_1( l_basicUserRoleFactory:f_ADJUSTER )
        Self:f_storeManagementRoles:add_1( l_basicUserRoleFactory:f_PRODUCTMANAGER )
        Self:f_storeManagementRoles:add_1( l_basicUserRoleFactory:f_REVIEWER )
        Self:f_storeManagementRoles:add_1( l_basicUserRoleFactory:f_SHIPPING )
        Self:f_productManagementRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_productManagementRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_productManagementRoles:add_1( l_basicUserRoleFactory:f_PRODUCTMANAGER )
        Self:f_reviewManagementRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_reviewManagementRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_reviewManagementRoles:add_1( l_basicUserRoleFactory:f_REVIEWER )
        Self:f_customerManagementRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_customerManagementRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_customerManagementRoles:add_1( l_basicUserRoleFactory:f_CUSTOMERMANAGER )
        Self:f_workflowManagementRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_workflowManagementRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_workflowManagementRoles:add_1( l_basicUserRoleFactory:f_WORKFLOWEDITOR )
        Self:f_orderManagementRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_orderManagementRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_adjusterManagementRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_adjusterManagementRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_adjusterManagementRoles:add_1( l_basicUserRoleFactory:f_ADJUSTER )
        Self:f_shippingManagementRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_shippingManagementRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_shippingManagementRoles:add_1( l_basicUserRoleFactory:f_SHIPPING )
        Self:f_webManagementRoles:add_1( l_basicUserRoleFactory:f_ADMINISTRATOR )
        Self:f_webManagementRoles:add_1( l_basicUserRoleFactory:f_STOREMANAGER )
        Self:f_webManagementRoles:add_1( l_basicUserRoleFactory:f_WEBMANAGER )
        Self:f_webManagementRoles:add_1( l_basicUserRoleFactory:f_WORKFLOWEDITOR )
        Self:f_webManagementRoles:add_1( l_basicUserRoleFactory:f_VIEWEDITOR )
   RETURN Self

    
METHOD getProductManagementRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_productManagementRoles

    
METHOD getAdminRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_adminRoles

    
METHOD getStoreAdminRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_storeAdminRoles

    
METHOD getStoreManagementRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_storeManagementRoles

    
METHOD getReviewManagementRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_reviewManagementRoles

    
METHOD getCustomerManagementRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_customerManagementRoles

    
METHOD getWorkflowManagementRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_workflowManagementRoles

    
METHOD getWebManagementRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_webManagementRoles

    
METHOD getShippingManagementRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_shippingManagementRoles

    
METHOD getAdjusterManagementRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_adjusterManagementRoles

    
METHOD getOrderManagementRoles_0() CLASS AdminRoleFactory
        RETURN Self:f_orderManagementRoles



