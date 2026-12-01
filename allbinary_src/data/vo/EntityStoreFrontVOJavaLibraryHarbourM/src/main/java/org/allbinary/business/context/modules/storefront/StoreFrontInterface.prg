// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront
#include "hbclass.ch"

CREATE CLASS StoreFrontInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_StoreFrontInterface_0()
   METHOD isNameValid_0()
   METHOD isValid_0()
   METHOD nameValidationInfo_0()
   METHOD validationInfo_0()
   METHOD getTestHtmlPath_0()
   METHOD getCurrentHostName_0()
   METHOD getCurrentHostNamePath_0()
   METHOD getCurrentHomeHostName_0()
   METHOD getCurrentHomeHostNamePath_0()
   METHOD getName_0()
   METHOD getBasketName_0()
   METHOD getHomeHostName_0()
   METHOD getHomeHostNamePath_0()
   METHOD getHostName_0()
   METHOD getHostNamePath_0()
   METHOD getTestHomeHostName_0()
   METHOD getTestHomeHostNamePath_0()
   METHOD getTestHostName_0()
   METHOD getTestHostNamePath_0()
   METHOD getStaticPath_0()
   METHOD getCategoryPath_0()
   METHOD getSubStores_0()
   METHOD getTagLocation_0()
   METHOD getPackageLocation_0()
   METHOD getInventoryControl_0()
   METHOD getContextConfigurationInterface_0()
   METHOD setContextConfigurationInterface_1(l_contextConfigurationInterface)
   METHOD getFtp_0()
   METHOD getFtpPath_0()
   METHOD getFtpUserName_0()
   METHOD getFtpPassword_0()
   METHOD getTestFtp_0()
   METHOD getTestFtpPath_0()
   METHOD getTestFtpUserName_0()
   METHOD getTestFtpPassword_0()
   METHOD getTimeCreated_0()
   METHOD getLastModified_0()
   METHOD setName_1(l_value)
   METHOD setBasketName_1(l_value)
   METHOD setHomeHostName_1(l_value)
   METHOD setHomeHostNamePath_1(l_value)
   METHOD setHostName_1(l_value)
   METHOD setHostNamePath_1(l_value)
   METHOD setTestHomeHostName_1(l_value)
   METHOD setTestHomeHostNamePath_1(l_value)
   METHOD setTestHostName_1(l_value)
   METHOD setTestHostNamePath_1(l_value)
   METHOD setImagePath_1(l_value)
   METHOD setStaticPath_1(l_value)
   METHOD setCategoryPath_1(l_value)
   METHOD setPackageLocation_1(l_value)
   METHOD setInventoryControl_1(l_value)
   METHOD setFtp_1(l_value)
   METHOD setFtpPath_1(l_value)
   METHOD setFtpUserName_1(l_value)
   METHOD setFtpPassword_1(l_value)
   METHOD setTestFtp_1(l_value)
   METHOD setTestFtpPath_1(l_value)
   METHOD setTestFtpUserName_1(l_value)
   METHOD setTestFtpPassword_1(l_value)
   METHOD setTimeCreated_1(l_value)
   METHOD setLastModified_1(l_value)
   METHOD install_2(l_current, l_total)
ENDCLASS

CREATE CLASS StoreFrontInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StoreFrontInterface
   RETURN " TableMappingInterface " + ::JObject:jifaces()

METHOD jinit_StoreFrontInterface_0() CLASS StoreFrontInterface
   RETURN Self

    
METHOD isNameValid_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "isNameValid" ) )
   RETURN NIL

    
METHOD isValid_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "isValid" ) )
   RETURN NIL

    
METHOD nameValidationInfo_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "nameValidationInfo" ) )
   RETURN NIL

    
METHOD validationInfo_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "validationInfo" ) )
   RETURN NIL

    
METHOD getTestHtmlPath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTestHtmlPath" ) )
   RETURN NIL

    
METHOD getCurrentHostName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getCurrentHostName" ) )
   RETURN NIL

    
METHOD getCurrentHostNamePath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getCurrentHostNamePath" ) )
   RETURN NIL

    
METHOD getCurrentHomeHostName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getCurrentHomeHostName" ) )
   RETURN NIL

    
METHOD getCurrentHomeHostNamePath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getCurrentHomeHostNamePath" ) )
   RETURN NIL

    
METHOD getName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getBasketName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getBasketName" ) )
   RETURN NIL

    
METHOD getHomeHostName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getHomeHostName" ) )
   RETURN NIL

    
METHOD getHomeHostNamePath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getHomeHostNamePath" ) )
   RETURN NIL

    
