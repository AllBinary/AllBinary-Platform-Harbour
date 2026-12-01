// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS ProgressMidlet INHERIT AllBinaryMidlet
   VAR f_logUtil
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
    ::f_logUtil := LogUtil_jcls():getInstance_0()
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
   LOCAL l_processor, l_primaryThreadPool, l_runnable, jvcN72726, l_e, jvcN72941, l_e2
        l_processor := MidletExitProcessorFactory_jcls():getInstance_0():getExitInstance_1( Self )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_primaryThreadPool := PrimaryThreadPool_jcls():getInstance_0()
            l_runnable := ExitRunnable():jinit_ExitRunnable_3( Self, l_processor, l_isProgress )
            l_primaryThreadPool:runTask_1( l_runnable )
        RECOVER USING jvcN72726
            IF ValType( jvcN72726 ) != "C"
                jvcN72726 := JR_Caught( jvcN72726 )
                IF JR_InstanceOf( jvcN72726, "Exception" )
                l_e := jvcN72726
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"exit", l_e )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_processor:process_0()
            RECOVER USING jvcN72941
                IF ValType( jvcN72941 ) != "C"
                    jvcN72941 := JR_Caught( jvcN72941 )
                    IF JR_InstanceOf( jvcN72941, "Exception" )
                    l_e2 := jvcN72941
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"exit", l_e )
                    ELSE
                        Break( jvcN72941 )
                    ENDIF
                ENDIF
            END SEQUENCE
                ELSE
                    Break( jvcN72726 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



