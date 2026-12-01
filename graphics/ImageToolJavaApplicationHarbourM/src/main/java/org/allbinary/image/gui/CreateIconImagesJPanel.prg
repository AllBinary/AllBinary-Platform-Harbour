// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS CreateIconImagesJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageProcessorInput
   VAR f_aboveJButton
   METHOD initFields_CreateIconImagesJPanel()
   METHOD jifaces()
   METHOD jinit_CreateIconImagesJPanel_1(l_imageProcessorInput)
   METHOD process_0()
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
   METHOD initComponents_0()
   METHOD aboveJButtonActionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS CreateIconImagesJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CreateIconImagesJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CreateIconImagesJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CreateIconImagesJPanel_jstatics
   RETURN Self

METHOD initFields_CreateIconImagesJPanel() CLASS CreateIconImagesJPanel
   CreateIconImagesJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CreateIconImagesJPanel
   RETURN " ImageProcessorInputCompositeInterface " + ::JPanel:jifaces()

    
METHOD jinit_CreateIconImagesJPanel_1(l_imageProcessorInput) CLASS CreateIconImagesJPanel
   LOCAL l_numberStringArray, l_index, jvforN72985, l_araster
        ::JPanel:jinit_JPanel_0(  )
        ::initFields_CreateIconImagesJPanel()
        ::initComponents_0()
        Self:f_imageProcessorInput := l_imageProcessorInput
        l_numberStringArray := JR_NewArray( 101, NIL )
        l_numberStringArray[ 1 ] := Integer_jcls():toString_1( JR_I32( - ( 1 ) ) )
        l_index := 1
        jvforN72985 := .T.
        DO WHILE IIF( jvforN72985, ( jvforN72985 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < 100 ) )
            l_numberStringArray[ l_index + 1 ] := Integer_jcls():toString_1( l_index )
        ENDDO
        l_araster := Self:f_imageProcessorInput:getBufferedImageArray_0()[ 1 ]:getAlphaRaster_0()
        IF ( l_araster == NIL )
            System_jcls():f_out:println_1( e"there is no Alpha channel!!!!!!!!!" )
        ELSE
            System_jcls():f_out:println_1( e"Alpha channel found !" )
        ENDIF
   RETURN Self

    
METHOD process_0() CLASS CreateIconImagesJPanel
        CreateIconImagesJPanel_CreateIco_f4a391ec33():jinit_CreateIconImagesJPanel_Cre_58556353ca( Self ):start_0()
    RETURN NIL

    
METHOD getImageProcessorInput_0() CLASS CreateIconImagesJPanel
        RETURN Self:f_imageProcessorInput

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS CreateIconImagesJPanel
        Self:f_imageProcessorInput := l_imageProcessorInput
    RETURN NIL

    
