// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS ExitRunnable INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_midlet
   VAR f_processor
   VAR f_isProgress INIT .F.
   METHOD initFields_ExitRunnable()
   METHOD jifaces()
   METHOD jinit_ExitRunnable_3(l_midlet, l_processor, l_isProgress)
   METHOD run_0()
ENDCLASS

CREATE CLASS ExitRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ExitRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ExitRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ExitRunnable_jstatics
   RETURN Self

METHOD initFields_ExitRunnable() CLASS ExitRunnable
   ExitRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ExitRunnable
   RETURN " Runnable " + ::JObject:jifaces()

    
METHOD jinit_ExitRunnable_3(l_midlet, l_processor, l_isProgress) CLASS ExitRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_ExitRunnable()
        Self:f_midlet := l_midlet
        Self:f_isProgress := l_isProgress
        Self:f_processor := l_processor
   RETURN Self

    
METHOD run_0() CLASS ExitRunnable
   LOCAL jvcN75486, l_e, jvcN75852, l_e2
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
            Self:f_midlet:destroyAppInRunnable_2( .F., Self:f_isProgress )
            Self:f_midlet:setDisplay_1( NullCanvas_jcls():f_NULL_CANVAS )
            Self:f_midlet:notifyDestroyed_0()
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
            Self:f_processor:process_0()
        RECOVER USING jvcN75486
            IF ValType( jvcN75486 ) != "C"
                jvcN75486 := JR_Caught( jvcN75486 )
                IF JR_InstanceOf( jvcN75486, "Exception" )
                l_e := jvcN75486
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                Self:f_processor:process_0()
            RECOVER USING jvcN75852
                IF ValType( jvcN75852 ) != "C"
                    jvcN75852 := JR_Caught( jvcN75852 )
                    IF JR_InstanceOf( jvcN75852, "Exception" )
                    l_e2 := jvcN75852
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN75852 )
                    ENDIF
                ENDIF
            END SEQUENCE
                ELSE
                    Break( jvcN75486 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



