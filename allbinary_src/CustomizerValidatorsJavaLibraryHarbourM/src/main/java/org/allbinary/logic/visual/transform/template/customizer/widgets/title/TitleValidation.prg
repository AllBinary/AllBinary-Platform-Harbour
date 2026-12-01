// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.widgets.title
#include "hbclass.ch"

CREATE CLASS TitleValidation INHERIT TitleView
   VAR f_logUtil
   METHOD initFields_TitleValidation()
   METHOD jifaces()
   METHOD jinit_TitleValidation_0()
   METHOD jinit_TitleValidation_1_Node(l_node)
   METHOD jinit_TitleValidation_1_HashMap(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD jinit_TitleValidation_1(a1)
ENDCLASS

CREATE CLASS TitleValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TitleValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleValidation_jstatics
   RETURN Self

METHOD initFields_TitleValidation() CLASS TitleValidation
   TitleValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TitleValidation
   RETURN " ValidationInterface " + ::TitleView:jifaces()

    
METHOD jinit_TitleValidation_0() CLASS TitleValidation
        ::TitleView:jinit_TitleView_0(  )
        ::initFields_TitleValidation()
   RETURN Self

    
METHOD jinit_TitleValidation_1_Node(l_node) CLASS TitleValidation
        ::TitleView:jinit_TitleView_1( l_node )
        ::initFields_TitleValidation()
   RETURN Self

    
METHOD jinit_TitleValidation_1_HashMap(l_hashMap) CLASS TitleValidation
        ::TitleView:jinit_TitleView_1( l_hashMap )
        ::initFields_TitleValidation()
   RETURN Self

    
METHOD isValid_0() CLASS TitleValidation
   LOCAL l_valid, jvrv, jvx := "", jvcN69628, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"TitleValidation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_valid := .T.
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( ::getTitle_0(), 1, TitleData_jcls():getInstance_0():f_MAXLEN ) )
                l_valid := .F.
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"TitleValidation: " + JR_Str( l_valid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69628
            IF ValType( jvcN69628 ) != "C"
                jvcN69628 := JR_Caught( jvcN69628 )
                IF JR_InstanceOf( jvcN69628, "Exception" )
                l_e := jvcN69628
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69628 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS TitleValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70254, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Title is not valid." )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70254
            IF ValType( jvcN70254 ) != "C"
                jvcN70254 := JR_Caught( jvcN70254 )
                IF JR_InstanceOf( jvcN70254, "Exception" )
                l_e := jvcN70254
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN70254 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS TitleValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS TitleValidation
        RETURN NIL


METHOD jinit_TitleValidation_1(a1) CLASS TitleValidation
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_TitleValidation_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_TitleValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_TitleValidation_1_Node(a1)


