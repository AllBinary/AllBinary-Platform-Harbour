// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.file.upload
#include "hbclass.ch"

CREATE CLASS AbFileItem INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_name
   VAR f_fieldName
   VAR f_byteArray
   METHOD initFields_AbFileItem()
   METHOD jifaces()
   METHOD jinit_AbFileItem_3(l_name, l_fieldName, l_byteArray)
   METHOD getInputStream_0()
   METHOD getContentType_0()
   METHOD getName_0()
   METHOD isInMemory_0()
   METHOD getSize_0()
   METHOD get_0()
   METHOD getString_1(l_encoding)
   METHOD getString_0()
   METHOD write_1_File(l_file)
   METHOD write_1_AbFile(l_file)
   METHOD delete_0()
   METHOD getFieldName_0()
   METHOD setFieldName_1(l_name)
   METHOD isFormField_0()
   METHOD setFormField_1(l_state)
   METHOD getOutputStream_0()
   METHOD getHeaders_0()
   METHOD setHeaders_1(l_fih)
   METHOD write_1(a1)
ENDCLASS

CREATE CLASS AbFileItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbFileItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileItem_jstatics
   RETURN Self

METHOD initFields_AbFileItem() CLASS AbFileItem
   AbFileItem_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AbFileItem
   RETURN " FileItem " + ::JObject:jifaces()

    
METHOD jinit_AbFileItem_3(l_name, l_fieldName, l_byteArray) CLASS AbFileItem
   ::JObject:jinit_JObject_0()
   ::initFields_AbFileItem()
        Self:f_name := l_name
        Self:f_fieldName := l_fieldName
        Self:f_byteArray := l_byteArray
   RETURN Self

    
METHOD getInputStream_0() CLASS AbFileItem
        Break( JR_Throwable( IOException():jinit_IOException_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD getContentType_0() CLASS AbFileItem
        RETURN NIL

    
METHOD getName_0() CLASS AbFileItem
        RETURN Self:f_name

    
METHOD isInMemory_0() CLASS AbFileItem
        RETURN .T.

    
METHOD getSize_0() CLASS AbFileItem
        RETURN Len( Self:f_byteArray )

    
METHOD get_0() CLASS AbFileItem
        RETURN Self:f_byteArray

    
METHOD getString_1(l_encoding) CLASS AbFileItem
        RETURN String_jcls():newString_2( Self:f_byteArray, l_encoding )

    
METHOD getString_0() CLASS AbFileItem
   LOCAL jvrv, jvx := "", jvcN72070, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := FileItemUtil_jcls():getInstance_0():getString_1( Self:f_byteArray )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72070
            IF ValType( jvcN72070 ) != "C"
                jvcN72070 := JR_Caught( jvcN72070 )
                IF JR_InstanceOf( jvcN72070, "Exception" )
                l_e := jvcN72070
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getString", l_e )
            ENDIF
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
                ELSE
                    Break( jvcN72070 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD write_1_File(l_file) CLASS AbFileItem
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD write_1_AbFile(l_file) CLASS AbFileItem
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD delete_0() CLASS AbFileItem
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, e"delete()" )
    RETURN NIL

    
METHOD getFieldName_0() CLASS AbFileItem
        RETURN Self:f_fieldName

    
METHOD setFieldName_1(l_name) CLASS AbFileItem
        Self:f_fieldName := l_name
    RETURN NIL

    
METHOD isFormField_0() CLASS AbFileItem
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_fieldName )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD setFormField_1(l_state) CLASS AbFileItem
    RETURN NIL

    
METHOD getOutputStream_0() CLASS AbFileItem
        Break( JR_Throwable( IOException():jinit_IOException_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD getHeaders_0() CLASS AbFileItem
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD setHeaders_1(l_fih) CLASS AbFileItem
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )


METHOD write_1(a1) CLASS AbFileItem
    IF JR_IsA(a1, "JFile")
        RETURN ::write_1_File(a1)
    ENDIF
    IF JR_IsA(a1, "AbFile")
        RETURN ::write_1_AbFile(a1)
    ENDIF
    RETURN ::write_1_File(a1)