METHOD getHostName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getHostName" ) )
   RETURN NIL

    
METHOD getHostNamePath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getHostNamePath" ) )
   RETURN NIL

    
METHOD getTestHomeHostName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTestHomeHostName" ) )
   RETURN NIL

    
METHOD getTestHomeHostNamePath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTestHomeHostNamePath" ) )
   RETURN NIL

    
METHOD getTestHostName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTestHostName" ) )
   RETURN NIL

    
METHOD getTestHostNamePath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTestHostNamePath" ) )
   RETURN NIL

    
METHOD getStaticPath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getStaticPath" ) )
   RETURN NIL

    
METHOD getCategoryPath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getCategoryPath" ) )
   RETURN NIL

    
METHOD getSubStores_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getSubStores" ) )
   RETURN NIL

    
METHOD getTagLocation_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTagLocation" ) )
   RETURN NIL

    
METHOD getPackageLocation_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getPackageLocation" ) )
   RETURN NIL

    
METHOD getInventoryControl_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getInventoryControl" ) )
   RETURN NIL

    
METHOD getContextConfigurationInterface_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getContextConfigurationInterface" ) )
   RETURN NIL

    
METHOD setContextConfigurationInterface_1(l_contextConfigurationInterface) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setContextConfigurationInterface" ) )
   RETURN NIL

    
METHOD getFtp_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getFtp" ) )
   RETURN NIL

    
METHOD getFtpPath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getFtpPath" ) )
   RETURN NIL

    
METHOD getFtpUserName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getFtpUserName" ) )
   RETURN NIL

    
METHOD getFtpPassword_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getFtpPassword" ) )
   RETURN NIL

    
METHOD getTestFtp_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTestFtp" ) )
   RETURN NIL

    
METHOD getTestFtpPath_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTestFtpPath" ) )
   RETURN NIL

    
METHOD getTestFtpUserName_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTestFtpUserName" ) )
   RETURN NIL

    
METHOD getTestFtpPassword_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTestFtpPassword" ) )
   RETURN NIL

    
METHOD getTimeCreated_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getTimeCreated" ) )
   RETURN NIL

    
METHOD getLastModified_0() CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "getLastModified" ) )
   RETURN NIL

    
METHOD setName_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setName" ) )
   RETURN NIL

    
METHOD setBasketName_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setBasketName" ) )
   RETURN NIL

    
METHOD setHomeHostName_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setHomeHostName" ) )
   RETURN NIL

    
METHOD setHomeHostNamePath_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setHomeHostNamePath" ) )
   RETURN NIL

    
METHOD setHostName_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setHostName" ) )
   RETURN NIL

    
METHOD setHostNamePath_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setHostNamePath" ) )
   RETURN NIL

    
METHOD setTestHomeHostName_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setTestHomeHostName" ) )
   RETURN NIL

    
METHOD setTestHomeHostNamePath_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setTestHomeHostNamePath" ) )
   RETURN NIL

    
METHOD setTestHostName_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setTestHostName" ) )
   RETURN NIL

    
METHOD setTestHostNamePath_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setTestHostNamePath" ) )
   RETURN NIL

    
METHOD setImagePath_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setImagePath" ) )
   RETURN NIL

    
METHOD setStaticPath_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setStaticPath" ) )
   RETURN NIL

    
METHOD setCategoryPath_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setCategoryPath" ) )
   RETURN NIL

    
METHOD setPackageLocation_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setPackageLocation" ) )
   RETURN NIL

    
METHOD setInventoryControl_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setInventoryControl" ) )
   RETURN NIL

    
METHOD setFtp_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setFtp" ) )
   RETURN NIL

    
METHOD setFtpPath_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setFtpPath" ) )
   RETURN NIL

    
METHOD setFtpUserName_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setFtpUserName" ) )
   RETURN NIL

    
METHOD setFtpPassword_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setFtpPassword" ) )
   RETURN NIL

    
METHOD setTestFtp_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setTestFtp" ) )
   RETURN NIL

    
METHOD setTestFtpPath_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setTestFtpPath" ) )
   RETURN NIL

    
METHOD setTestFtpUserName_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setTestFtpUserName" ) )
   RETURN NIL

    
METHOD setTestFtpPassword_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setTestFtpPassword" ) )
   RETURN NIL

    
METHOD setTimeCreated_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setTimeCreated" ) )
   RETURN NIL

    
METHOD setLastModified_1(l_value) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "setLastModified" ) )
   RETURN NIL

    
METHOD install_2(l_current, l_total) CLASS StoreFrontInterface
   Break( JR_AbstractMethod( "install" ) )
   RETURN NIL



