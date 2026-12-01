// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS ProgressMidlet INHERIT AllBinaryMidlet
   VAR f_abeClientInformation
   METHOD initFields_ProgressMidlet()
   METHOD jinit_ProgressMidlet_1(l_clientInformationFactory)
   METHOD preInit_0()
   METHOD exitProgress_1(l_isProgress)
ENDCLASS

CREATE CLASS ProgressMidlet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProgressMidlet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProgressMidlet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProgressMidlet_jstatics
   RETURN Self

METHOD initFields_ProgressMidlet() CLASS ProgressMidlet
   ProgressMidlet_jcls()
   RETURN Self

    
METHOD jinit_ProgressMidlet_1(l_clientInformationFactory) CLASS ProgressMidlet
   ::AllBinaryMidlet:jinit_AllBinaryMidlet_0()
   ::initFields_ProgressMidlet()
        Globals_jcls():getInstance_0():init_2( TsUtil_jcls():getInstance_0():getClassClassLoader_1( Self ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::preInit_0()
        Self:f_abeClientInformation := l_clientInformationFactory:getInstance_0()
   RETURN Self

    
METHOD preInit_0() CLASS ProgressMidlet
    RETURN NIL

    
METHOD exitProgress_1(l_isProgress) CLASS ProgressMidlet
   LOCAL l_processor, l_primaryThreadPool, l_runnable, jvcN72306, l_e, jvcN72539, l_e2
        l_processor := MidletExitProcessorFactory_jcls():getInstance_0():getExitInstance_1( Self )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_primaryThreadPool := PrimaryThreadPool_jcls():getInstance_0()
            l_runnable := ExitRunnable():jinit_ExitRunnable_3( Self, l_processor, l_isProgress )
            l_primaryThreadPool:runTask_1( l_runnable )
        RECOVER USING jvcN72306
            IF ValType( jvcN72306 ) != "C"
                jvcN72306 := JR_Caught( jvcN72306 )
                IF JR_InstanceOf( jvcN72306, "Exception" )
                l_e := jvcN72306
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"exit", l_e )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_processor:process_0()
            RECOVER USING jvcN72539
                IF ValType( jvcN72539 ) != "C"
                    jvcN72539 := JR_Caught( jvcN72539 )
                    IF JR_InstanceOf( jvcN72539, "Exception" )
                    l_e2 := jvcN72539
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"exit", l_e )
                    ELSE
                        Break( jvcN72539 )
                    ENDIF
                ENDIF
            END SEQUENCE
                ELSE
                    Break( jvcN72306 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



