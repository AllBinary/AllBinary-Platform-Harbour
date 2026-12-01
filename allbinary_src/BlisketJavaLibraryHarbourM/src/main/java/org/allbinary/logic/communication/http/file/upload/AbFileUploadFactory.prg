// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.file.upload
#include "hbclass.ch"

CREATE CLASS AbFileUploadFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_AbFileUploadFactory()
   METHOD jinit_AbFileUploadFactory_0()
   METHOD getFileItemStreamList_1(l_httpServletRequest)
   METHOD getFileItemList_1(l_httpServletRequest)
ENDCLASS

CREATE CLASS AbFileUploadFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbFileUploadFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileUploadFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileUploadFactory_jstatics
    ::f_instance := AbFileUploadFactory():jinit_AbFileUploadFactory_0()
   RETURN Self

METHOD initFields_AbFileUploadFactory() CLASS AbFileUploadFactory
   AbFileUploadFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AbFileUploadFactory_jstatics
        RETURN AbFileUploadFactory_jcls():f_instance

    
METHOD jinit_AbFileUploadFactory_0() CLASS AbFileUploadFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AbFileUploadFactory()
   RETURN Self

    
METHOD getFileItemStreamList_1(l_httpServletRequest) CLASS AbFileUploadFactory
   LOCAL l_fileUpload, l_iterator, l_items, l_fileItemStream, l_fileItem, jvrv, jvx := "", jvcN77747, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_fileUpload := AbFileUpload():jinit_AbFileUpload_1( AbFileItemFactory():jinit_AbFileItemFactory_0() )
            l_iterator := l_fileUpload:getItemIterator_1( l_httpServletRequest )
            l_items := ArrayList():jinit_ArrayList_0()
            DO WHILE l_iterator:hasNext_0()
                l_fileItemStream := l_iterator:next_0()
                HttpFileUploadUtil_jcls():log_1( l_fileItemStream )
                l_fileItem := AbFileItem():jinit_AbFileItem_3( l_fileItemStream:getName_0(), l_fileItemStream:getFieldName_0(), FileItemUtil_jcls():getInstance_0():getBytes_1( l_fileItemStream ) )
                l_items:add_1( l_fileItem )
            ENDDO
            jvrv := l_items
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77747
            IF ValType( jvcN77747 ) != "C"
                jvcN77747 := JR_Caught( jvcN77747 )
                IF JR_InstanceOf( jvcN77747, "Exception" )
                l_e := jvcN77747
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"get()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN77747 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getFileItemList_1(l_httpServletRequest) CLASS AbFileUploadFactory
   LOCAL l_abFileUpload, jvrv, jvx := "", jvcN78432, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_abFileUpload := AbFileUpload():jinit_AbFileUpload_1( AbFileItemFactory():jinit_AbFileItemFactory_0() )
            jvrv := l_abFileUpload:parseRequest_1( l_httpServletRequest )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN78432
            IF ValType( jvcN78432 ) != "C"
                jvcN78432 := JR_Caught( jvcN78432 )
                IF JR_InstanceOf( jvcN78432, "Exception" )
                l_e := jvcN78432
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"get()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN78432 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



