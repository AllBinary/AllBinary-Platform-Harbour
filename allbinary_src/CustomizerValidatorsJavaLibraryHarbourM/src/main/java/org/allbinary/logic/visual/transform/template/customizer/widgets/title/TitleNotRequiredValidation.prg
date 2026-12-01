// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.widgets.title
#include "hbclass.ch"

CREATE CLASS TitleNotRequiredValidation INHERIT TitleView
   VAR f_logUtil
   MESSAGE initFields_TitleNotRequiredValidation METHOD jm1()
   METHOD jifaces()
   METHOD jinit_TitleNotRequiredValidation_0()
   MESSAGE jinit_TitleNotRequiredValidation_1_Node METHOD jm2(l_node)
   MESSAGE jinit_TitleNotRequiredValidation_1_HashMap METHOD jm3(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD jinit_TitleNotRequiredValidation_1(a1)
ENDCLASS

CREATE CLASS TitleNotRequiredValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TitleNotRequiredValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleNotRequiredValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleNotRequiredValidation_jstatics
   RETURN Self

METHOD jm1() CLASS TitleNotRequiredValidation
   TitleNotRequiredValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TitleNotRequiredValidation
   RETURN " ValidationInterface " + ::TitleView:jifaces()

    
METHOD jinit_TitleNotRequiredValidation_0() CLASS TitleNotRequiredValidation
        ::TitleView:jinit_TitleView_0(  )
        ::initFields_TitleNotRequiredValidation()
   RETURN Self

    
METHOD jm2(l_node) CLASS TitleNotRequiredValidation
        ::TitleView:jinit_TitleView_1( l_node )
        ::initFields_TitleNotRequiredValidation()
   RETURN Self

    
METHOD jm3(l_hashMap) CLASS TitleNotRequiredValidation
        ::TitleView:jinit_TitleView_1( l_hashMap )
        ::initFields_TitleNotRequiredValidation()
   RETURN Self

    
METHOD isValid_0() CLASS TitleNotRequiredValidation
   LOCAL l_valid, l_stringBuffer, jvrv, jvx := "", jvcN69628, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_valid := .T.
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidNotRequired_3( ::getTitle_0(), 0, TitleData_jcls():getInstance_0():f_MAXLEN ) )
                l_valid := .F.
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Title: " )
                l_stringBuffer:append_1( ::getTitle_0() )
                l_stringBuffer:append_1( e"End: " )
                l_stringBuffer:appendboolean_1( l_valid )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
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

    
METHOD validationInfo_0() CLASS TitleNotRequiredValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70426, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Title is not valid." )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70426
            IF ValType( jvcN70426 ) != "C"
                jvcN70426 := JR_Caught( jvcN70426 )
                IF JR_InstanceOf( jvcN70426, "Exception" )
                l_e := jvcN70426
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN70426 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS TitleNotRequiredValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS TitleNotRequiredValidation
        RETURN NIL


METHOD jinit_TitleNotRequiredValidation_1(a1) CLASS TitleNotRequiredValidation
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_TitleNotRequiredValidation_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_TitleNotRequiredValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_TitleNotRequiredValidation_1_Node(a1)


