// Generated Code Do Not Modify
// package javax.microedition.khronos.opengles
#include "hbclass.ch"

CREATE CLASS GL10 INHERIT JObject
   METHOD jifaces()
   METHOD jinit_GL10_0()
   METHOD glActiveTexture_1(l_texture)
   METHOD glAlphaFunc_2(l_func, l_ref)
   METHOD glBindTexture_2(l_target, l_texture)
   METHOD glBlendFunc_2(l_sfactor, l_dfactor)
   METHOD glClear_1(l_mask)
   METHOD glClearColor_4(l_red, l_green, l_blue, l_alpha)
   METHOD glClearDepthf_1(l_depth)
   METHOD glClearStencil_1(l_s)
   METHOD glClientActiveTexture_1(l_texture)
   METHOD glColor4f_4(l_red, l_green, l_blue, l_alpha)
   METHOD glColorMask_4(l_red, l_green, l_blue, l_alpha)
   METHOD glColorPointer_4(l_size, l_type, l_stride, l_pointer)
   METHOD glCompressedTexImage2D_8(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data)
   METHOD glCompressedTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data)
   METHOD glCopyTexImage2D_8(l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border)
   METHOD glCopyTexSubImage2D_8(l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height)
   METHOD glCullFace_1(l_mode)
   METHOD glDeleteTextures_3(l_n, l_textures, l_offset)
   METHOD glDeleteTextures_2(l_n, l_textures)
   METHOD glDepthFunc_1(l_func)
   METHOD glDepthMask_1(l_flag)
   METHOD glDepthRangef_2(l_zNear, l_zFar)
   METHOD glDisable_1(l_cap)
   METHOD glDisableClientState_1(l_array)
   METHOD glDrawArrays_3(l_mode, l_first, l_count)
   METHOD glDrawElements_4(l_mode, l_count, l_type, l_indices)
   METHOD glEnable_1(l_cap)
   METHOD glEnableClientState_1(l_array)
   METHOD glFinish_0()
   METHOD glFlush_0()
   METHOD glFogf_2(l_pname, l_param)
   METHOD glFogfv_3(l_pname, l_params, l_offset)
   METHOD glFogfv_2(l_pname, l_params)
   METHOD glFrontFace_1(l_mode)
   METHOD glFrustumf_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
   METHOD glGenTextures_3(l_n, l_textures, l_offset)
   METHOD glGenTextures_2(l_n, l_textures)
   METHOD glGetError_0()
   METHOD glGetIntegerv_3(l_pname, l_params, l_offset)
   METHOD glGetIntegerv_2(l_pname, l_params)
   METHOD glGetString_1(l_name)
   METHOD glHint_2(l_target, l_mode)
   METHOD glLightModelf_2(l_pname, l_param)
   METHOD glLightModelfv_3(l_pname, l_params, l_offset)
   METHOD glLightModelfv_2(l_pname, l_params)
   METHOD glLightf_3(l_light, l_pname, l_param)
   METHOD glLightfv_4(l_light, l_pname, l_params, l_offset)
   METHOD glLightfv_3(l_light, l_pname, l_params)
   METHOD glLineWidth_1(l_width)
   METHOD glLoadIdentity_0()
   METHOD glLoadMatrixf_2(l_m, l_offset)
   METHOD glLoadMatrixf_1(l_m)
   METHOD glLogicOp_1(l_opcode)
   METHOD glMaterialf_3(l_face, l_pname, l_param)
   METHOD glMaterialfv_4(l_face, l_pname, l_params, l_offset)
   METHOD glMaterialfv_3(l_face, l_pname, l_params)
   METHOD glMatrixMode_1(l_mode)
   METHOD glMultMatrixf_2(l_m, l_offset)
   METHOD glMultMatrixf_1(l_m)
   METHOD glMultiTexCoord4f_5(l_target, l_s, l_t, l_r, l_q)
   METHOD glNormal3f_3(l_nx, l_ny, l_nz)
   METHOD glNormalPointer_3(l_type, l_stride, l_pointer)
   METHOD glOrthof_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
   METHOD glPixelStorei_2(l_pname, l_param)
   METHOD glPointSize_1(l_size)
   METHOD glPolygonOffset_2(l_factor, l_units)
   METHOD glPopMatrix_0()
   METHOD glPushMatrix_0()
   METHOD glReadPixels_7(l_x, l_y, l_width, l_height, l_format, l_type, l_pixels)
   METHOD glRotatef_4(l_angle, l_x, l_y, l_z)
   METHOD glRotatex_4(l_angle, l_x, l_y, l_z)
   METHOD glSampleCoverage_2(l_value, l_invert)
   METHOD glScalef_3(l_x, l_y, l_z)
   METHOD glScalex_3(l_x, l_y, l_z)
   METHOD glScissor_4(l_x, l_y, l_width, l_height)
   METHOD glShadeModel_1(l_mode)
   METHOD glStencilFunc_3(l_func, l_ref, l_mask)
   METHOD glStencilMask_1(l_mask)
   METHOD glStencilOp_3(l_fail, l_zfail, l_zpass)
   METHOD glTexCoordPointer_4(l_size, l_type, l_stride, l_pointer)
   METHOD glTexEnvf_3(l_target, l_pname, l_param)
   METHOD glTexEnvfv_4(l_target, l_pname, l_params, l_offset)
   METHOD glTexEnvfv_3(l_target, l_pname, l_params)
   METHOD glTexImage2D_9(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels)
   METHOD glTexParameterf_3(l_target, l_pname, l_param)
   METHOD glTexParameteri_3(l_target, l_pname, l_param)
   METHOD glTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels)
   METHOD glTranslatef_3(l_x, l_y, l_z)
   METHOD glVertexPointer_4(l_size, l_type, l_stride, l_pointer)
   METHOD glViewport_4(l_x, l_y, l_width, l_height)
   METHOD glBegin_1(l_i)
   METHOD glEnd_0()
   METHOD glVertex3f_3(l_f, l_f2, l_f3)
   METHOD glPolygonMode_2(l_i, l_i1)
