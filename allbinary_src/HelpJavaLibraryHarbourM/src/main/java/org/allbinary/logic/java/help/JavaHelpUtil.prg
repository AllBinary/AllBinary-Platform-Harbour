// Generated Code Do Not Modify
// package org.allbinary.logic.java.help
#include "hbclass.ch"

CREATE CLASS JavaHelpUtil INHERIT JObject
   VAR f_logUtil
   VAR f_point
   VAR f_dimension
   VAR f_contextSensitiveHelpActionEvent
   VAR f_commonStrings
   METHOD initFields_JavaHelpUtil()
   METHOD jinit_JavaHelpUtil_0()
   METHOD getHelpSet_1_String(l_filePath)
   METHOD getHelpSet_1_URL(l_url)
   METHOD show_1(l_helpSet)
   METHOD getHelpSet_1(a1)
ENDCLASS

CREATE CLASS JavaHelpUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION JavaHelpUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JavaHelpUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JavaHelpUtil_jstatics
    ::f_instance := JavaHelpUtil():jinit_JavaHelpUtil_0()
   RETURN Self

METHOD initFields_JavaHelpUtil() CLASS JavaHelpUtil
   JavaHelpUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_point := Point():jinit_Point_2( 0, 0 )
    ::f_dimension := Dimension():jinit_Dimension_2( 640, 480 )
    ::f_contextSensitiveHelpActionEvent := ActionEvent():jinit_ActionEvent_3( JLabel():jinit_JLabel_0(), ActionEvent_jcls():f_ACTION_FIRST, NIL )
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS JavaHelpUtil_jstatics
        RETURN JavaHelpUtil_jcls():f_instance

    
METHOD jinit_JavaHelpUtil_0() CLASS JavaHelpUtil
   ::JObject:jinit_JObject_0()
   ::initFields_JavaHelpUtil()
   RETURN Self

    
METHOD getHelpSet_1_String(l_filePath) CLASS JavaHelpUtil
   LOCAL l_helpSetURI, l_helpSetURL, jvrv, jvx := "", jvcN69041, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helpSetURI := JFile():jinit_JFile_1( l_filePath ):toURI_0()
            l_helpSetURL := l_helpSetURI:toURL_0()
            jvrv := ::getHelpSet_1( l_helpSetURL )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69041
            IF ValType( jvcN69041 ) != "C"
                jvcN69041 := JR_Caught( jvcN69041 )
                IF JR_InstanceOf( jvcN69041, "Exception" )
                l_e := jvcN69041
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, JavaHelpUtil_jcls():getInstance_0(), e"set", l_e )
            RETURN NIL
                ELSE
                    Break( jvcN69041 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getHelpSet_1_URL(l_url) CLASS JavaHelpUtil
   LOCAL jvrv, jvx := "", jvcN69333, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := HelpSet():jinit_HelpSet_2( NIL, l_url )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69333
            IF ValType( jvcN69333 ) != "C"
                jvcN69333 := JR_Caught( jvcN69333 )
                IF JR_InstanceOf( jvcN69333, "Exception" )
                l_e := jvcN69333
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, JavaHelpUtil_jcls():getInstance_0(), e"set", l_e )
            RETURN NIL
                ELSE
                    Break( jvcN69333 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD show_1(l_helpSet) CLASS JavaHelpUtil
   LOCAL l_helpBroker, jvcN69528, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helpBroker := l_helpSet:createHelpBroker_0()
            l_helpBroker:setLocation_1( Self:f_point )
            l_helpBroker:setSize_1( Self:f_dimension )
            CSH_DisplayHelpFromSource():jinit_CSH_DisplayHelpFromSource_1( l_helpBroker ):actionPerformed_1( Self:f_contextSensitiveHelpActionEvent )
            Self:f_logUtil:putF_3( e"CSH Action", JavaHelpUtil_jcls():getInstance_0(), e"show" )
        RECOVER USING jvcN69528
            IF ValType( jvcN69528 ) != "C"
                jvcN69528 := JR_Caught( jvcN69528 )
                IF JR_InstanceOf( jvcN69528, "Exception" )
                l_e := jvcN69528
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, JavaHelpUtil_jcls():getInstance_0(), e"show", l_e )
                ELSE
                    Break( jvcN69528 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD main_1(l_args) CLASS JavaHelpUtil_jstatics
   LOCAL l_javaHelpUtil, jvcN69883, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_javaHelpUtil := JavaHelpUtil_jcls():getInstance_0()
            l_javaHelpUtil:show_1( l_javaHelpUtil:getHelpSet_1( e"G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs" ) )
        RECOVER USING jvcN69883
            IF ValType( jvcN69883 ) != "C"
                jvcN69883 := JR_Caught( jvcN69883 )
                IF JR_InstanceOf( jvcN69883, "Exception" )
                l_e := jvcN69883
                ELSE
                    Break( jvcN69883 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL


METHOD getHelpSet_1(a1) CLASS JavaHelpUtil
    IF JR_IsStr(a1)
        RETURN ::getHelpSet_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "URL")
        RETURN ::getHelpSet_1_URL(a1)
    ENDIF
    RETURN ::getHelpSet_1_String(a1)


