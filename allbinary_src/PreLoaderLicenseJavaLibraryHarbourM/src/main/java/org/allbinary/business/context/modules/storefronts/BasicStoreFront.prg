// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefronts
#include "hbclass.ch"

CREATE CLASS BasicStoreFront INHERIT JObject
   VAR f_name
   VAR f_userName
   VAR f_basketName
   VAR f_homeHostName
   VAR f_homeHostNamePath
   VAR f_hostName
   VAR f_hostNamePath
   VAR f_testHomeHostName
   VAR f_testHomeHostNamePath
   VAR f_testHostName
   VAR f_testHostNamePath
   VAR f_imagePath
   VAR f_staticPath
   VAR f_categoryPath
   VAR f_inventoryControl
   VAR f_subStores
   VAR f_tagLocation
   VAR f_packageLocation
   VAR f_ftp
   VAR f_ftpPath
   VAR f_ftpUserName
   VAR f_ftpPassword
   VAR f_testFtp
   VAR f_testFtpPath
   VAR f_testFtpUserName
   VAR f_testFtpPassword
   VAR f_timeCreated
   VAR f_lastModified
   METHOD initFields_BasicStoreFront()
   METHOD jifaces()
   METHOD jinit_BasicStoreFront_0()
   METHOD jinit_BasicStoreFront_1(l_storeHashMap)
   METHOD getTestHtmlPath_0()
   METHOD getCurrentHostName_0()
   METHOD getCurrentHostNamePath_0()
   METHOD getCurrentHomeHostName_0()
   METHOD getCurrentHomeHostNamePath_0()
   METHOD getName_0()
   METHOD getUserName_0()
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
   METHOD getInventoryControl_0()
   METHOD getSubStores_0()
   METHOD getTagLocation_0()
   METHOD getPackageLocation_0()
   METHOD getFtp_0()
   METHOD getFtpUserName_0()
   METHOD getFtpPassword_0()
   METHOD getTestFtp_0()
   METHOD getTestFtpUserName_0()
   METHOD getTestFtpPassword_0()
   METHOD getFtpPath_0()
   METHOD getTestFtpPath_0()
   METHOD getTimeCreated_0()
   METHOD getLastModified_0()
ENDCLASS

CREATE CLASS BasicStoreFront_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicStoreFront_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicStoreFront_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicStoreFront_jstatics
   RETURN Self

METHOD initFields_BasicStoreFront() CLASS BasicStoreFront
   BasicStoreFront_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicStoreFront
   RETURN " BasicStoreFrontInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicStoreFront_0() CLASS BasicStoreFront
   ::JObject:jinit_JObject_0()
   ::initFields_BasicStoreFront()
   RETURN Self

    
METHOD jinit_BasicStoreFront_1(l_storeHashMap) CLASS BasicStoreFront
   LOCAL l_storeFrontData
   ::JObject:jinit_JObject_0()
   ::initFields_BasicStoreFront()
        l_storeFrontData := StoreFrontData_jcls():getInstance_0()
        Self:f_name := l_storeHashMap:get_1( l_storeFrontData:f_NAME )
        Self:f_userName := l_storeHashMap:get_1( UserData_jcls():f_USERNAME )
        Self:f_basketName := l_storeHashMap:get_1( l_storeFrontData:f_NAME )
        Self:f_homeHostName := l_storeHashMap:get_1( l_storeFrontData:f_HOMEHOSTNAME )
        Self:f_homeHostNamePath := l_storeHashMap:get_1( l_storeFrontData:f_HOMEHOSTNAMEPATH )
        Self:f_hostName := l_storeHashMap:get_1( l_storeFrontData:f_HOSTNAME )
        Self:f_hostNamePath := l_storeHashMap:get_1( l_storeFrontData:f_HOSTNAMEPATH )
        Self:f_testHomeHostName := l_storeHashMap:get_1( l_storeFrontData:f_TESTHOMEHOSTNAME )
        Self:f_testHomeHostNamePath := l_storeHashMap:get_1( l_storeFrontData:f_TESTHOMEHOSTNAMEPATH )
        Self:f_testHostName := l_storeHashMap:get_1( l_storeFrontData:f_TESTHOSTNAME )
        Self:f_testHostNamePath := l_storeHashMap:get_1( l_storeFrontData:f_TESTHOSTNAMEPATH )
        Self:f_imagePath := l_storeHashMap:get_1( l_storeFrontData:f_IMAGEPATH )
        Self:f_staticPath := l_storeHashMap:get_1( l_storeFrontData:f_STATICPATH )
        Self:f_categoryPath := l_storeHashMap:get_1( l_storeFrontData:f_CATEGORYPATH )
        Self:f_inventoryControl := l_storeHashMap:get_1( l_storeFrontData:f_INVENTORYCONTROL )
        Self:f_subStores := l_storeHashMap:get_1( l_storeFrontData:f_SUBSTORES )
        Self:f_tagLocation := l_storeHashMap:get_1( l_storeFrontData:f_TAGLOCATION )
        Self:f_packageLocation := l_storeHashMap:get_1( l_storeFrontData:f_PACKAGELOCATION )
        Self:f_ftp := l_storeHashMap:get_1( l_storeFrontData:f_FTP )
        Self:f_ftpPath := l_storeHashMap:get_1( l_storeFrontData:f_FTPPATH )
        Self:f_ftpUserName := l_storeHashMap:get_1( l_storeFrontData:f_FTPUSERNAME )
        Self:f_ftpPassword := l_storeHashMap:get_1( l_storeFrontData:f_FTPPASSWORD )
        Self:f_testFtp := l_storeHashMap:get_1( l_storeFrontData:f_TESTFTP )
        Self:f_testFtpPath := l_storeHashMap:get_1( l_storeFrontData:f_TESTFTPPATH )
        Self:f_testFtpUserName := l_storeHashMap:get_1( l_storeFrontData:f_TESTFTPUSERNAME )
        Self:f_testFtpPassword := l_storeHashMap:get_1( l_storeFrontData:f_TESTFTPPASSWORD )
        Self:f_timeCreated := l_storeHashMap:get_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        Self:f_lastModified := l_storeHashMap:get_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
   RETURN Self

    
