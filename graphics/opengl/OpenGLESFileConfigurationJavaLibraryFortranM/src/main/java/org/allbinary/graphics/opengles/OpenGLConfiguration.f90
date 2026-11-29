!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.graphics.opengles
module OpenGLConfiguration_m
  use JR_m
  use Closeable_m
  use DataInputStream_m
  use InputStream_m
  use OutputStream_m
  use TsUtil_m
  use AbDataOutputStream_m
  use FileStreamFactory_m
  use StreamUtil_m
  use FileFactory_m
  use CommonStrings_m
  use StringMaker_m
  use StringUtil_m
  use LogUtil_m
  use PreLogUtil_m
  use ChangedGameFeatureListener_m
  use Feature_m
  use Features_m
  use MainFeatureFactory_m
  use NullUtil_m
  use NullCloseable_m
  use OpenGLFeatureFactory_m
  use OpenGLFeature_m
  implicit none

  type, extends(JObject) :: OpenGLConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_FILE
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(TsUtil), pointer :: f_tsUtil => null()
    logical :: f_opengl = .false.
    class(OpenGLFeature), pointer :: f_type => null()
    class(OpenGLFeature), pointer :: f_imageColor => null()
    class(OpenGLFeature), pointer :: f_color => null()
    class(OpenGLFeature), pointer :: f_versionSelector => null()
  contains
    procedure :: jm_read_0 => OpenGLConfiguration_jm_read_0
    procedure :: jm_write_0 => OpenGLConfiguration_jm_write_0
    procedure :: jm_init_0 => OpenGLConfiguration_jm_init_0
    procedure :: jm_update_2 => OpenGLConfiguration_jm_update_2
    procedure :: jm_setOpenGL_1 => OpenGLConfiguration_jm_setOpenGL_1
    procedure :: jm_isOpenGL_0 => OpenGLConfiguration_jm_isOpenGL_0
    procedure :: jm_setImageColor_1 => OpenGLConfiguration_jm_setImageColor_1
    procedure :: jm_getImageColor_0 => OpenGLConfiguration_jm_getImageColor_0
    procedure :: jm_setColor_1 => OpenGLConfiguration_jm_setColor_1
    procedure :: jm_getColor_0 => OpenGLConfiguration_jm_getColor_0
    procedure :: jm_setVersionSelector_1 => OpenGLConfiguration_jm_setVersionSelector_1
    procedure :: jm_getVersionSelector_0 => OpenGLConfiguration_jm_getVersionSelector_0
    procedure :: jm_setType_1 => OpenGLConfiguration_jm_setType_1
    procedure :: jm_getType_0 => OpenGLConfiguration_jm_getType_0
    procedure :: jm_toString_0 => OpenGLConfiguration_jm_toString_0
  end type

  class(JObject), pointer, save :: OpenGLConfiguration_jcell_instance => null()
  logical, save :: OpenGLConfiguration_jset_instance = .false.