ENDCLASS

CREATE CLASS GL10_jstatics
   VAR f_GL_ADD INIT 260
   VAR f_GL_ALIASED_LINE_WIDTH_RANGE INIT 33902
   VAR f_GL_ALIASED_POINT_SIZE_RANGE INIT 33901
   VAR f_GL_ALPHA INIT 6406
   VAR f_GL_ALPHA_BITS INIT 3413
   VAR f_GL_ALPHA_TEST INIT 3008
   VAR f_GL_ALWAYS INIT 519
   VAR f_GL_AMBIENT INIT 4608
   VAR f_GL_AMBIENT_AND_DIFFUSE INIT 5634
   VAR f_GL_AND INIT 5377
   VAR f_GL_AND_INVERTED INIT 5380
   VAR f_GL_AND_REVERSE INIT 5378
   VAR f_GL_BACK INIT 1029
   VAR f_GL_BLEND INIT 3042
   VAR f_GL_BLUE_BITS INIT 3412
   VAR f_GL_BYTE INIT 5120
   VAR f_GL_CCW INIT 2305
   VAR f_GL_CLAMP_TO_EDGE INIT 33071
   VAR f_GL_CLEAR INIT 5376
   VAR f_GL_COLOR_ARRAY INIT 32886
   VAR f_GL_COLOR_BUFFER_BIT INIT 16384
   VAR f_GL_COLOR_LOGIC_OP INIT 3058
   VAR f_GL_COLOR_MATERIAL INIT 2903
   VAR f_GL_COMPRESSED_TEXTURE_FORMATS INIT 34467
   VAR f_GL_CONSTANT_ATTENUATION INIT 4615
   VAR f_GL_COPY INIT 5379
   VAR f_GL_COPY_INVERTED INIT 5388
   VAR f_GL_CULL_FACE INIT 2884
   VAR f_GL_CW INIT 2304
   VAR f_GL_DECAL INIT 8449
   VAR f_GL_DECR INIT 7683
   VAR f_GL_DEPTH_BITS INIT 3414
   VAR f_GL_DEPTH_BUFFER_BIT INIT 256
   VAR f_GL_DEPTH_TEST INIT 2929
   VAR f_GL_DIFFUSE INIT 4609
   VAR f_GL_DITHER INIT 3024
   VAR f_GL_DONT_CARE INIT 4352
   VAR f_GL_DST_ALPHA INIT 772
   VAR f_GL_DST_COLOR INIT 774
   VAR f_GL_EMISSION INIT 5632
   VAR f_GL_EQUAL INIT 514
   VAR f_GL_EQUIV INIT 5385
   VAR f_GL_EXP INIT 2048
   VAR f_GL_EXP2 INIT 2049
   VAR f_GL_EXTENSIONS INIT 7939
   VAR f_GL_FALSE INIT 0
   VAR f_GL_FASTEST INIT 4353
   VAR f_GL_FIXED INIT 5132
   VAR f_GL_FLAT INIT 7424
   VAR f_GL_FLOAT INIT 5126
   VAR f_GL_FOG INIT 2912
   VAR f_GL_FOG_COLOR INIT 2918
   VAR f_GL_FOG_DENSITY INIT 2914
   VAR f_GL_FOG_END INIT 2916
   VAR f_GL_FOG_HINT INIT 3156
   VAR f_GL_FOG_MODE INIT 2917
   VAR f_GL_FOG_START INIT 2915
   VAR f_GL_FRONT INIT 1028
   VAR f_GL_FRONT_AND_BACK INIT 1032
   VAR f_GL_GEQUAL INIT 518
   VAR f_GL_GREATER INIT 516
   VAR f_GL_GREEN_BITS INIT 3411
   VAR f_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES INIT 35739
   VAR f_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES INIT 35738
   VAR f_GL_INCR INIT 7682
   VAR f_GL_INVALID_ENUM INIT 1280
   VAR f_GL_INVALID_OPERATION INIT 1282
   VAR f_GL_INVALID_VALUE INIT 1281
   VAR f_GL_INVERT INIT 5386
   VAR f_GL_KEEP INIT 7680
   VAR f_GL_LEQUAL INIT 515
   VAR f_GL_LESS INIT 513
   VAR f_GL_LIGHT_MODEL_AMBIENT INIT 2899
   VAR f_GL_LIGHT_MODEL_TWO_SIDE INIT 2898
   VAR f_GL_LIGHT0 INIT 16384
   VAR f_GL_LIGHT1 INIT 16385
   VAR f_GL_LIGHT2 INIT 16386
   VAR f_GL_LIGHT3 INIT 16387
   VAR f_GL_LIGHT4 INIT 16388
   VAR f_GL_LIGHT5 INIT 16389
   VAR f_GL_LIGHT6 INIT 16390
   VAR f_GL_LIGHT7 INIT 16391
   VAR f_GL_LIGHTING INIT 2896
   VAR f_GL_LINE_LOOP INIT 2
   VAR f_GL_LINE_SMOOTH INIT 2848
   VAR f_GL_LINE_SMOOTH_HINT INIT 3154
   VAR f_GL_LINE_STRIP INIT 3
   VAR f_GL_LINEAR INIT 9729
   VAR f_GL_LINEAR_ATTENUATION INIT 4616
   VAR f_GL_LINEAR_MIPMAP_LINEAR INIT 9987
   VAR f_GL_LINEAR_MIPMAP_NEAREST INIT 9985
   VAR f_GL_LINES INIT 1
   VAR f_GL_LUMINANCE INIT 6409
   VAR f_GL_LUMINANCE_ALPHA INIT 6410
   VAR f_GL_MAX_ELEMENTS_INDICES INIT 33001
   VAR f_GL_MAX_ELEMENTS_VERTICES INIT 33000
   VAR f_GL_MAX_LIGHTS INIT 3377
   VAR f_GL_MAX_MODELVIEW_STACK_DEPTH INIT 3382
   VAR f_GL_MAX_PROJECTION_STACK_DEPTH INIT 3384
   VAR f_GL_MAX_TEXTURE_SIZE INIT 3379
   VAR f_GL_MAX_TEXTURE_STACK_DEPTH INIT 3385
   VAR f_GL_MAX_TEXTURE_UNITS INIT 34018
   VAR f_GL_MAX_VIEWPORT_DIMS INIT 3386
   VAR f_GL_MODELVIEW INIT 5888
   VAR f_GL_MODULATE INIT 8448
   VAR f_GL_MULTISAMPLE INIT 32925
   VAR f_GL_NAND INIT 5390
   VAR f_GL_NEAREST INIT 9728
   VAR f_GL_NEAREST_MIPMAP_LINEAR INIT 9986
   VAR f_GL_NEAREST_MIPMAP_NEAREST INIT 9984
   VAR f_GL_NEVER INIT 512
   VAR f_GL_NICEST INIT 4354
   VAR f_GL_NO_ERROR INIT 0
   VAR f_GL_NOOP INIT 5381
   VAR f_GL_NOR INIT 5384
   VAR f_GL_NORMAL_ARRAY INIT 32885
   VAR f_GL_NORMALIZE INIT 2977
   VAR f_GL_NOTEQUAL INIT 517
   VAR f_GL_NUM_COMPRESSED_TEXTURE_FORMATS INIT 34466
   VAR f_GL_ONE INIT 1
   VAR f_GL_ONE_MINUS_DST_ALPHA INIT 773
   VAR f_GL_ONE_MINUS_DST_COLOR INIT 775
   VAR f_GL_ONE_MINUS_SRC_ALPHA INIT 771
   VAR f_GL_ONE_MINUS_SRC_COLOR INIT 769
   VAR f_GL_OR INIT 5383
   VAR f_GL_OR_INVERTED INIT 5389
   VAR f_GL_OR_REVERSE INIT 5387
   VAR f_GL_OUT_OF_MEMORY INIT 1285
   VAR f_GL_PACK_ALIGNMENT INIT 3333
   VAR f_GL_PALETTE4_R5_G6_B5_OES INIT 35730
   VAR f_GL_PALETTE4_RGB5_A1_OES INIT 35732
   VAR f_GL_PALETTE4_RGB8_OES INIT 35728
   VAR f_GL_PALETTE4_RGBA4_OES INIT 35731
   VAR f_GL_PALETTE4_RGBA8_OES INIT 35729
   VAR f_GL_PALETTE8_R5_G6_B5_OES INIT 35735
   VAR f_GL_PALETTE8_RGB5_A1_OES INIT 35737
   VAR f_GL_PALETTE8_RGB8_OES INIT 35733
   VAR f_GL_PALETTE8_RGBA4_OES INIT 35736
   VAR f_GL_PALETTE8_RGBA8_OES INIT 35734
   VAR f_GL_PERSPECTIVE_CORRECTION_HINT INIT 3152
   VAR f_GL_POINT_SMOOTH INIT 2832
   VAR f_GL_POINT_SMOOTH_HINT INIT 3153
   VAR f_GL_POINTS INIT 0
   VAR f_GL_POINT_FADE_THRESHOLD_SIZE INIT 33064
   VAR f_GL_POINT_SIZE INIT 2833
   VAR f_GL_POLYGON_OFFSET_FILL INIT 32823
   VAR f_GL_POLYGON_SMOOTH_HINT INIT 3155
   VAR f_GL_POSITION INIT 4611
   VAR f_GL_PROJECTION INIT 5889
   VAR f_GL_QUADRATIC_ATTENUATION INIT 4617
   VAR f_GL_RED_BITS INIT 3410
   VAR f_GL_RENDERER INIT 7937
   VAR f_GL_REPEAT INIT 10497
   VAR f_GL_REPLACE INIT 7681
   VAR f_GL_RESCALE_NORMAL INIT 32826
   VAR f_GL_RGB INIT 6407
   VAR f_GL_RGBA INIT 6408
   VAR f_GL_SAMPLE_ALPHA_TO_COVERAGE INIT 32926
   VAR f_GL_SAMPLE_ALPHA_TO_ONE INIT 32927
   VAR f_GL_SAMPLE_COVERAGE INIT 32928
   VAR f_GL_SCISSOR_TEST INIT 3089
   VAR f_GL_SET INIT 5391
   VAR f_GL_SHININESS INIT 5633
   VAR f_GL_SHORT INIT 5122
   VAR f_GL_SMOOTH INIT 7425
   VAR f_GL_SMOOTH_LINE_WIDTH_RANGE INIT 2850
   VAR f_GL_SMOOTH_POINT_SIZE_RANGE INIT 2834
   VAR f_GL_SPECULAR INIT 4610
   VAR f_GL_SPOT_CUTOFF INIT 4614
   VAR f_GL_SPOT_DIRECTION INIT 4612
   VAR f_GL_SPOT_EXPONENT INIT 4613
   VAR f_GL_SRC_ALPHA INIT 770
   VAR f_GL_SRC_ALPHA_SATURATE INIT 776
   VAR f_GL_SRC_COLOR INIT 768
   VAR f_GL_STACK_OVERFLOW INIT 1283
   VAR f_GL_STACK_UNDERFLOW INIT 1284
   VAR f_GL_STENCIL_BITS INIT 3415
   VAR f_GL_STENCIL_BUFFER_BIT INIT 1024
   VAR f_GL_STENCIL_TEST INIT 2960
   VAR f_GL_SUBPIXEL_BITS INIT 3408
   VAR f_GL_TEXTURE INIT 5890
   VAR f_GL_TEXTURE_2D INIT 3553
   VAR f_GL_TEXTURE_COORD_ARRAY INIT 32888
   VAR f_GL_TEXTURE_ENV INIT 8960
   VAR f_GL_TEXTURE_ENV_COLOR INIT 8705
   VAR f_GL_TEXTURE_ENV_MODE INIT 8704
   VAR f_GL_TEXTURE_MAG_FILTER INIT 10240
   VAR f_GL_TEXTURE_MIN_FILTER INIT 10241
   VAR f_GL_TEXTURE_WRAP_S INIT 10242
   VAR f_GL_TEXTURE_WRAP_T INIT 10243
   VAR f_GL_TEXTURE0 INIT 33984
   VAR f_GL_TEXTURE1 INIT 33985
   VAR f_GL_TEXTURE2 INIT 33986
   VAR f_GL_TEXTURE3 INIT 33987
   VAR f_GL_TEXTURE4 INIT 33988
   VAR f_GL_TEXTURE5 INIT 33989
   VAR f_GL_TEXTURE6 INIT 33990
   VAR f_GL_TEXTURE7 INIT 33991
   VAR f_GL_TEXTURE8 INIT 33992
   VAR f_GL_TEXTURE9 INIT 33993
   VAR f_GL_TEXTURE10 INIT 33994
   VAR f_GL_TEXTURE11 INIT 33995
   VAR f_GL_TEXTURE12 INIT 33996
   VAR f_GL_TEXTURE13 INIT 33997
   VAR f_GL_TEXTURE14 INIT 33998
   VAR f_GL_TEXTURE15 INIT 33999
   VAR f_GL_TEXTURE16 INIT 34000
   VAR f_GL_TEXTURE17 INIT 34001
   VAR f_GL_TEXTURE18 INIT 34002
   VAR f_GL_TEXTURE19 INIT 34003
   VAR f_GL_TEXTURE20 INIT 34004
   VAR f_GL_TEXTURE21 INIT 34005
   VAR f_GL_TEXTURE22 INIT 34006
   VAR f_GL_TEXTURE23 INIT 34007
   VAR f_GL_TEXTURE24 INIT 34008
   VAR f_GL_TEXTURE25 INIT 34009
   VAR f_GL_TEXTURE26 INIT 34010
   VAR f_GL_TEXTURE27 INIT 34011
   VAR f_GL_TEXTURE28 INIT 34012
   VAR f_GL_TEXTURE29 INIT 34013
   VAR f_GL_TEXTURE30 INIT 34014
   VAR f_GL_TEXTURE31 INIT 34015
   VAR f_GL_TRIANGLE_FAN INIT 6
   VAR f_GL_TRIANGLE_STRIP INIT 5
   VAR f_GL_TRIANGLES INIT 4
   VAR f_GL_TRUE INIT 1
   VAR f_GL_UNPACK_ALIGNMENT INIT 3317
   VAR f_GL_UNSIGNED_BYTE INIT 5121
   VAR f_GL_UNSIGNED_SHORT INIT 5123
   VAR f_GL_UNSIGNED_SHORT_4_4_4_4 INIT 32819
   VAR f_GL_UNSIGNED_SHORT_5_5_5_1 INIT 32820
   VAR f_GL_UNSIGNED_SHORT_5_6_5 INIT 33635
   VAR f_GL_VENDOR INIT 7936
   VAR f_GL_VERSION INIT 7938
   VAR f_GL_VERTEX_ARRAY INIT 32884
   VAR f_GL_XOR INIT 5382
   VAR f_GL_ZERO INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION GL10_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GL10_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GL10_jstatics
   RETURN Self

