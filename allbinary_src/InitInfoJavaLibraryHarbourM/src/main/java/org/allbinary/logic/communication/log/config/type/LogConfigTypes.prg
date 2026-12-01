// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include "hbclass.ch"

CREATE CLASS LogConfigTypes INHERIT JObject
   METHOD initFields_LogConfigTypes()
   METHOD jinit_LogConfigTypes_0()
ENDCLASS

CREATE CLASS LogConfigTypes_jstatics
   VAR f_JSP_ERROR_NO_FUNCTION INIT e"in JSP Not In Function"
   VAR f_LOGGING
   METHOD jclinit()
   METHOD init_0()
   METHOD getInstance_1(l_node)
ENDCLASS

FUNCTION LogConfigTypes_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfigTypes_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfigTypes_jstatics
    ::f_LOGGING := BasicArrayListD():jinit_BasicArrayListD_0()
        LogConfigTypes_jcls():init_0()
   RETURN Self

METHOD initFields_LogConfigTypes() CLASS LogConfigTypes
   LogConfigTypes_jcls()
   RETURN Self

    
    
METHOD jinit_LogConfigTypes_0() CLASS LogConfigTypes
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigTypes()
   RETURN Self

    
METHOD init_0() CLASS LogConfigTypes_jstatics
   LOCAL l_loggingInitInfo, l_logConfigTypeVector, jvcN68333, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            PreLogUtil_jcls():put_3( e"Initialize LogconfigTypes", e"LogConfigTypes", e"init()" )
            LogConfigTypeFactory_jcls():getInstance_0()
            l_loggingInitInfo := LoggingInitInfo():jinit_LoggingInitInfo_0()
            l_logConfigTypeVector := l_loggingInitInfo:getTypeList_0()
            PreLogUtil_jcls():put_3( ( e"Number Of Log Configs: " + JR_Str( l_loggingInitInfo:getNumberOfLogConfigs_0() ) ), e"LogConfigTypes", e"init()" )
            PreLogUtil_jcls():put_3( ( e"Number Of Log Config Type Names: " + JR_Str( l_logConfigTypeVector:size_0() ) ), e"LogConfigTypes", e"init()" )
            LogConfigTypes_jcls():f_LOGGING:addAllList_1( l_logConfigTypeVector )
            LogConfigTypes_jcls():f_LOGGING:add_1( LogConfigTypeFactory_jcls():getInstance_0():f_NETBEANS_MODULE )
        RECOVER USING jvcN68333
            IF ValType( jvcN68333 ) != "C"
                jvcN68333 := JR_Caught( jvcN68333 )
                IF JR_InstanceOf( jvcN68333, "Exception" )
                l_e := jvcN68333
            PreLogUtil_jcls():putSE_4( e"Unable to initialize LogConfigTypes", e"LogConfigTypes", e"init()", l_e )
                ELSE
                    Break( jvcN68333 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getInstance_1(l_node) CLASS LogConfigTypes_jstatics
   LOCAL l_nameValueNode, l_name, l_descriptionValueNode, l_description, l_availableLogConfigTypes, l_size, l_logConfigType, l_index, jvforN69275
        l_nameValueNode := DomSearchHelper_jcls():getNode_2( LogConfigTypeData_jcls():getInstance_0():f_NAME, l_node:getChildNodes_0() )
        l_name := DomNodeHelper_jcls():getTextNodeValue_1( l_nameValueNode )
        l_descriptionValueNode := DomSearchHelper_jcls():getNodeNoThrow_2( LogConfigTypeData_jcls():getInstance_0():f_DESCRIPTION, l_node:getChildNodes_0() )
        IF ( l_descriptionValueNode != NIL )
            l_description := DomNodeHelper_jcls():getTextNodeValue_1( l_descriptionValueNode )
        ENDIF
        l_availableLogConfigTypes := LogConfigType_jcls():f_availableLogConfigTypes
        l_size := l_availableLogConfigTypes:size_0()
        l_logConfigType := NIL
        l_index := 0
        jvforN69275 := .T.
        DO WHILE IIF( jvforN69275, ( jvforN69275 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_logConfigType := l_availableLogConfigTypes:get_1( l_index )
            IF ( l_logConfigType:getName_0():compareTo_1( l_name ) == 0 )
                RETURN l_logConfigType
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such LogConfigType: " + l_name ) ) ) )