contains

  function OpenGLConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLConfiguration)
      jresult => object
    end select
  end function

  function OpenGLConfiguration_jstatic_instance() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. OpenGLConfiguration_jset_instance) then
      OpenGLConfiguration_jset_instance = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    OpenGLConfiguration_jcell_instance => jtemp1%f_NULL_OBJECT
    end if
    jresult => OpenGLConfiguration_jcell_instance
  end function

  subroutine OpenGLConfiguration_jsetstatic_instance(jvalue)
    class(JObject), target, optional :: jvalue
    OpenGLConfiguration_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLConfiguration_jcell_instance => jvalue
    else
      OpenGLConfiguration_jcell_instance => null()
    end if
  end subroutine

  recursive function OpenGLConfiguration_jnew_0() result(this)
    class(OpenGLConfiguration), pointer :: this
    class(FileFactory), pointer :: jtemp7
    class(OpenGLFeatureFactory), pointer :: jtemp3
    class(OpenGLFeatureFactory), pointer :: jtemp4
    class(OpenGLFeatureFactory), pointer :: jtemp5
    class(OpenGLFeatureFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OpenGLConfiguration'
    this%f_FILE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_FILE = 'OpenGLConfiguration.dat'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_tsUtil => TsUtil_jm_getInstance_0()
    this%f_opengl = .false.
    jtemp3 => OpenGLFeatureFactory_jm_getInstance_0()
    this%f_type => jtemp3%f_OPENGL_AS_GAME_THREAD
    jtemp4 => OpenGLFeatureFactory_jm_getInstance_0()
    this%f_imageColor => jtemp4%f_IMAGE_COLOR_DEPTH_4444
    jtemp5 => OpenGLFeatureFactory_jm_getInstance_0()
    this%f_color => jtemp5%f_IMAGE_COLOR_DEPTH_4444
    jtemp6 => OpenGLFeatureFactory_jm_getInstance_0()
    this%f_versionSelector => jtemp6%f_OPENGL_AUTO_SELECT
        continue ! try
            jtemp7 => FileFactory_jm_getInstance_0()
            if (jtemp7%jm_isFile_1(this%f_FILE)) then
                call this%jm_read_0()
            else
                call this%jm_write_0()
            end if
  end function

  recursive function OpenGLConfiguration_jm_getInstance_0() result(jresult)
    class(OpenGLConfiguration), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(OpenGLConfiguration_jstatic_instance(), jtemp2%f_NULL_OBJECT)) then
            call OpenGLConfiguration_jsetstatic_instance(OpenGLConfiguration_jnew_0())
        end if
        jresult => OpenGLConfiguration_jcast(OpenGLConfiguration_jstatic_instance())
        return
  end function

  recursive subroutine OpenGLConfiguration_jm_read_0(this)
    class(OpenGLConfiguration), target :: this
    class(OpenGLFeatureFactory), pointer :: j_openGLFeatureFactory
    class(FileStreamFactory), pointer :: j_fileInputStreamFactory
    class(InputStream), pointer :: j_fileInputStream
    class(DataInputStream), pointer :: j_dataInputStream
    integer(4) :: j_openGLValue
    character(len=:), allocatable :: j_version
    character(len=:), allocatable :: j_type
    character(len=:), allocatable :: j_imageColor
    character(len=:), allocatable :: j_color
    class(StringUtil), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_openGLFeatureFactory => OpenGLFeatureFactory_jm_getInstance_0()
        j_fileInputStreamFactory => FileStreamFactory_jm_getInstance_0()
        jtemp8 => StringUtil_jm_getInstance_0()
        j_fileInputStream => j_fileInputStreamFactory%jm_getFileInputStreamInstance_2(jtemp8%f_EMPTY_STRING, this%f_FILE)
        j_dataInputStream => DataInputStream_jnew_1(j_fileInputStream)
        j_openGLValue = j_dataInputStream%jm_readInt_0()
        if ((j_openGLValue == 0)) then
            call this%jm_setOpenGL_1(.false.)
        else if ((j_openGLValue == 1)) then
            call this%jm_setOpenGL_1(.true.)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_version = j_dataInputStream%jm_readUTF_0()
        if ((this%f_tsUtil%jm_compareTo_2(j_version, j_openGLFeatureFactory%f_OPENGL_AUTO_SELECT%jm_getName_0()) == 0)) then
            call this%jm_setVersionSelector_1(j_openGLFeatureFactory%f_OPENGL_AUTO_SELECT)
        else if ((this%f_tsUtil%jm_compareTo_2(j_version, j_openGLFeatureFactory%f_OPENGL_MINIMUM%jm_getName_0()) == 0)) then
            call this%jm_setVersionSelector_1(j_openGLFeatureFactory%f_OPENGL_MINIMUM)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_type = j_dataInputStream%jm_readUTF_0()
        if ((this%f_tsUtil%jm_compareTo_2(j_type, j_openGLFeatureFactory%f_OPENGL_AS_GAME_THREAD%jm_getName_0()) == 0)) then
            call this%jm_setType_1(j_openGLFeatureFactory%f_OPENGL_AS_GAME_THREAD)
        else if ((this%f_tsUtil%jm_compareTo_2(j_type, j_openGLFeatureFactory%f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS%jm_getName_0()) == 0)) then
            call this%jm_setType_1(j_openGLFeatureFactory%f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_imageColor = j_dataInputStream%jm_readUTF_0()
        if ((this%f_tsUtil%jm_compareTo_2(j_imageColor, j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_4444%jm_getName_0()) == 0)) then
            call this%jm_setImageColor_1(j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_4444)
        else if ((this%f_tsUtil%jm_compareTo_2(j_imageColor, j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_4444%jm_getName_0()) == 0)) then
            call this%jm_setImageColor_1(j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_4444)
        else if ((this%f_tsUtil%jm_compareTo_2(j_imageColor, j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_4444%jm_getName_0()) == 0)) then
            call this%jm_setImageColor_1(j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_4444)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_color = j_dataInputStream%jm_readUTF_0()
        if ((this%f_tsUtil%jm_compareTo_2(j_color, j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_4444%jm_getName_0()) == 0)) then
            call this%jm_setColor_1(j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_4444)
        else if ((this%f_tsUtil%jm_compareTo_2(j_color, j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_565%jm_getName_0()) == 0)) then
            call this%jm_setColor_1(j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_565)
        else if ((this%f_tsUtil%jm_compareTo_2(j_color, j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_8888%jm_getName_0()) == 0)) then
            call this%jm_setColor_1(j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_8888)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        call PreLogUtil_jm_put_3(('Read Configuration: ' // this%jm_toString_0()), this, 'read')
  end subroutine

  recursive subroutine OpenGLConfiguration_jm_write_0(this)
    class(OpenGLConfiguration), target :: this
    class(JObject), pointer :: j_closeable
    class(FileStreamFactory), pointer :: j_fileInputStreamFactory
    class(OutputStream), pointer :: j_fileOutputStream
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    class(StreamUtil), pointer :: jtemp9
    class(StringUtil), pointer :: jtemp10
    class(OpenGLFeature), pointer :: jtemp11
    class(OpenGLFeature), pointer :: jtemp12
    class(OpenGLFeature), pointer :: jtemp13
    class(OpenGLFeature), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_closeable => NullCloseable_jstatic_NULL_CLOSEABLE()
        continue ! try
            call PreLogUtil_jm_put_3(('Write Configuration: ' // this%jm_toString_0()), this, 'write')
            j_fileInputStreamFactory => FileStreamFactory_jm_getInstance_0()
            jtemp10 => StringUtil_jm_getInstance_0()
            j_fileOutputStream => j_fileInputStreamFactory%jm_getFileOutputStreamInstance_2(jtemp10%f_EMPTY_STRING, this%f_FILE)
            j_dataOutputStream => AbDataOutputStream_jnew_1(j_fileOutputStream)
            j_closeable => j_dataOutputStream
            if (this%jm_isOpenGL_0()) then
                call j_dataOutputStream%jm_writeInt_1(1)
            else
                call j_dataOutputStream%jm_writeInt_1(0)
            end if
            jtemp11 => this%jm_getVersionSelector_0()
            call j_dataOutputStream%jm_writeUTF_1(jtemp11%jm_getName_0())
            jtemp12 => this%jm_getType_0()
            call j_dataOutputStream%jm_writeUTF_1(jtemp12%jm_getName_0())
            jtemp13 => this%jm_getImageColor_0()
            call j_dataOutputStream%jm_writeUTF_1(jtemp13%jm_getName_0())
            jtemp14 => this%jm_getColor_0()
            call j_dataOutputStream%jm_writeUTF_1(jtemp14%jm_getName_0())
            call j_dataOutputStream%jm_flush_0()
            jtemp9 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp9%jm_close_1(j_closeable)
  end subroutine

  recursive subroutine OpenGLConfiguration_jm_init_0(this)
    class(OpenGLConfiguration), target :: this
    class(Features), pointer :: j_features
    class(OpenGLFeatureFactory), pointer :: j_openGLFeatureFactory
    class(ChangedGameFeatureListener), pointer :: jtemp15
    class(MainFeatureFactory), pointer :: jtemp16
    class(OpenGLFeatureFactory), pointer :: jtemp17
    class(OpenGLFeatureFactory), pointer :: jtemp18
    class(OpenGLFeatureFactory), pointer :: jtemp19
    logical :: jsc_N75891
    logical :: jsc_N76150
    logical :: jsc_N76154
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_features => Features_jm_getInstance_0()
        jtemp16 => MainFeatureFactory_jm_getInstance_0()
        jtemp15 => ChangedGameFeatureListener_jm_getInstance_0()
        if (jtemp15%jm_isChangedFeature_1(jtemp16%f_STATIC)) then
            j_openGLFeatureFactory => OpenGLFeatureFactory_jm_getInstance_0()
            if (this%jm_isOpenGL_0()) then
                jsc_N76154 = j_features%jm_isFeature_1(j_openGLFeatureFactory%f_OPENGL_2D)
                if (.not. jsc_N76154) then
                    jsc_N76154 = j_features%jm_isFeature_1(j_openGLFeatureFactory%f_OPENGL_3D)
                end if
                jsc_N76150 = jsc_N76154
                if (.not. jsc_N76150) then
                    jsc_N76150 = j_features%jm_isFeature_1(j_openGLFeatureFactory%f_OPENGL_2D_AND_3D)
                end if
                if (jsc_N76150) then
                    jtemp18 => OpenGLFeatureFactory_jm_getInstance_0()
                    if ((.not. j_features%jm_isDefault_1(jtemp18%f_OPENGL))) then
                        call this%f_logUtil%jm_putF_3('Turning on OpenGL as Default', this, this%f_commonStrings%f_INIT)
                        jtemp19 => OpenGLFeatureFactory_jm_getInstance_0()
                        call j_features%jm_addDefault_1(jtemp19%f_OPENGL)
                        call this%f_logUtil%jm_putF_3(('Using OpenGL Type Feature: ' // JR_toString(this%jm_getType_0())), this, this%f_commonStrings%f_INIT)
                        call j_features%jm_addDefault_1(this%jm_getType_0())
                        call this%f_logUtil%jm_putF_3(('Using OpenGL ImageColor Feature: ' // JR_toString(this%jm_getImageColor_0())), this, this%f_commonStrings%f_INIT)
                        call j_features%jm_addDefault_1(this%jm_getImageColor_0())
                        call this%f_logUtil%jm_putF_3(('Using OpenGL Color Feature: ' // JR_toString(this%jm_getColor_0())), this, this%f_commonStrings%f_INIT)
                        call j_features%jm_addDefault_1(this%jm_getColor_0())
                        call this%f_logUtil%jm_putF_3(('Using OpenGL Version Selector Feature: ' // JR_toString(this%jm_getVersionSelector_0())), this, this%f_commonStrings%f_INIT)
                        call j_features%jm_addDefault_1(this%jm_getVersionSelector_0())
                    end if
                else
                    call this%f_logUtil%jm_putF_3('OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)', this, this%f_commonStrings%f_INIT)
                end if
            else
                call this%f_logUtil%jm_putF_3('OpenGL is Off', this, this%f_commonStrings%f_INIT)
            end if
        else
            jsc_N75891 = this%jm_isOpenGL_0()
            if (jsc_N75891) then
                jtemp17 => OpenGLFeatureFactory_jm_getInstance_0()
                jsc_N75891 = (.not. j_features%jm_isDefault_1(jtemp17%f_OPENGL))
            end if
            if (jsc_N75891) then
                call PreLogUtil_jm_put_3('OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)', this, this%f_commonStrings%f_INIT)
            end if
        end if
        call PreLogUtil_jm_put_3(this%jm_toString_0(), this, this%f_commonStrings%f_INIT)
  end subroutine

  recursive subroutine OpenGLConfiguration_jm_update_2(this, j_gameFeature, j_colorLocked)
    class(OpenGLConfiguration), target :: this
    class(Feature), target, optional :: j_gameFeature
    logical, value :: j_colorLocked
    class(Features), pointer :: j_features
    class(OpenGLFeatureFactory), pointer :: j_openGLFeatureFactory
    logical :: j_modified
    logical :: jsc_N77350
    logical :: jsc_N77556
    logical :: jsc_N77560
    logical :: jsc_N78037
    logical :: jsc_N78041
    logical :: jsc_N78277
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_features => Features_jm_getInstance_0()
        j_openGLFeatureFactory => OpenGLFeatureFactory_jm_getInstance_0()
        j_modified = .false.
        if (JR_same(j_gameFeature, j_openGLFeatureFactory%f_OPENGL)) then
            if (j_features%jm_isFeature_1(j_gameFeature)) then
                if ((.not. this%jm_isOpenGL_0())) then
                    call this%jm_setOpenGL_1(.true.)
                    j_modified = .true.
                end if
            else
                if (this%jm_isOpenGL_0()) then
                    call this%jm_setOpenGL_1(.false.)
                    j_modified = .true.
                end if
            end if
        end if
        jsc_N77350 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        if (.not. jsc_N77350) then
            jsc_N77350 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_OPENGL_AS_GAME_THREAD)
        end if
        if (jsc_N77350) then
            if (j_features%jm_isFeature_1(j_gameFeature)) then
                if ((.not. JR_same(j_gameFeature, this%jm_getType_0()))) then
                    call this%jm_setType_1(OpenGLFeature_jcast(j_gameFeature))
                    j_modified = .true.
                end if
            end if
        end if
        jsc_N77560 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_4444)
        if (.not. jsc_N77560) then
            jsc_N77560 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_565)
        end if
        jsc_N77556 = jsc_N77560
        if (.not. jsc_N77556) then
            jsc_N77556 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_8888)
        end if
        if (jsc_N77556) then
            if (j_features%jm_isFeature_1(j_gameFeature)) then
                if ((.not. JR_same(this%jm_getImageColor_0(), j_gameFeature))) then
                    call this%jm_setImageColor_1(OpenGLFeature_jcast(j_gameFeature))
                    if (j_colorLocked) then
                        if (JR_same(j_gameFeature, j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_4444)) then
                            call this%jm_setColor_1(j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_4444)
                        else if (JR_same(j_gameFeature, j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_565)) then
                            call this%jm_setColor_1(j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_565)
                        else if (JR_same(j_gameFeature, j_openGLFeatureFactory%f_IMAGE_COLOR_DEPTH_8888)) then
                            call this%jm_setColor_1(j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_8888)
                        end if
                    end if
                    j_modified = .true.
                end if
            end if
        end if
        jsc_N78041 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_4444)
        if (.not. jsc_N78041) then
            jsc_N78041 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_565)
        end if
        jsc_N78037 = jsc_N78041
        if (.not. jsc_N78037) then
            jsc_N78037 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_OPENGL_COLOR_DEPTH_8888)
        end if
        if (jsc_N78037) then
            if (j_features%jm_isFeature_1(j_gameFeature)) then
                if ((.not. JR_same(this%jm_getColor_0(), j_gameFeature))) then
                    call this%jm_setColor_1(OpenGLFeature_jcast(j_gameFeature))
                    j_modified = .true.
                end if
            end if
        end if
        jsc_N78277 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_OPENGL_AUTO_SELECT)
        if (.not. jsc_N78277) then
            jsc_N78277 = JR_same(j_gameFeature, j_openGLFeatureFactory%f_OPENGL_MINIMUM)
        end if
        if (jsc_N78277) then
            if (j_features%jm_isFeature_1(j_gameFeature)) then
                call this%jm_setVersionSelector_1(OpenGLFeature_jcast(j_gameFeature))
            end if
            j_modified = .true.
        end if
        if (j_modified) then
            call this%jm_write_0()
        end if
  end subroutine

  recursive subroutine OpenGLConfiguration_jm_setOpenGL_1(this, j_opengl)
    class(OpenGLConfiguration), target :: this
    logical, value :: j_opengl
        this%f_opengl = j_opengl
  end subroutine

  recursive function OpenGLConfiguration_jm_isOpenGL_0(this) result(jresult)
    class(OpenGLConfiguration), target :: this
    logical :: jresult
        jresult = this%f_opengl
        return
  end function

  recursive subroutine OpenGLConfiguration_jm_setImageColor_1(this, j_imageColor)
    class(OpenGLConfiguration), target :: this
    class(OpenGLFeature), target, optional :: j_imageColor
        this%f_imageColor => j_imageColor
  end subroutine

  recursive function OpenGLConfiguration_jm_getImageColor_0(this) result(jresult)
    class(OpenGLConfiguration), target :: this
    class(OpenGLFeature), pointer :: jresult
        jresult => this%f_imageColor
        return
  end function

  recursive subroutine OpenGLConfiguration_jm_setColor_1(this, j_color)
    class(OpenGLConfiguration), target :: this
    class(OpenGLFeature), target, optional :: j_color
        this%f_color => j_color
  end subroutine

  recursive function OpenGLConfiguration_jm_getColor_0(this) result(jresult)
    class(OpenGLConfiguration), target :: this
    class(OpenGLFeature), pointer :: jresult
        jresult => this%f_color
        return
  end function

  recursive subroutine OpenGLConfiguration_jm_setVersionSelector_1(this, j_versionSelector)
    class(OpenGLConfiguration), target :: this
    class(OpenGLFeature), target, optional :: j_versionSelector
        this%f_versionSelector => j_versionSelector
  end subroutine

  recursive function OpenGLConfiguration_jm_getVersionSelector_0(this) result(jresult)
    class(OpenGLConfiguration), target :: this
    class(OpenGLFeature), pointer :: jresult
        jresult => this%f_versionSelector
        return
  end function

  recursive subroutine OpenGLConfiguration_jm_setType_1(this, j_type)
    class(OpenGLConfiguration), target :: this
    class(OpenGLFeature), target, optional :: j_type
        this%f_type => j_type
  end subroutine

  recursive function OpenGLConfiguration_jm_getType_0(this) result(jresult)
    class(OpenGLConfiguration), target :: this
    class(OpenGLFeature), pointer :: jresult
        jresult => this%f_type
        return
  end function

  recursive function OpenGLConfiguration_jm_toString_0(this) result(jresult)
    class(OpenGLConfiguration), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringUtil), pointer :: j_stringUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        j_stringUtil => StringUtil_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(' isOpenGL: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isOpenGL_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' VersionSelector: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_stringUtil%jm_toString_1(this%jm_getVersionSelector_0()))
        jdiscardRef => j_stringBuffer%jm_append_1(' Type: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_stringUtil%jm_toString_1(this%jm_getType_0()))
        jdiscardRef => j_stringBuffer%jm_append_1(' Image Color: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_stringUtil%jm_toString_1(this%jm_getImageColor_0()))
        jdiscardRef => j_stringBuffer%jm_append_1(' Color: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_stringUtil%jm_toString_1(this%jm_getColor_0()))
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module OpenGLConfiguration_m