METHOD jifaces() CLASS GL10
   RETURN " GL " + ::JObject:jifaces()

METHOD jinit_GL10_0() CLASS GL10
   RETURN Self

    
METHOD glActiveTexture_1(l_texture) CLASS GL10
   Break( JR_AbstractMethod( "glActiveTexture" ) )
   RETURN NIL

    
METHOD glAlphaFunc_2(l_func, l_ref) CLASS GL10
   Break( JR_AbstractMethod( "glAlphaFunc" ) )
   RETURN NIL

    
METHOD glBindTexture_2(l_target, l_texture) CLASS GL10
   Break( JR_AbstractMethod( "glBindTexture" ) )
   RETURN NIL

    
METHOD glBlendFunc_2(l_sfactor, l_dfactor) CLASS GL10
   Break( JR_AbstractMethod( "glBlendFunc" ) )
   RETURN NIL

    
METHOD glClear_1(l_mask) CLASS GL10
   Break( JR_AbstractMethod( "glClear" ) )
   RETURN NIL

    
METHOD glClearColor_4(l_red, l_green, l_blue, l_alpha) CLASS GL10
   Break( JR_AbstractMethod( "glClearColor" ) )
   RETURN NIL

    
METHOD glClearDepthf_1(l_depth) CLASS GL10
   Break( JR_AbstractMethod( "glClearDepthf" ) )
   RETURN NIL

    
