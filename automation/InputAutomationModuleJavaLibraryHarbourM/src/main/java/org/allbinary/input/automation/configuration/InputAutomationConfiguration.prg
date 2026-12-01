// Generated Code Do Not Modify
// package org.allbinary.input.automation.configuration
#include "hbclass.ch"

CREATE CLASS InputAutomationConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_installed INIT .F.
   VAR f_inputAutomationModuleConfigurationList
   MESSAGE initFields_InputAutomationConfiguration METHOD jm1()
   MESSAGE jinit_InputAutomationConfiguration_0 METHOD jm2()
   METHOD isInstalled_0()
   METHOD setInstalled_1(l_installed)
   MESSAGE getInputAutomationModuleConfigurationList_0 METHOD jm3()
   METHOD save_0()
ENDCLASS

CREATE CLASS InputAutomationConfiguration_jstatics
   VAR f_FILENAME INIT e"InputAutomationConfig.xml"
   METHOD jclinit()
   METHOD getFile_0()
ENDCLASS

FUNCTION InputAutomationConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationConfiguration_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationConfiguration
   InputAutomationConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS InputAutomationConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationConfiguration()
   RETURN Self

    
METHOD getFile_0() CLASS InputAutomationConfiguration_jstatics
        RETURN JFile():jinit_JFile_1( InputAutomationConfiguration_jcls():f_FILENAME )

    
METHOD isInstalled_0() CLASS InputAutomationConfiguration
        RETURN Self:f_installed

    
METHOD setInstalled_1(l_installed) CLASS InputAutomationConfiguration
        Self:f_installed := l_installed
        Self:f_logUtil:putF_3( ( e"Installed: " + JR_BoolString( l_installed ) ), Self, e"setIntalled" )
    RETURN NIL

    
METHOD jm3() CLASS InputAutomationConfiguration
        RETURN Self:f_inputAutomationModuleConfigurationList

    
METHOD save_0() CLASS InputAutomationConfiguration
   LOCAL l_document, l_file, l_jaxbContext, l_marshaller
        l_document := DomDocumentHelper_jcls():create_0()
        l_file := JFile():jinit_JFile_1( InputAutomationConfiguration_jcls():f_FILENAME )
        FileUtil_jcls():getInstance_0():copy_2( AbPath():jinit_AbPath_2( l_file:getAbsolutePath_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ), AbPath():jinit_AbPath_2( ( l_file:getAbsolutePath_0() + e".bak.xml" ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) )
        l_jaxbContext := JAXBContext_jcls():newInstance_1( JR_ClassOf( "InputAutomationConfiguration" ) )
        l_marshaller := l_jaxbContext:createMarshaller_0()
        l_marshaller:setProperty_2( Marshaller_jcls():f_JAXB_FORMATTED_OUTPUT, .T. )
        l_marshaller:marshal_2( Self, l_document )
        DomDocumentFileHelper_jcls():save_2( FileWrapperUtil_jcls():wrapFile_1( l_file ), l_document )
    RETURN NIL



