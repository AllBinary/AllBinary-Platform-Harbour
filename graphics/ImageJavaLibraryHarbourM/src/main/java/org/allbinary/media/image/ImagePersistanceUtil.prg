// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImagePersistanceUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_ImagePersistanceUtil()
   METHOD jinit_ImagePersistanceUtil_0()
   METHOD saveWithBatik_2(l_file, l_bufferedImage)
   METHOD saveWithImageIO_2_String_BufferedImage(l_filePath, l_bufferedImage)
   METHOD saveWithImageIO_2_File_BufferedImage(l_file, l_bufferedImage)
   METHOD saveWithImageIO_2(a1, a2)
ENDCLASS

CREATE CLASS ImagePersistanceUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImagePersistanceUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImagePersistanceUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImagePersistanceUtil_jstatics
    ::f_instance := ImagePersistanceUtil():jinit_ImagePersistanceUtil_0()
   RETURN Self

METHOD initFields_ImagePersistanceUtil() CLASS ImagePersistanceUtil
   ImagePersistanceUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ImagePersistanceUtil_0() CLASS ImagePersistanceUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImagePersistanceUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ImagePersistanceUtil_jstatics
        RETURN ImagePersistanceUtil_jcls():f_instance

    
METHOD saveWithBatik_2(l_file, l_bufferedImage) CLASS ImagePersistanceUtil
   LOCAL l_batikPNGImageWriter, l_fileOutputStream, jvcN69326
        l_batikPNGImageWriter := PNGImageWriter():jinit_PNGImageWriter_0()
        l_fileOutputStream := AbFileOutputStream_jcls():createFromAbFile_1( l_file )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_batikPNGImageWriter:writeImage_2( l_bufferedImage, l_fileOutputStream )
        RECOVER USING jvcN69326
            IF ValType( jvcN69326 ) != "C"
                Break( jvcN69326 )
            ENDIF
        ALWAYS
            l_fileOutputStream:flush_0()
            StreamUtil_jcls():getInstance_0():close_1( l_fileOutputStream )
        END SEQUENCE
        Self:f_logUtil:putF_3( ( e"Wrote Image: " + l_file:getAbsolutePath_0() ), Self, Self:f_commonStrings:f_SAVE )
    RETURN NIL

    
METHOD saveWithImageIO_2_String_BufferedImage(l_filePath, l_bufferedImage) CLASS ImagePersistanceUtil
        ::saveWithImageIO_2( JFile():jinit_JFile_1( l_filePath ), l_bufferedImage )
    RETURN NIL

    
METHOD saveWithImageIO_2_File_BufferedImage(l_file, l_bufferedImage) CLASS ImagePersistanceUtil
   LOCAL l_writer, l_ios, l_iter, jvrv, jvx := "", l_iwp, jvcN69793, l_e, jvcN69853, jvcN69801, l_e2
        l_writer := NIL
        l_ios := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_iter := ImageIO_jcls():getImageWritersByFormatName_1( e"jpeg" )
            IF ( ! l_iter:hasNext_0() )
                Self:f_logUtil:putF_3( e"Unable to save image to jpeg file type.", Self, Self:f_commonStrings:f_SAVE )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_writer := l_iter:next_0()
            l_ios := ImageIO_jcls():createImageOutputStream_1( l_file )
            l_writer:setOutput_1( l_ios )
            l_iwp := l_writer:getDefaultWriteParam_0()
            l_iwp:setCompressionMode_1( ImageWriteParam_jcls():f_MODE_EXPLICIT )
            l_iwp:setCompressionQuality_1( JR_F32( 0.95 ) )
            l_writer:write_3( NIL, IIOImage():jinit_IIOImage_3( l_bufferedImage, NIL, NIL ), l_iwp )
            Self:f_logUtil:putF_3( ( e"Wrote Image: " + l_file:getAbsolutePath_0() ), Self, Self:f_commonStrings:f_SAVE )
        RECOVER USING jvcN69793
            IF ValType( jvcN69793 ) != "C"
                jvcN69793 := JR_Caught( jvcN69793 )
                IF JR_InstanceOf( jvcN69793, "Exception" )
                l_e := jvcN69793
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_SAVE, l_e )
                ELSE
                    Break( jvcN69793 )
                ENDIF
            ENDIF
        ALWAYS
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                IF ( l_ios != NIL )
                    l_ios:flush_0()
                    BEGIN SEQUENCE WITH {| e | Break( e ) }
                        IF ( l_ios != NIL )
                            Self:f_logUtil:putF_3( l_ios:toString_0(), l_ios, Self:f_commonStrings:f_CLOSE )
                            l_ios:close_0()
                        ENDIF
                    RECOVER USING jvcN69853
                        IF ValType( jvcN69853 ) != "C"
                            jvcN69853 := JR_Caught( jvcN69853 )
                            IF JR_InstanceOf( jvcN69853, "Exception" )
                            l_e := jvcN69853
                        Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, l_ios, ::f_commonStrings:f_CLOSE, l_e )
                            ELSE
                                Break( jvcN69853 )
                            ENDIF
                        ENDIF
                    END SEQUENCE
                ENDIF
                IF ( l_writer != NIL )
                    l_writer:dispose_0()
                ENDIF
            RECOVER USING jvcN69801
                IF ValType( jvcN69801 ) != "C"
                    jvcN69801 := JR_Caught( jvcN69801 )
                    IF JR_InstanceOf( jvcN69801, "IOException" )
                    l_e2 := jvcN69801
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_SAVE, l_e2 )
                    ELSE
                        Break( jvcN69801 )
                    ENDIF
                ENDIF
            END SEQUENCE
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD saveWithImageIO_2(a1, a2) CLASS ImagePersistanceUtil
    IF JR_IsStr(a1) .AND. JR_IsA(a2, "BufferedImage")
        RETURN ::saveWithImageIO_2_String_BufferedImage(a1, a2)
    ENDIF
    IF JR_IsA(a1, "JFile") .AND. JR_IsA(a2, "BufferedImage")
        RETURN ::saveWithImageIO_2_File_BufferedImage(a1, a2)
    ENDIF
    RETURN ::saveWithImageIO_2_String_BufferedImage(a1, a2)