METHOD glClearStencil_1(l_s) CLASS GL10
   Break( JR_AbstractMethod( "glClearStencil" ) )
   RETURN NIL

    
METHOD glClientActiveTexture_1(l_texture) CLASS GL10
   Break( JR_AbstractMethod( "glClientActiveTexture" ) )
   RETURN NIL

    
METHOD glColor4f_4(l_red, l_green, l_blue, l_alpha) CLASS GL10
   Break( JR_AbstractMethod( "glColor4f" ) )
   RETURN NIL

    
METHOD glColorMask_4(l_red, l_green, l_blue, l_alpha) CLASS GL10
   Break( JR_AbstractMethod( "glColorMask" ) )
   RETURN NIL

    
METHOD glColorPointer_4(l_size, l_type, l_stride, l_pointer) CLASS GL10
   Break( JR_AbstractMethod( "glColorPointer" ) )
   RETURN NIL

    
METHOD glCompressedTexImage2D_8(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data) CLASS GL10
   Break( JR_AbstractMethod( "glCompressedTexImage2D" ) )
   RETURN NIL

    
METHOD glCompressedTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data) CLASS GL10
   Break( JR_AbstractMethod( "glCompressedTexSubImage2D" ) )
   RETURN NIL

    
METHOD glCopyTexImage2D_8(l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border) CLASS GL10
   Break( JR_AbstractMethod( "glCopyTexImage2D" ) )
   RETURN NIL

    
