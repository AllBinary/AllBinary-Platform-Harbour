// Generated Code Do Not Modify
// package org.allbinary.logic.communication.ftp.configuration
#include "hbclass.ch"

CREATE CLASS FtpConfigurationView INHERIT JObject
   VAR f_ftpConfigurationInterface
   METHOD initFields_FtpConfigurationView()
   METHOD jifaces()
   METHOD jinit_FtpConfigurationView_1_Node(l_node)
   MESSAGE jinit_FtpConfigurationView_1_Ftp_736947addb METHOD jm1(l_ftpConfigurationInterface)
   METHOD toXmlNode_1(l_document)
   METHOD getFtpConfigurationInterface_0()
   METHOD setFtpConfigurationInterface_1(l_ftpConfigurationInterface)
   METHOD jinit_FtpConfigurationView_1(a1)
ENDCLASS

CREATE CLASS FtpConfigurationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FtpConfigurationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FtpConfigurationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FtpConfigurationView_jstatics
   RETURN Self

METHOD initFields_FtpConfigurationView() CLASS FtpConfigurationView
   FtpConfigurationView_jcls()
   RETURN Self

METHOD jifaces() CLASS FtpConfigurationView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_FtpConfigurationView_1_Node(l_node) CLASS FtpConfigurationView
   LOCAL l_chileNodeList, l_server, l_userName, l_password, l_path
   ::JObject:jinit_JObject_0()
   ::initFields_FtpConfigurationView()
        ::setFtpConfigurationInterface_1( FtpConfiguration():jinit_FtpConfiguration_0() )
        l_chileNodeList := l_node:getChildNodes_0()
        l_server := DomNodeHelper_jcls():getTextNodeValue_2( FtpConfigurationData_jcls():f_SERVER, l_chileNodeList )
        ::getFtpConfigurationInterface_0():setServer_1( l_server )
        l_userName := DomNodeHelper_jcls():getTextNodeValue_2( FtpConfigurationData_jcls():f_USERNAME, l_chileNodeList )
        ::getFtpConfigurationInterface_0():setUserName_1( l_userName )
        l_password := DomNodeHelper_jcls():getTextNodeValue_2( FtpConfigurationData_jcls():f_PASSWORD, l_chileNodeList )
        ::getFtpConfigurationInterface_0():setPassword_1( l_password )
        l_path := DomNodeHelper_jcls():getTextNodeValue_2( FtpConfigurationData_jcls():f_PATH, l_chileNodeList )
        ::getFtpConfigurationInterface_0():setPath_1( l_path )
   RETURN Self

    
METHOD jm1(l_ftpConfigurationInterface) CLASS FtpConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_FtpConfigurationView()
        ::setFtpConfigurationInterface_1( l_ftpConfigurationInterface )
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS FtpConfigurationView
   LOCAL l_ftpConfigurationMapping, l_hashMap, l_node
        l_ftpConfigurationMapping := FtpConfigurationMapping():jinit_FtpConfigurationMapping_1( ::getFtpConfigurationInterface_0() )
        l_hashMap := l_ftpConfigurationMapping:toHashMap_0()
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, FtpConfigurationData_jcls():f_NAME, l_hashMap )
        RETURN l_node

    
METHOD getFtpConfigurationInterface_0() CLASS FtpConfigurationView
        RETURN Self:f_ftpConfigurationInterface

    
METHOD setFtpConfigurationInterface_1(l_ftpConfigurationInterface) CLASS FtpConfigurationView
        Self:f_ftpConfigurationInterface := l_ftpConfigurationInterface
    RETURN NIL


METHOD jinit_FtpConfigurationView_1(a1) CLASS FtpConfigurationView
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_FtpConfigurationView_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "FtpConfigurationInterface")
        RETURN ::jinit_FtpConfigurationView_1_Ftp_736947addb(a1)
    ENDIF
    RETURN ::jinit_FtpConfigurationView_1_Node(a1)


