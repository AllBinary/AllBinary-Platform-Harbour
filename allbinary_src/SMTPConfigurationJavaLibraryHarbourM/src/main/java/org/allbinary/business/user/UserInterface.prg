// Generated Code Do Not Modify
// package org.allbinary.business.user
#include "hbclass.ch"

CREATE CLASS UserInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_UserInterface_0()
   METHOD setUserName_1(l_value)
   METHOD setPrefixName_1(l_value)
   METHOD setFirstName_1(l_value)
   METHOD setLastName_1(l_value)
   METHOD setMiddleName_1(l_value)
   METHOD setSuffixName_1(l_value)
   METHOD setCompany_1(l_value)
   METHOD setPositionAtCompany_1(l_value)
   METHOD setMainEmail_1(l_value)
   METHOD setSecondaryEmail_1(l_value)
   METHOD setHomePhone_1(l_value)
   METHOD setCellPhone_1(l_value)
   METHOD setWorkPhone_1(l_value)
   METHOD setOtherContact_1(l_value)
   METHOD setElectronicContact_1(l_value)
   METHOD setFax_1(l_value)
   METHOD setRole_1(l_aRole)
   METHOD setEncryption_1(l_value)
   METHOD setSecret_1(l_value)
   METHOD setPassword_1(l_value)
   METHOD setPermissions_1(l_value)
   METHOD enable_0()
   METHOD setEnable_1(l_enable)
   METHOD getUserName_0()
   METHOD getPrefixName_0()
   METHOD getFirstName_0()
   METHOD getLastName_0()
   METHOD getMiddleName_0()
   METHOD getSuffixName_0()
   METHOD getCompany_0()
   METHOD getPositionAtCompany_0()
   METHOD getMainEmail_0()
   METHOD getSecondaryEmail_0()
   METHOD getHomePhone_0()
   METHOD getCellPhone_0()
   METHOD getWorkPhone_0()
   METHOD getOtherContact_0()
   METHOD getElectronicContact_0()
   METHOD getFax_0()
   METHOD getRole_0()
   METHOD getEncryption_0()
   METHOD getSecret_0()
   METHOD getPassword_0()
   METHOD getPermissions_0()
   METHOD getUserConfigurationInterface_0()
   METHOD setUserConfigurationInterface_1(l_userConfigurationInterface)
   METHOD toPasswordHashMap_0()
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
   METHOD isSessionValid_0()
ENDCLASS

CREATE CLASS UserInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS UserInterface
   RETURN " TableMappingInterface ValidationInterface " + ::JObject:jifaces()

METHOD jinit_UserInterface_0() CLASS UserInterface
   RETURN Self

    
METHOD setUserName_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setUserName" ) )
   RETURN NIL

    
METHOD setPrefixName_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setPrefixName" ) )
   RETURN NIL

    
METHOD setFirstName_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setFirstName" ) )
   RETURN NIL

    
METHOD setLastName_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setLastName" ) )
   RETURN NIL

    
METHOD setMiddleName_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setMiddleName" ) )
   RETURN NIL

    
METHOD setSuffixName_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setSuffixName" ) )
   RETURN NIL

    
METHOD setCompany_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setCompany" ) )
   RETURN NIL

    
METHOD setPositionAtCompany_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setPositionAtCompany" ) )
   RETURN NIL

    
METHOD setMainEmail_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setMainEmail" ) )
   RETURN NIL

    
METHOD setSecondaryEmail_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setSecondaryEmail" ) )
   RETURN NIL

    
METHOD setHomePhone_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setHomePhone" ) )
   RETURN NIL

    
METHOD setCellPhone_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setCellPhone" ) )
   RETURN NIL

    
METHOD setWorkPhone_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setWorkPhone" ) )
   RETURN NIL

    
METHOD setOtherContact_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setOtherContact" ) )
   RETURN NIL

    
METHOD setElectronicContact_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setElectronicContact" ) )
   RETURN NIL

    
METHOD setFax_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setFax" ) )
   RETURN NIL

    
METHOD setRole_1(l_aRole) CLASS UserInterface
   Break( JR_AbstractMethod( "setRole" ) )
   RETURN NIL

    
METHOD setEncryption_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setEncryption" ) )
   RETURN NIL

    
METHOD setSecret_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setSecret" ) )
   RETURN NIL

    
METHOD setPassword_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setPassword" ) )
   RETURN NIL

    
METHOD setPermissions_1(l_value) CLASS UserInterface
   Break( JR_AbstractMethod( "setPermissions" ) )
   RETURN NIL

    
METHOD enable_0() CLASS UserInterface
   Break( JR_AbstractMethod( "enable" ) )
   RETURN NIL

    
METHOD setEnable_1(l_enable) CLASS UserInterface
   Break( JR_AbstractMethod( "setEnable" ) )
   RETURN NIL

    
METHOD getUserName_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getUserName" ) )
   RETURN NIL

    
METHOD getPrefixName_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getPrefixName" ) )
   RETURN NIL

    
METHOD getFirstName_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getFirstName" ) )
   RETURN NIL

    
METHOD getLastName_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getLastName" ) )
   RETURN NIL

    
METHOD getMiddleName_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getMiddleName" ) )
   RETURN NIL

    
METHOD getSuffixName_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getSuffixName" ) )
   RETURN NIL

    
METHOD getCompany_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getCompany" ) )
   RETURN NIL

    
METHOD getPositionAtCompany_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getPositionAtCompany" ) )
   RETURN NIL

    
METHOD getMainEmail_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getMainEmail" ) )
   RETURN NIL

    
METHOD getSecondaryEmail_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getSecondaryEmail" ) )
   RETURN NIL

    
METHOD getHomePhone_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getHomePhone" ) )
   RETURN NIL

    
METHOD getCellPhone_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getCellPhone" ) )
   RETURN NIL

    
METHOD getWorkPhone_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getWorkPhone" ) )
   RETURN NIL

    
METHOD getOtherContact_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getOtherContact" ) )
   RETURN NIL

    
METHOD getElectronicContact_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getElectronicContact" ) )
   RETURN NIL

    
METHOD getFax_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getFax" ) )
   RETURN NIL

    
METHOD getRole_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getRole" ) )
   RETURN NIL

    
METHOD getEncryption_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getEncryption" ) )
   RETURN NIL

    
METHOD getSecret_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getSecret" ) )
   RETURN NIL

    
METHOD getPassword_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getPassword" ) )
   RETURN NIL

    
METHOD getPermissions_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getPermissions" ) )
   RETURN NIL

    
METHOD getUserConfigurationInterface_0() CLASS UserInterface
   Break( JR_AbstractMethod( "getUserConfigurationInterface" ) )
   RETURN NIL

    
METHOD setUserConfigurationInterface_1(l_userConfigurationInterface) CLASS UserInterface
   Break( JR_AbstractMethod( "setUserConfigurationInterface" ) )
   RETURN NIL

    
METHOD toPasswordHashMap_0() CLASS UserInterface
   Break( JR_AbstractMethod( "toPasswordHashMap" ) )
   RETURN NIL

    
METHOD validateSession_1(l_weblisketSession) CLASS UserInterface
   Break( JR_AbstractMethod( "validateSession" ) )
   RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS UserInterface
   Break( JR_AbstractMethod( "updateSession" ) )
   RETURN NIL

    
METHOD isSessionValid_0() CLASS UserInterface
   Break( JR_AbstractMethod( "isSessionValid" ) )
   RETURN NIL



