// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS ImageTool INHERIT JObject
   VAR f_logUtil
   METHOD initFields_ImageTool()
   METHOD jinit_ImageTool_0()
ENDCLASS

CREATE CLASS ImageTool_jstatics
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION ImageTool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageTool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageTool_jstatics
   RETURN Self

METHOD initFields_ImageTool() CLASS ImageTool
   ImageTool_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ImageTool_0() CLASS ImageTool
   ::JObject:jinit_JObject_0()
   ::initFields_ImageTool()
   RETURN Self

    
METHOD main_1(l_args) CLASS ImageTool_jstatics
        EventQueue_jcls():invokeLater_1( ImageTool_ImageTool_Anon_main_1():jinit_ImageTool_ImageTool_Anon_main_1_0() )
    RETURN NIL


CREATE CLASS ImageTool_ImageTool_Anon_main_1 INHERIT ARunnable
   MESSAGE initFields_ImageTool_ImageTool_Anon_main_1 METHOD jm1()
   MESSAGE jinit_ImageTool_ImageTool_Anon_main_1_0 METHOD jm2()
   METHOD run_0()
ENDCLASS

CREATE CLASS ImageTool_ImageTool_Anon_main_1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageTool_ImageTool_Anon_main_1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageTool_ImageTool_Anon_main_1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageTool_ImageTool_Anon_main_1_jstatics
   RETURN Self

METHOD jm1() CLASS ImageTool_ImageTool_Anon_main_1
   ImageTool_ImageTool_Anon_main_1_jcls()
   RETURN Self

        
METHOD jm2() CLASS ImageTool_ImageTool_Anon_main_1
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_ImageTool_ImageTool_Anon_main_1()
   RETURN Self

        
METHOD run_0() CLASS ImageTool_ImageTool_Anon_main_1
   LOCAL l_logUtil, l_commonStrings, jvcN68217, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_RUN )
                ImageToolJFrame():jinit_ImageToolJFrame_0():setVisible_1( .T. )
            RECOVER USING jvcN68217
                IF ValType( jvcN68217 ) != "C"
                    jvcN68217 := JR_Caught( jvcN68217 )
                    IF JR_InstanceOf( jvcN68217, "Exception" )
                    l_e := jvcN68217
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN68217 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



