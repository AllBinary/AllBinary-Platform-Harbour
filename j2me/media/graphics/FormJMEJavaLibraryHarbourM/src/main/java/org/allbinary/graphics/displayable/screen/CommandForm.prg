// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS CommandForm INHERIT Form
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_repaintProcessor
   VAR f_commandStack
   METHOD initFields_CommandForm()
   METHOD jifaces()
   METHOD jinit_CommandForm_4(l_commandListener, l_formTitle, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD initCommands_1(l_cmdListener)
   METHOD open_0()
   METHOD close_0()
   METHOD update_0()
   METHOD getSourceId_0()
   METHOD addCommand_1(l_command)
   METHOD removeAllCommands_0()
ENDCLASS

CREATE CLASS CommandForm_jstatics
   VAR f_NULL_COMMAND_FORM
   METHOD jclinit()
   METHOD getNullCommandForm_0()
ENDCLASS

FUNCTION CommandForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandForm_jstatics
    ::f_NULL_COMMAND_FORM := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_CommandForm() CLASS CommandForm
   CommandForm_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_repaintProcessor := ScreenRepaintProcessorFactory_jcls():getInstance_0():create_1( Self )
   RETURN Self

METHOD jifaces() CLASS CommandForm
   RETURN " MyCommandInterface MenuListener " + ::Form:jifaces()

    
METHOD getNullCommandForm_0() CLASS CommandForm_jstatics
        IF ( JR_Eq( CommandForm_jcls():f_NULL_COMMAND_FORM, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            CommandForm_jcls():f_NULL_COMMAND_FORM := CommandForm():jinit_CommandForm_4( NullCommandListener_jcls():f_NULL_COMMAND_LISTENER, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE )
        ENDIF
        RETURN CommandForm_jcls():f_NULL_COMMAND_FORM

    
METHOD jinit_CommandForm_4(l_commandListener, l_formTitle, l_backgrounBasicColor, l_foregroundBasicColor) CLASS CommandForm
   LOCAL jvcN77156, l_e
        ::Form:jinit_Form_1( l_formTitle )
        ::initFields_CommandForm()
        Self:f_commandStack := StdUtil_jcls():getInstance_0():createStack_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_repaintProcessor:process_0()
        RECOVER USING jvcN77156
            IF ValType( jvcN77156 ) != "C"
                jvcN77156 := JR_Caught( jvcN77156 )
                IF JR_InstanceOf( jvcN77156, "Exception" )
                l_e := jvcN77156
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN77156 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD initCommands_1(l_cmdListener) CLASS CommandForm
    RETURN NIL

    
METHOD open_0() CLASS CommandForm
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"open" )
    RETURN NIL

    
METHOD close_0() CLASS CommandForm
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CLOSE )
    RETURN NIL

    
METHOD update_0() CLASS CommandForm
        Self:f_repaintProcessor:process_0()
    RETURN NIL

    
METHOD getSourceId_0() CLASS CommandForm
        RETURN 0

    
METHOD addCommand_1(l_command) CLASS CommandForm
        Self:f_commandStack:push_1( l_command )
        ::Form:addCommand_1( l_command )
    RETURN NIL

    
METHOD removeAllCommands_0() CLASS CommandForm
   LOCAL l_size, l_index, jvforN77915
        l_size := Self:f_commandStack:size_0()
        l_index := 0
        jvforN77915 := .T.
        DO WHILE IIF( jvforN77915, ( jvforN77915 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            ::Form:removeCommand_1( Self:f_commandStack:pop_0() )
        ENDDO
    RETURN NIL



