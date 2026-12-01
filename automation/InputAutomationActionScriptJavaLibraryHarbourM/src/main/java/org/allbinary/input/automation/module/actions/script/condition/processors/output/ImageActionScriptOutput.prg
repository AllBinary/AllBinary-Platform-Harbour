// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS ImageActionScriptOutput INHERIT BasicProfileActionScriptOutput
   VAR f_logUtil
   VAR f_saved INIT .F.
   VAR f_display INIT .F.
   VAR f_imageTypes
   VAR f_actionScriptOutputJPanel
   METHOD initFields_ImageActionScriptOutput()
   METHOD jifaces()
   METHOD jinit_ImageActionScriptOutput_1(l_node)
   METHOD jinit_ImageActionScriptOutput_0()
   METHOD getActionScriptOutputJPanel_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD process_1(l_frame)
   METHOD showDialog_0()
   METHOD isSaved_0()
   METHOD setSaved_1(l_saved)
   METHOD isDisplay_0()
   METHOD setDisplay_1(l_display)
   METHOD future_toString_0()
   METHOD log_0()
   METHOD getImageTypes_0()
   METHOD setImageTypes_1(l_imageTypes)
ENDCLASS

CREATE CLASS ImageActionScriptOutput_jstatics
   VAR f_NAME INIT e"Captures"
   METHOD jclinit()
ENDCLASS

FUNCTION ImageActionScriptOutput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageActionScriptOutput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageActionScriptOutput_jstatics
   RETURN Self

METHOD initFields_ImageActionScriptOutput() CLASS ImageActionScriptOutput
   ImageActionScriptOutput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_saved := .F.
    ::f_display := .F.
   RETURN Self

METHOD jifaces() CLASS ImageActionScriptOutput
   RETURN " ImageActionScriptOutputInterface " + ::BasicProfileActionScriptOutput:jifaces()

    
METHOD jinit_ImageActionScriptOutput_1(l_node) CLASS ImageActionScriptOutput
   LOCAL l_actionNode, l_nodeList, l_index, jvforN70463, l_childNode, l_booleanString
        ::BasicProfileActionScriptOutput:jinit_BasicProfileActionScriptOutput_2( ImageActionScriptOutput_jcls():f_NAME, l_node )
        ::initFields_ImageActionScriptOutput()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        l_actionNode := DomSearchHelper_jcls():getNode_2( ImageActionScriptOutputData_jcls():f_NAME, l_node:getChildNodes_0() )
        IF ( l_actionNode != NIL )
            l_nodeList := l_actionNode:getChildNodes_0()
            l_index := 0
            jvforN70463 := .T.
            DO WHILE IIF( jvforN70463, ( jvforN70463 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_childNode := l_nodeList:item_1( l_index )
                IF ( l_childNode:getNodeName_0():compareTo_1( ImageActionScriptOutputData_jcls():f_SAVE ) == 0 )
                    l_booleanString := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::setSaved_1( l_booleanString:booleanValue_0() )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( ImageActionScriptOutputData_jcls():f_DISPLAY ) == 0 )
                    l_booleanString := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::setSaved_1( l_booleanString:booleanValue_0() )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( ImageActionScriptOutputData_jcls():f_TYPES ) == 0 )
                    ::setImageTypes_1( ImageTypes():jinit_ImageTypes_1( l_childNode ) )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Action Script Output Unknown Node" ) ) )
                ENDIF
            ENDDO
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Action Script Output Node Null" ) ) )
        ENDIF
        ::setAllowsChildren_1( .F. )
        Self:f_actionScriptOutputJPanel := ImageActionScriptOutputJPanel():jinit_ImageActionScriptOutputJPanel_1( Self )
   RETURN Self

    
METHOD jinit_ImageActionScriptOutput_0() CLASS ImageActionScriptOutput
        ::BasicProfileActionScriptOutput:jinit_BasicProfileActionScriptOutput_1( ImageActionScriptOutput_jcls():f_NAME )
        ::initFields_ImageActionScriptOutput()
        ::setImageTypes_1( ImageTypes():jinit_ImageTypes_0() )
        ::setAllowsChildren_1( .F. )
        Self:f_actionScriptOutputJPanel := ImageActionScriptOutputJPanel():jinit_ImageActionScriptOutputJPanel_1( Self )
   RETURN Self

    
METHOD getActionScriptOutputJPanel_0() CLASS ImageActionScriptOutput
        RETURN Self:f_actionScriptOutputJPanel

    
METHOD toHashMap_0() CLASS ImageActionScriptOutput
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( ImageActionScriptOutputData_jcls():f_DISPLAY, Boolean_jcls():toString_1( ::isDisplay_0() ) )
        l_hashMap:put_2( ImageActionScriptOutputData_jcls():f_SAVE, Boolean_jcls():toString_1( ::isSaved_0() ) )
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS ImageActionScriptOutput
   LOCAL l_node, l_newNode
        l_node := ::BasicProfileActionScriptOutput:toXmlNode_1( l_document )
        l_newNode := ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, ImageActionScriptOutputData_jcls():f_NAME, ::toHashMap_0() )
        l_newNode:appendChild_1( ::getImageTypes_0():toXmlNode_1( l_document ) )
        l_node:appendChild_1( l_newNode )
        RETURN l_node

    
METHOD process_1(l_frame) CLASS ImageActionScriptOutput
        ImageActionScriptOutputProcessor_jcls():process_2( Self, l_frame )
    RETURN NIL

    
METHOD showDialog_0() CLASS ImageActionScriptOutput
        Self:f_actionScriptOutputJPanel:getCapturedImageActionJDialog_0():setVisible_1( .T. )
    RETURN NIL

    
METHOD isSaved_0() CLASS ImageActionScriptOutput
        RETURN Self:f_saved

    
METHOD setSaved_1(l_saved) CLASS ImageActionScriptOutput
        Self:f_saved := l_saved
    RETURN NIL

    
METHOD isDisplay_0() CLASS ImageActionScriptOutput
        RETURN Self:f_display

    
METHOD setDisplay_1(l_display) CLASS ImageActionScriptOutput
        Self:f_display := l_display
    RETURN NIL

    
METHOD future_toString_0() CLASS ImageActionScriptOutput
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e" Is Save: " )
        l_stringBuffer:appendboolean_1( ::isSaved_0() )
        l_stringBuffer:append_1( e" Is Display: " )
        l_stringBuffer:appendboolean_1( ::isDisplay_0() )
        l_stringBuffer:append_1( e" " )
        l_stringBuffer:append_1( ::getImageTypes_0():toString_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD log_0() CLASS ImageActionScriptOutput
        Self:f_logUtil:putF_3( ::future_toString_0(), Self, e"log" )
    RETURN NIL

    
METHOD getImageTypes_0() CLASS ImageActionScriptOutput
        RETURN Self:f_imageTypes

    
METHOD setImageTypes_1(l_imageTypes) CLASS ImageActionScriptOutput
        Self:f_imageTypes := l_imageTypes
    RETURN NIL



