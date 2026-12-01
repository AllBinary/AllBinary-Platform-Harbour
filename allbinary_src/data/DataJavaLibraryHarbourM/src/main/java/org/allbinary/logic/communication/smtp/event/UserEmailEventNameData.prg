// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventNameData INHERIT JObject
   VAR f_eventNameId INIT 0
   VAR f_eventHandlerName
   METHOD initFields_UserEmailEventNameData()
   METHOD jinit_UserEmailEventNameData_1(l_eventHandlerName)
   METHOD initNextId_0()
   METHOD isEvent_1(l_userEmailEventNameString)
   METHOD toString_0()
ENDCLASS

CREATE CLASS UserEmailEventNameData_jstatics
   VAR f_userNameEvenNameHashMap
   VAR f_nextId INIT 0
   VAR f_INSTALLER
   VAR f_EXCEPTION
   VAR f_LOGGEDEXCEPTION
   VAR f_ERROR
   VAR f_OUTOFMEMORY
   VAR f_ADMINGENERATINGSTATICPAGES
   VAR f_STOREERROROCCURRED
   VAR f_STOREOUTOFMEMORY
   VAR f_STORECREATED
   VAR f_STOREOPENED
   VAR f_STORECLOSED
   VAR f_STOREGENERATINGSTATICPAGES
   VAR f_PRODUCTISOUT
   VAR f_PRODUCTISAVAILABLE
   VAR f_PRODUCTISOLD
   VAR f_PRODUCTISONSALE
   VAR f_PRODUCTSALEISOVER
   VAR f_ORDERPREPROCESSING
   VAR f_ORDERPROCESSING
   VAR f_ORDERCANCELLED
   VAR f_ORDERPARTIALLYSHIPPED
   VAR f_ORDERSHIPPED
   VAR f_QUOTEREQUEST
   VAR f_NEWPASSWORD
   METHOD jclinit()
   METHOD getInstance_1(l_userEmailEventNameString)
ENDCLASS

FUNCTION UserEmailEventNameData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventNameData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventNameData_jstatics
    ::f_userNameEvenNameHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
    ::f_INSTALLER := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Installer" )
    ::f_EXCEPTION := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Exception" )
    ::f_LOGGEDEXCEPTION := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Logged Exception" )
    ::f_ERROR := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Error" )
    ::f_OUTOFMEMORY := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Out Of Memory Error" )
    ::f_ADMINGENERATINGSTATICPAGES := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Admin Generating Static Pages" )
    ::f_STOREERROROCCURRED := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Store Error Occurred" )
    ::f_STOREOUTOFMEMORY := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Store Out Of Memory Error" )
    ::f_STORECREATED := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Store Created" )
    ::f_STOREOPENED := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Store Opened" )
    ::f_STORECLOSED := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Store Closed" )
    ::f_STOREGENERATINGSTATICPAGES := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Store Generating Static Pages" )
    ::f_PRODUCTISOUT := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Product Is Out" )
    ::f_PRODUCTISAVAILABLE := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Product Is Available" )
    ::f_PRODUCTISOLD := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Product Is Old" )
    ::f_PRODUCTISONSALE := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Product Is On Sale" )
    ::f_PRODUCTSALEISOVER := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Product Sale Is Over" )
    ::f_ORDERPREPROCESSING := UserEmailEventNameData():jinit_UserEmailEventNameData_1( OrderHistoryData_jcls():f_PREPROCESSING )
    ::f_ORDERPROCESSING := UserEmailEventNameData():jinit_UserEmailEventNameData_1( OrderHistoryData_jcls():f_PROCESSING )
    ::f_ORDERCANCELLED := UserEmailEventNameData():jinit_UserEmailEventNameData_1( OrderHistoryData_jcls():f_CANCELLED )
    ::f_ORDERPARTIALLYSHIPPED := UserEmailEventNameData():jinit_UserEmailEventNameData_1( OrderHistoryData_jcls():f_PARTIALLYSHIPPED )
    ::f_ORDERSHIPPED := UserEmailEventNameData():jinit_UserEmailEventNameData_1( OrderHistoryData_jcls():f_SHIPPED )
    ::f_QUOTEREQUEST := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"Quote Request" )
    ::f_NEWPASSWORD := UserEmailEventNameData():jinit_UserEmailEventNameData_1( e"New Password" )
   RETURN Self

METHOD initFields_UserEmailEventNameData() CLASS UserEmailEventNameData
   UserEmailEventNameData_jcls()
   RETURN Self

    
METHOD jinit_UserEmailEventNameData_1(l_eventHandlerName) CLASS UserEmailEventNameData
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventNameData()
        Self:f_eventHandlerName := l_eventHandlerName
        ::initNextId_0()
        UserEmailEventNameData_jcls():f_userNameEvenNameHashMap:put_2( Self:f_eventHandlerName, Self )
   RETURN Self

    
METHOD initNextId_0() CLASS UserEmailEventNameData
        Self:f_eventNameId := UserEmailEventNameData_jcls():f_nextId
        UserEmailEventNameData_jcls():f_nextId++
    RETURN NIL

    
METHOD isEvent_1(l_userEmailEventNameString) CLASS UserEmailEventNameData
        RETURN UserEmailEventNameData_jcls():f_userNameEvenNameHashMap:containsKey_1( l_userEmailEventNameString )

    
METHOD getInstance_1(l_userEmailEventNameString) CLASS UserEmailEventNameData_jstatics
   LOCAL l_userEmailEventNameData
        l_userEmailEventNameData := UserEmailEventNameData_jcls():f_userNameEvenNameHashMap:get_1( l_userEmailEventNameString )
        IF ( l_userEmailEventNameData == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_0() ) )
        ELSE
            RETURN l_userEmailEventNameData
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS UserEmailEventNameData
        RETURN Self:f_eventHandlerName



