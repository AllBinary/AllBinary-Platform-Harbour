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
        ::preInit_0()
        Self:f_abeClientInformation := l_clientInformationFactory:getInstance_0()
   RETURN Self

    
METHOD preInit_0() CLASS ProgressMidlet
    RETURN NIL

    
METHOD exitProgress_1(l_isProgress) CLASS ProgressMidlet
   LOCAL l_processor, l_primaryThreadPool, l_runnable, jvcN71900, l_e, jvcN72115, l_e2
        l_processor := MidletExitProcessorFactory_jcls():getInstance_0():getExitInstance_1( Self )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_primaryThreadPool := PrimaryThreadPool_jcls():getInstance_0()
            l_runnable := ExitRunnable():jinit_ExitRunnable_3( Self, l_processor, l_isProgress )
            l_primaryThreadPool:runTask_1( l_runnable )
        RECOVER USING jvcN71900
            IF ValType( jvcN71900 ) != "C"
                jvcN71900 := JR_Caught( jvcN71900 )
                IF JR_InstanceOf( jvcN71900, "Exception" )
                l_e := jvcN71900
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"exit", l_e )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_processor:process_0()
            RECOVER USING jvcN72115
                IF ValType( jvcN72115 ) != "C"
                    jvcN72115 := JR_Caught( jvcN72115 )
                    IF JR_InstanceOf( jvcN72115, "Exception" )
                    l_e2 := jvcN72115
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"exit", l_e )
                    ELSE
                        Break( jvcN72115 )
                    ENDIF
                ENDIF
            END SEQUENCE
                ELSE
                    Break( jvcN71900 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