METHOD getTestHtmlPath_0() CLASS BasicStoreFront
        RETURN ( URLGLOBALS_jcls():getTestHtmlPath_0() + ::getCurrentHostNamePath_0() )

    
METHOD getCurrentHostName_0() CLASS BasicStoreFront
   LOCAL l_location
        l_location := NIL
        IF URLGLOBALS_jcls():isTestingMode_0()
            l_location := ::getTestHostName_0()
        ELSE
            l_location := ::getHostName_0()
        ENDIF
        RETURN l_location

    
METHOD getCurrentHostNamePath_0() CLASS BasicStoreFront
   LOCAL l_location
        l_location := NIL
        IF URLGLOBALS_jcls():isTestingMode_0()
            l_location := ::getTestHostNamePath_0()
        ELSE
            l_location := ::getHostNamePath_0()
        ENDIF
        RETURN l_location

    
METHOD getCurrentHomeHostName_0() CLASS BasicStoreFront
   LOCAL l_location
        l_location := NIL
        IF URLGLOBALS_jcls():isTestingMode_0()
            l_location := ::getTestHomeHostName_0()
        ELSE
            l_location := ::getHomeHostName_0()
        ENDIF
        RETURN l_location

    
METHOD getCurrentHomeHostNamePath_0() CLASS BasicStoreFront
   LOCAL l_location
        l_location := NIL
        IF URLGLOBALS_jcls():isTestingMode_0()
            l_location := ::getTestHomeHostNamePath_0()
        ELSE
            l_location := ::getHomeHostNamePath_0()
        ENDIF
        RETURN l_location

    
METHOD getName_0() CLASS BasicStoreFront
        RETURN Self:f_name

    
METHOD getUserName_0() CLASS BasicStoreFront
        RETURN Self:f_userName

    
METHOD getBasketName_0() CLASS BasicStoreFront
        RETURN Self:f_basketName

    
METHOD getHomeHostName_0() CLASS BasicStoreFront
        RETURN Self:f_homeHostName

    
METHOD getHomeHostNamePath_0() CLASS BasicStoreFront
        RETURN Self:f_homeHostNamePath

    
METHOD getHostName_0() CLASS BasicStoreFront
        RETURN Self:f_hostName

    
METHOD getHostNamePath_0() CLASS BasicStoreFront
        RETURN Self:f_hostNamePath

    
METHOD getTestHomeHostName_0() CLASS BasicStoreFront
        RETURN Self:f_testHomeHostName

    
METHOD getTestHomeHostNamePath_0() CLASS BasicStoreFront
        RETURN Self:f_testHomeHostNamePath

    
METHOD getTestHostName_0() CLASS BasicStoreFront
        RETURN Self:f_testHostName

    
METHOD getTestHostNamePath_0() CLASS BasicStoreFront
        RETURN Self:f_testHostNamePath

    
METHOD getStaticPath_0() CLASS BasicStoreFront
        RETURN Self:f_staticPath

    
METHOD getCategoryPath_0() CLASS BasicStoreFront
        RETURN Self:f_categoryPath

    
METHOD getInventoryControl_0() CLASS BasicStoreFront
        RETURN Self:f_inventoryControl

    
METHOD getSubStores_0() CLASS BasicStoreFront
   LOCAL l_tokenizer, l_subStoreVector, jvrv, jvx := "", jvcN72340, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_tokenizer := Tokenizer():jinit_Tokenizer_1( CommonSeps_jcls():getInstance_0():f_SEMICOLON )
            l_subStoreVector := l_tokenizer:getTokensFromString_2( Self:f_subStores, BasicArrayListD():jinit_BasicArrayListD_0() )
            jvrv := l_subStoreVector
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72340
            IF ValType( jvcN72340 ) != "C"
                jvcN72340 := JR_Caught( jvcN72340 )
                IF JR_InstanceOf( jvcN72340, "Exception" )
                l_e := jvcN72340
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72340 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTagLocation_0() CLASS BasicStoreFront
        RETURN Self:f_tagLocation

    
METHOD getPackageLocation_0() CLASS BasicStoreFront
        RETURN Self:f_packageLocation

    
METHOD getFtp_0() CLASS BasicStoreFront
        RETURN Self:f_ftp

    
METHOD getFtpUserName_0() CLASS BasicStoreFront
        RETURN Self:f_ftpUserName

    
METHOD getFtpPassword_0() CLASS BasicStoreFront
        RETURN Self:f_ftpPassword

    
METHOD getTestFtp_0() CLASS BasicStoreFront
        RETURN Self:f_testFtp

    
METHOD getTestFtpUserName_0() CLASS BasicStoreFront
        RETURN Self:f_testFtpUserName

    
METHOD getTestFtpPassword_0() CLASS BasicStoreFront
        RETURN Self:f_testFtpPassword

    
METHOD getFtpPath_0() CLASS BasicStoreFront
        RETURN Self:f_ftpPath

    
METHOD getTestFtpPath_0() CLASS BasicStoreFront
        RETURN Self:f_testFtpPath

    
METHOD getTimeCreated_0() CLASS BasicStoreFront
        RETURN Self:f_timeCreated

    
METHOD getLastModified_0() CLASS BasicStoreFront
        RETURN Self:f_lastModified