METHOD glCopyTexSubImage2D_8(l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height) CLASS GL10
   Break( JR_AbstractMethod( "glCopyTexSubImage2D" ) )
   RETURN NIL

    
METHOD glCullFace_1(l_mode) CLASS GL10
   Break( JR_AbstractMethod( "glCullFace" ) )
   RETURN NIL

    
METHOD glDeleteTextures_3(l_n, l_textures, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glDeleteTextures" ) )
   RETURN NIL

    
METHOD glDeleteTextures_2(l_n, l_textures) CLASS GL10
   Break( JR_AbstractMethod( "glDeleteTextures" ) )
   RETURN NIL

    
METHOD glDepthFunc_1(l_func) CLASS GL10
   Break( JR_AbstractMethod( "glDepthFunc" ) )
   RETURN NIL

    
METHOD glDepthMask_1(l_flag) CLASS GL10
   Break( JR_AbstractMethod( "glDepthMask" ) )
   RETURN NIL

    
METHOD glDepthRangef_2(l_zNear, l_zFar) CLASS GL10
   Break( JR_AbstractMethod( "glDepthRangef" ) )
   RETURN NIL

    
METHOD glDisable_1(l_cap) CLASS GL10
   Break( JR_AbstractMethod( "glDisable" ) )
   RETURN NIL

    
METHOD glDisableClientState_1(l_array) CLASS GL10
   Break( JR_AbstractMethod( "glDisableClientState" ) )
   RETURN NIL

    
METHOD glDrawArrays_3(l_mode, l_first, l_count) CLASS GL10
   Break( JR_AbstractMethod( "glDrawArrays" ) )
   RETURN NIL

    
METHOD glDrawElements_4(l_mode, l_count, l_type, l_indices) CLASS GL10
   Break( JR_AbstractMethod( "glDrawElements" ) )
   RETURN NIL

    
METHOD glEnable_1(l_cap) CLASS GL10
   Break( JR_AbstractMethod( "glEnable" ) )
   RETURN NIL

    
METHOD glEnableClientState_1(l_array) CLASS GL10
   Break( JR_AbstractMethod( "glEnableClientState" ) )
   RETURN NIL

    
METHOD glFinish_0() CLASS GL10
   Break( JR_AbstractMethod( "glFinish" ) )
   RETURN NIL

    
METHOD glFlush_0() CLASS GL10
   Break( JR_AbstractMethod( "glFlush" ) )
   RETURN NIL

    
METHOD glFogf_2(l_pname, l_param) CLASS GL10
   Break( JR_AbstractMethod( "glFogf" ) )
   RETURN NIL

    
METHOD glFogfv_3(l_pname, l_params, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glFogfv" ) )
   RETURN NIL

    
METHOD glFogfv_2(l_pname, l_params) CLASS GL10
   Break( JR_AbstractMethod( "glFogfv" ) )
   RETURN NIL

    
METHOD glFrontFace_1(l_mode) CLASS GL10
   Break( JR_AbstractMethod( "glFrontFace" ) )
   RETURN NIL

    
METHOD glFrustumf_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) CLASS GL10
   Break( JR_AbstractMethod( "glFrustumf" ) )
   RETURN NIL

    
METHOD glGenTextures_3(l_n, l_textures, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glGenTextures" ) )
   RETURN NIL

    
METHOD glGenTextures_2(l_n, l_textures) CLASS GL10
   Break( JR_AbstractMethod( "glGenTextures" ) )
   RETURN NIL

    
METHOD glGetError_0() CLASS GL10
   Break( JR_AbstractMethod( "glGetError" ) )
   RETURN NIL

    
METHOD glGetIntegerv_3(l_pname, l_params, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glGetIntegerv" ) )
   RETURN NIL

    
METHOD glGetIntegerv_2(l_pname, l_params) CLASS GL10
   Break( JR_AbstractMethod( "glGetIntegerv" ) )
   RETURN NIL

    
METHOD glGetString_1(l_name) CLASS GL10
   Break( JR_AbstractMethod( "glGetString" ) )
   RETURN NIL

    
METHOD glHint_2(l_target, l_mode) CLASS GL10
   Break( JR_AbstractMethod( "glHint" ) )
   RETURN NIL

    
METHOD glLightModelf_2(l_pname, l_param) CLASS GL10
   Break( JR_AbstractMethod( "glLightModelf" ) )
   RETURN NIL

    
METHOD glLightModelfv_3(l_pname, l_params, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glLightModelfv" ) )
   RETURN NIL

    
METHOD glLightModelfv_2(l_pname, l_params) CLASS GL10
   Break( JR_AbstractMethod( "glLightModelfv" ) )
   RETURN NIL

    
METHOD glLightf_3(l_light, l_pname, l_param) CLASS GL10
   Break( JR_AbstractMethod( "glLightf" ) )
   RETURN NIL

    
METHOD glLightfv_4(l_light, l_pname, l_params, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glLightfv" ) )
   RETURN NIL

    
METHOD glLightfv_3(l_light, l_pname, l_params) CLASS GL10
   Break( JR_AbstractMethod( "glLightfv" ) )
   RETURN NIL

    
METHOD glLineWidth_1(l_width) CLASS GL10
   Break( JR_AbstractMethod( "glLineWidth" ) )
   RETURN NIL

    
METHOD glLoadIdentity_0() CLASS GL10
   Break( JR_AbstractMethod( "glLoadIdentity" ) )
   RETURN NIL

    
METHOD glLoadMatrixf_2(l_m, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glLoadMatrixf" ) )
   RETURN NIL

    
METHOD glLoadMatrixf_1(l_m) CLASS GL10
   Break( JR_AbstractMethod( "glLoadMatrixf" ) )
   RETURN NIL

    
METHOD glLogicOp_1(l_opcode) CLASS GL10
   Break( JR_AbstractMethod( "glLogicOp" ) )
   RETURN NIL

    
METHOD glMaterialf_3(l_face, l_pname, l_param) CLASS GL10
   Break( JR_AbstractMethod( "glMaterialf" ) )
   RETURN NIL

    
METHOD glMaterialfv_4(l_face, l_pname, l_params, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glMaterialfv" ) )
   RETURN NIL

    
METHOD glMaterialfv_3(l_face, l_pname, l_params) CLASS GL10
   Break( JR_AbstractMethod( "glMaterialfv" ) )
   RETURN NIL

    
METHOD glMatrixMode_1(l_mode) CLASS GL10
   Break( JR_AbstractMethod( "glMatrixMode" ) )
   RETURN NIL

    
METHOD glMultMatrixf_2(l_m, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glMultMatrixf" ) )
   RETURN NIL

    
METHOD glMultMatrixf_1(l_m) CLASS GL10
   Break( JR_AbstractMethod( "glMultMatrixf" ) )
   RETURN NIL

    
METHOD glMultiTexCoord4f_5(l_target, l_s, l_t, l_r, l_q) CLASS GL10
   Break( JR_AbstractMethod( "glMultiTexCoord4f" ) )
   RETURN NIL

    
METHOD glNormal3f_3(l_nx, l_ny, l_nz) CLASS GL10
   Break( JR_AbstractMethod( "glNormal3f" ) )
   RETURN NIL

    
METHOD glNormalPointer_3(l_type, l_stride, l_pointer) CLASS GL10
   Break( JR_AbstractMethod( "glNormalPointer" ) )
   RETURN NIL

    
METHOD glOrthof_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) CLASS GL10
   Break( JR_AbstractMethod( "glOrthof" ) )
   RETURN NIL

    
METHOD glPixelStorei_2(l_pname, l_param) CLASS GL10
   Break( JR_AbstractMethod( "glPixelStorei" ) )
   RETURN NIL

    
METHOD glPointSize_1(l_size) CLASS GL10
   Break( JR_AbstractMethod( "glPointSize" ) )
   RETURN NIL

    
METHOD glPolygonOffset_2(l_factor, l_units) CLASS GL10
   Break( JR_AbstractMethod( "glPolygonOffset" ) )
   RETURN NIL

    
METHOD glPopMatrix_0() CLASS GL10
   Break( JR_AbstractMethod( "glPopMatrix" ) )
   RETURN NIL

    
METHOD glPushMatrix_0() CLASS GL10
   Break( JR_AbstractMethod( "glPushMatrix" ) )
   RETURN NIL

    
METHOD glReadPixels_7(l_x, l_y, l_width, l_height, l_format, l_type, l_pixels) CLASS GL10
   Break( JR_AbstractMethod( "glReadPixels" ) )
   RETURN NIL

    
METHOD glRotatef_4(l_angle, l_x, l_y, l_z) CLASS GL10
   Break( JR_AbstractMethod( "glRotatef" ) )
   RETURN NIL

    
METHOD glRotatex_4(l_angle, l_x, l_y, l_z) CLASS GL10
   Break( JR_AbstractMethod( "glRotatex" ) )
   RETURN NIL

    
METHOD glSampleCoverage_2(l_value, l_invert) CLASS GL10
   Break( JR_AbstractMethod( "glSampleCoverage" ) )
   RETURN NIL

    
METHOD glScalef_3(l_x, l_y, l_z) CLASS GL10
   Break( JR_AbstractMethod( "glScalef" ) )
   RETURN NIL

    
METHOD glScalex_3(l_x, l_y, l_z) CLASS GL10
   Break( JR_AbstractMethod( "glScalex" ) )
   RETURN NIL

    
METHOD glScissor_4(l_x, l_y, l_width, l_height) CLASS GL10
   Break( JR_AbstractMethod( "glScissor" ) )
   RETURN NIL

    
METHOD glShadeModel_1(l_mode) CLASS GL10
   Break( JR_AbstractMethod( "glShadeModel" ) )
   RETURN NIL

    
METHOD glStencilFunc_3(l_func, l_ref, l_mask) CLASS GL10
   Break( JR_AbstractMethod( "glStencilFunc" ) )
   RETURN NIL

    
METHOD glStencilMask_1(l_mask) CLASS GL10
   Break( JR_AbstractMethod( "glStencilMask" ) )
   RETURN NIL

    
METHOD glStencilOp_3(l_fail, l_zfail, l_zpass) CLASS GL10
   Break( JR_AbstractMethod( "glStencilOp" ) )
   RETURN NIL

    
METHOD glTexCoordPointer_4(l_size, l_type, l_stride, l_pointer) CLASS GL10
   Break( JR_AbstractMethod( "glTexCoordPointer" ) )
   RETURN NIL

    
METHOD glTexEnvf_3(l_target, l_pname, l_param) CLASS GL10
   Break( JR_AbstractMethod( "glTexEnvf" ) )
   RETURN NIL

    
METHOD glTexEnvfv_4(l_target, l_pname, l_params, l_offset) CLASS GL10
   Break( JR_AbstractMethod( "glTexEnvfv" ) )
   RETURN NIL

    
METHOD glTexEnvfv_3(l_target, l_pname, l_params) CLASS GL10
   Break( JR_AbstractMethod( "glTexEnvfv" ) )
   RETURN NIL

    
METHOD glTexImage2D_9(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels) CLASS GL10
   Break( JR_AbstractMethod( "glTexImage2D" ) )
   RETURN NIL

    
METHOD glTexParameterf_3(l_target, l_pname, l_param) CLASS GL10
   Break( JR_AbstractMethod( "glTexParameterf" ) )
   RETURN NIL

    
METHOD glTexParameteri_3(l_target, l_pname, l_param) CLASS GL10
   Break( JR_AbstractMethod( "glTexParameteri" ) )
   RETURN NIL

    
METHOD glTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels) CLASS GL10
   Break( JR_AbstractMethod( "glTexSubImage2D" ) )
   RETURN NIL

    
METHOD glTranslatef_3(l_x, l_y, l_z) CLASS GL10
   Break( JR_AbstractMethod( "glTranslatef" ) )
   RETURN NIL

    
METHOD glVertexPointer_4(l_size, l_type, l_stride, l_pointer) CLASS GL10
   Break( JR_AbstractMethod( "glVertexPointer" ) )
   RETURN NIL

    
METHOD glViewport_4(l_x, l_y, l_width, l_height) CLASS GL10
   Break( JR_AbstractMethod( "glViewport" ) )
   RETURN NIL

    
METHOD glBegin_1(l_i) CLASS GL10
   Break( JR_AbstractMethod( "glBegin" ) )
   RETURN NIL

    
METHOD glEnd_0() CLASS GL10
   Break( JR_AbstractMethod( "glEnd" ) )
   RETURN NIL

    
METHOD glVertex3f_3(l_f, l_f2, l_f3) CLASS GL10
   Break( JR_AbstractMethod( "glVertex3f" ) )
   RETURN NIL

    
METHOD glPolygonMode_2(l_i, l_i1) CLASS GL10
   Break( JR_AbstractMethod( "glPolygonMode" ) )
   RETURN NIL



