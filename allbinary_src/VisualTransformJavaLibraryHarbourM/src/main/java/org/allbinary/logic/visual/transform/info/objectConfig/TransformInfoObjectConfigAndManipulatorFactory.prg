// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigAndMani_0fbf8376fd INHERIT TransformInfoObjectConfigAndMani_54d2e52b6e
   VAR f_logUtil
   MESSAGE initFields_TransformInfoObjectCo_9b62f372a9 METHOD jm1()
   MESSAGE jinit_TransformInfoObjectConfigA_54fca628d3 METHOD jm2()
   MESSAGE getInstance_3_AbeClientInformati_b970e978be METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath)
   METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface)
   MESSAGE getInstance_3_AbeClientInformati_36e54587f3 METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_document)
   METHOD getInstance_3(a1, a2, a3)
ENDCLASS

CREATE CLASS TransformInfoObjectConfigAndMani_0fbf8376fd_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION TransformInfoObjectConfigAndMani_0fbf8376fd_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigAndMani_0fbf8376fd_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigAndMani_0fbf8376fd_jstatics
    ::f_instance := TransformInfoObjectConfigAndMani_0fbf8376fd():jinit_TransformInfoObjectConfigA_54fca628d3()
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectConfigAndMani_0fbf8376fd
   TransformInfoObjectConfigAndMani_0fbf8376fd_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm1() CLASS TransformInfoObjectConfigAndMani_0fbf8376fd_jstatics
        RETURN TransformInfoObjectConfigAndMani_0fbf8376fd_jcls():f_instance

    
METHOD jm2() CLASS TransformInfoObjectConfigAndMani_0fbf8376fd
   ::TransformInfoObjectConfigAndMani_54d2e52b6e:jinit_TransformInfoObjectConfigA_9c4a5b4a84()
   ::initFields_TransformInfoObjectCo_9b62f372a9()
   RETURN Self

    
METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath) CLASS TransformInfoObjectConfigAndMani_0fbf8376fd
   LOCAL l_data, jvrv, jvx := "", jvcN71333, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_data := CryptFileReader():jinit_CryptFileReader_2( TransformInfoObjectConfigData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( l_objectConfigFileAbPath )
            jvrv := ::getInstance_3( l_abeClientInformation, l_transformInfoInterface, DomDocumentHelper_jcls():create_1( l_data ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71333
            IF ValType( jvcN71333 ) != "C"
                jvcN71333 := JR_Caught( jvcN71333 )
                IF JR_InstanceOf( jvcN71333, "Exception" )
                l_e := jvcN71333
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Could Not Load Object Config", TransformInfoObjectConfigAndMani_0fbf8376fd_jcls():getInstance_0(), Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71333 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface) CLASS TransformInfoObjectConfigAndMani_0fbf8376fd
   LOCAL l_stringValidationUtil, jvrv, jvx := "", jvcN71801, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF ( ( l_transformInfoInterface != NIL ) .AND. ( ! l_stringValidationUtil:isEmpty_1( l_transformInfoInterface:getStoreName_0() ) ) )
                jvrv := GenericStoreTransformInfoObjectConfig():jinit_GenericStoreTransformInfoO_8472edb15a( l_abeClientInformation, l_transformInfoInterface )
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := TransformInfoObjectConfig():jinit_TransformInfoObjectConfig_1( l_transformInfoInterface )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN71801
            IF ValType( jvcN71801 ) != "C"
                jvcN71801 := JR_Caught( jvcN71801 )
                IF JR_InstanceOf( jvcN71801, "Exception" )
                l_e := jvcN71801
            l_error := e"Failed To Get Instance: "
            IF ( l_transformInfoInterface != NIL )
                l_error := ( l_error + l_transformInfoInterface:getName_0() )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, TransformInfoObjectConfigAndMani_0fbf8376fd_jcls():getInstance_0(), ::f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71801 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_document) CLASS TransformInfoObjectConfigAndMani_0fbf8376fd
   LOCAL l_stringValidationUtil, jvrv, jvx := "", jvcN72397, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF ( ( l_transformInfoInterface != NIL ) .AND. ( ! l_stringValidationUtil:isEmpty_1( l_transformInfoInterface:getStoreName_0() ) ) )
                jvrv := GenericStoreTransformInfoObjectConfig():jinit_GenericStoreTransformInfoO_8472edb15b( l_abeClientInformation, l_transformInfoInterface, l_document )
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := TransformInfoObjectConfig():jinit_TransformInfoObjectConfig_2( l_transformInfoInterface, l_document )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN72397
            IF ValType( jvcN72397 ) != "C"
                jvcN72397 := JR_Caught( jvcN72397 )
                IF JR_InstanceOf( jvcN72397, "Exception" )
                l_e := jvcN72397
            l_error := e"Failed To Get Instance: "
            IF ( l_transformInfoInterface != NIL )
                l_error := ( l_error + l_transformInfoInterface:getName_0() )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, TransformInfoObjectConfigAndMani_0fbf8376fd_jcls():getInstance_0(), e"getInstance(document)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72397 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD getInstance_3(a1, a2, a3) CLASS TransformInfoObjectConfigAndMani_0fbf8376fd
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "TransformInfoInterface") .AND. JR_IsA(a3, "AbPath")
        RETURN ::getInstance_3_AbeClientInformati_b970e978be(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "TransformInfoInterface") .AND. JR_IsA(a3, "Document")
        RETURN ::getInstance_3_AbeClientInformati_36e54587f3(a1, a2, a3)
    ENDIF
    RETURN ::getInstance_3_AbeClientInformati_b970e978be(a1, a2, a3)