METHOD initComponents_0() CLASS CreateIconImagesJPanel
   LOCAL l_layout
        Self:f_aboveJButton := JButton():jinit_JButton_0()
        Self:f_aboveJButton:setText_1( e"Process" )
        Self:f_aboveJButton:addActionListener_1( CreateIconImagesJPanel_CreateIco_66035ad066():jinit_CreateIconImagesJPanel_Cre_a4e0672a53( Self ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_aboveJButton ):addGap_3( 0, 335, Short_jcls():f_MAX_VALUE ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_aboveJButton ):addContainerGap_2( 286, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL

    
METHOD aboveJButtonActionPerformed_1(l_evt) CLASS CreateIconImagesJPanel
        ::process_0()
    RETURN NIL


CREATE CLASS CreateIconImagesJPanel_CreateIco_f4a391ec33 INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_CreateIconImagesJPane_34995a0adf METHOD jm1()
   MESSAGE jinit_CreateIconImagesJPanel_Cre_58556353ca METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS CreateIconImagesJPanel_CreateIco_f4a391ec33_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CreateIconImagesJPanel_CreateIco_f4a391ec33_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CreateIconImagesJPanel_CreateIco_f4a391ec33_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CreateIconImagesJPanel_CreateIco_f4a391ec33_jstatics
   RETURN Self

METHOD jm1() CLASS CreateIconImagesJPanel_CreateIco_f4a391ec33
   CreateIconImagesJPanel_CreateIco_f4a391ec33_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS CreateIconImagesJPanel_CreateIco_f4a391ec33
            ::JThread:jinit_JThread_0(  )
            ::initFields_CreateIconImagesJPane_34995a0adf()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS CreateIconImagesJPanel_CreateIco_f4a391ec33
   LOCAL l_logUtil, l_imageUtil, l_stringMaker, l_imageProcessorInput, l_files, l_iconWidthList, l_iconHeightList, l_ANDROID, l_IOS, l_size, l_width, l_height, l_index2, jvforN74828, l_generatedBufferedImageArray, l_imagePersistanceUtil, l_index, jvforN75109, l_filePath, l_endIndex, l_path, l_newFilePath, jvcN74291, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_imageUtil := ImageUtil_jcls():getInstance_0()
                l_stringMaker := StringMaker():jinit_StringMaker_0()
                l_imageProcessorInput := ::f_jouter:getImageProcessorInput_0()
                l_files := l_imageProcessorInput:getFiles_0()
                l_iconWidthList := BasicArrayListD():jinit_BasicArrayListD_0()
                l_iconHeightList := BasicArrayListD():jinit_BasicArrayListD_0()
                l_iconWidthList:add_1( 864 )
                l_iconHeightList:add_1( 864 )
                l_ANDROID := e"android-icon-"
                l_IOS := e"ios-icon-"
                l_size := l_iconWidthList:size_0()
                l_width := 0
                l_height := 0
                l_index2 := 0
                jvforN74828 := .T.
                DO WHILE IIF( jvforN74828, ( jvforN74828 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size ) )
                    l_width := (l_iconWidthList:get_1( l_index2 )):intValue_0()
                    l_height := (l_iconHeightList:get_1( l_index2 )):intValue_0()
                    l_generatedBufferedImageArray := l_imageUtil:createBufferedImage3_4( l_imageProcessorInput:getBufferedImageArray_0(), l_width, l_height, .T. )
                    l_imagePersistanceUtil := ImagePersistanceUtil_jcls():getInstance_0()
                    l_index := 0
                    jvforN75109 := .T.
                    DO WHILE IIF( jvforN75109, ( jvforN75109 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_generatedBufferedImageArray ) ) )
                        l_filePath := l_files[ l_index + 1 ]:getAbsolutePath_0()
                        l_endIndex := l_filePath:lastIndexOf_1( JR_CharString( 92 ) )
                        l_path := l_filePath:substring_2( 0, JR_I32( l_endIndex + 1 ) )
                        l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                        l_stringMaker:append_1( l_path ):append_1( l_ANDROID ):appendint_1( l_width ):append_1( CanvasStrings_jcls():getInstance_0():f__PNG )
                        l_newFilePath := l_stringMaker:toString_0()
                        l_imagePersistanceUtil:saveWithBatik_2( AbFile_jcls():createAbFile_1( l_newFilePath ), l_generatedBufferedImageArray[ l_index + 1 ] )
                        l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                        l_stringMaker:append_1( l_path ):append_1( l_IOS ):appendint_1( l_width ):append_1( CanvasStrings_jcls():getInstance_0():f__PNG )
                        l_newFilePath := l_stringMaker:toString_0()
                        l_imagePersistanceUtil:saveWithBatik_2( AbFile_jcls():createAbFile_1( l_newFilePath ), l_generatedBufferedImageArray[ l_index + 1 ] )
                    ENDDO
                ENDDO
                ::f_jouter:getParent_0():repaint_0()
            RECOVER USING jvcN74291
                IF ValType( jvcN74291 ) != "C"
                    jvcN74291 := JR_Caught( jvcN74291 )
                    IF JR_InstanceOf( jvcN74291, "Exception" )
                    l_e := jvcN74291
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN74291 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS CreateIconImagesJPanel_CreateIco_66035ad066 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_CreateIconImagesJPane_9dab1f183a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CreateIconImagesJPanel_Cre_a4e0672a53 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS CreateIconImagesJPanel_CreateIco_66035ad066_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CreateIconImagesJPanel_CreateIco_66035ad066_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CreateIconImagesJPanel_CreateIco_66035ad066_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CreateIconImagesJPanel_CreateIco_66035ad066_jstatics
   RETURN Self

METHOD jm1() CLASS CreateIconImagesJPanel_CreateIco_66035ad066
   CreateIconImagesJPanel_CreateIco_66035ad066_jcls()
   RETURN Self

METHOD jifaces() CLASS CreateIconImagesJPanel_CreateIco_66035ad066
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS CreateIconImagesJPanel_CreateIco_66035ad066
   ::JObject:jinit_JObject_0()
   ::initFields_CreateIconImagesJPane_9dab1f183a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS CreateIconImagesJPanel_CreateIco_66035ad066
            ::f_jouter:aboveJButtonActionPerformed_1( l_evt )
        RETURN NIL



