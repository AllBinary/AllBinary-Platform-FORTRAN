! Generated Code Do Not Modify
! package org.allbinary.graphics.opengles
module OpenGLUtil_m
  use JR_m
  use GL10_m
  use Image_m
  use LoadTextures_m
  use OpenGLESGraphics_m
  use ProgressCanvas_m
  use ProgressCanvasFactory_m
  use CanvasStrings_m
  use DisplayInfoSingleton_m
  use RendererStrings_m
  use PreResourceImageUtil_m
  use OpenGLESImage_m
  use OpenGLImageCache_m
  use OpenGLImageCacheFactory_m
  use LogUtil_m
  use PreLogUtil_m
  use CommonLabels_m
  use CommonStrings_m
  use SynchObject_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use OpenGLCapabilities_m
  use OpenGLLogUtil_m
  implicit none

  type, extends(JObject) :: OpenGLUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(RendererStrings), pointer :: f_renderStrings => null()
    class(CanvasStrings), pointer :: f_canvasStrings => null()
    class(DisplayInfoSingleton), pointer :: f_displayInfoSingleton => null()
    class(PreResourceImageUtil), pointer :: f_preResourceImageUtil => null()
    class(SynchObject), pointer :: f_lockObject => null()
    class(SynchObject), pointer :: f_anyType => null()
    class(BasicArrayList), pointer :: f_list => null()
    class(BasicArrayList), pointer :: f_runnableList => null()
    logical :: f_created = .false.
    logical :: f_surfaceCreatedAndInitialized = .false.
  contains
    procedure :: jm_onSurfaceCreated_1 => OpenGLUtil_jm_onSurfaceCreated_1
    procedure :: jm_onSurfaceCreated_2 => OpenGLUtil_jm_onSurfaceCreated_2
    procedure :: jm_onSurfaceChanged_2 => OpenGLUtil_jm_onSurfaceChanged_2
    procedure :: jm_addImage_1 => OpenGLUtil_jm_addImage_1
    procedure :: jm_clear_0 => OpenGLUtil_jm_clear_0
    procedure :: jm_addRunnable_1 => OpenGLUtil_jm_addRunnable_1
    procedure :: jm_processRunnables_0 => OpenGLUtil_jm_processRunnables_0
    procedure :: jm_set_1 => OpenGLUtil_jm_set_1
  end type

  class(OpenGLUtil), pointer, save :: OpenGLUtil_jcell_instance => null()
  logical, save :: OpenGLUtil_jset_instance = .false.

contains

  function OpenGLUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLUtil)
      jresult => object
    end select
  end function

  function OpenGLUtil_jstatic_instance() result(jresult)
    class(OpenGLUtil), pointer :: jresult
    if (.not. OpenGLUtil_jset_instance) then
      OpenGLUtil_jset_instance = .true.
      OpenGLUtil_jcell_instance => OpenGLUtil_jnew_0()
    end if
    jresult => OpenGLUtil_jcell_instance
  end function

  subroutine OpenGLUtil_jsetstatic_instance(jvalue)
    class(OpenGLUtil), target, optional :: jvalue
    OpenGLUtil_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLUtil_jcell_instance => jvalue
    else
      OpenGLUtil_jcell_instance => null()
    end if
  end subroutine

  function OpenGLUtil_jnew_0() result(this)
    class(OpenGLUtil), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_renderStrings => RendererStrings_jm_getInstance_0()
    this%f_canvasStrings => CanvasStrings_jm_getInstance_0()
    this%f_displayInfoSingleton => DisplayInfoSingleton_jm_getInstance_0()
    this%f_preResourceImageUtil => PreResourceImageUtil_jm_getInstance_0()
    this%f_lockObject => SynchObject_jnew_0()
    this%f_anyType => SynchObject_jnew_0()
    this%f_list => BasicArrayListD_jnew_0()
    this%f_runnableList => BasicArrayListD_jnew_0()
    this%f_created = .false.
    this%f_surfaceCreatedAndInitialized = .false.
  end function

  recursive function OpenGLUtil_jm_getInstance_0() result(jresult)
    class(OpenGLUtil), pointer :: jresult
        jresult => OpenGLUtil_jstatic_instance()
        return
  end function

  recursive subroutine OpenGLUtil_jm_onSurfaceCreated_1(this, j_gl)
    class(OpenGLUtil), target :: this
    class(GL10), target, optional :: j_gl
    class(CommonLabels), pointer :: jtemp1
    class(OpenGLCapabilities), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((.not. this%f_created)) then
                this%f_created = .true.
                jtemp1 => CommonLabels_jm_getInstance_0()
                jtemp2 => OpenGLCapabilities_jm_getInstance_0()
                call PreLogUtil_jm_put_3((jtemp1%f_START_LABEL // jtemp2%jm_toString_0()), this, this%f_renderStrings%f_ON_SURFACE_CREATED)
            end if
  end subroutine

  recursive subroutine OpenGLUtil_jm_onSurfaceCreated_2(this, j_gl, j_loadTextures)
    class(OpenGLUtil), target :: this
    class(GL10), target, optional :: j_gl
    class(LoadTextures), target, optional :: j_loadTextures
    class(OpenGLLogUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call j_loadTextures%jm_load_1(j_gl)
            jtemp3 => OpenGLLogUtil_jm_getInstance_0()
            call jtemp3%jm_logError_1(j_gl)
  end subroutine

  recursive subroutine OpenGLUtil_jm_onSurfaceChanged_2(this, j_gl, j_graphics)
    class(OpenGLUtil), target :: this
    class(GL10), target, optional :: j_gl
    class(OpenGLESGraphics), target, optional :: j_graphics
    class(ProgressCanvas), pointer :: j_progressCanvas
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_surfaceCreatedAndInitialized)) then
            call j_graphics%jm_init_0()
            this%f_surfaceCreatedAndInitialized = .true.
        end if
        call j_graphics%jm_update_0()
        j_progressCanvas => ProgressCanvasFactory_jm_getInstance_0()
        call j_progressCanvas%jm_update_1(j_graphics)
        associate (jstatic_N88056 => OpenGLImageCache_jcast(OpenGLImageCacheFactory_jm_getInstance_0()))
        call jstatic_N88056%jm_update_1(j_gl)
        end associate
        call this%jm_processRunnables_0()
        call this%jm_set_1(j_gl)
  end subroutine

  recursive function OpenGLUtil_jm_addImage_1(this, j_image) result(jresult)
    class(OpenGLUtil), target :: this
    class(Image), target, optional :: j_image
    class(Image), pointer :: jresult
    class(Image), pointer :: j_encapsulateImage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_encapsulateImage => this%f_preResourceImageUtil%jm_encapsulate_1(j_image)
        if ((.not. JR_same(j_encapsulateImage, j_image))) then
            continue ! synchronized
                jdiscardBoolean = this%f_list%jm_add_1(j_encapsulateImage)
            jresult => j_encapsulateImage
            return
        end if
        jresult => j_image
        return
  end function

  recursive subroutine OpenGLUtil_jm_clear_0(this)
    class(OpenGLUtil), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! synchronized
            call this%f_list%jm_clear_0()
  end subroutine

  recursive subroutine OpenGLUtil_jm_addRunnable_1(this, j_runnable)
    class(OpenGLUtil), target :: this
    class(JObject), target, optional :: j_runnable
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! synchronized
            if ((.not. this%f_runnableList%jm_contains_1(j_runnable))) then
                jdiscardBoolean = this%f_runnableList%jm_add_1(j_runnable)
                call this%f_displayInfoSingleton%jm_add_1(this%f_canvasStrings%f_SCALED_IMAGES)
            end if
  end subroutine

  recursive subroutine OpenGLUtil_jm_processRunnables_0(this)
    class(OpenGLUtil), target :: this
    class(JObject), pointer :: j_runnable
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! synchronized
            continue
            j_size = this%f_runnableList%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_runnable => this%f_runnableList%jm_get_1(j_index)
                call j_runnable%jm_run_0()
                j_index = j_index + 1
            end do
            call this%f_runnableList%jm_clear_0()
  end subroutine

  recursive subroutine OpenGLUtil_jm_set_1(this, j_gl)
    class(OpenGLUtil), target :: this
    class(GL10), target, optional :: j_gl
    integer(4) :: j_size
    class(OpenGLESImage), pointer :: j_image
    integer(4) :: j_index2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = this%f_list%jm_size_0()
        continue
        j_index2 = 0
        do while ((j_index2 < j_size))
            j_image => OpenGLESImage_jcast(this%f_list%jm_get_1(j_index2))
            call j_image%jm_set_1(j_gl)
            j_index2 = j_index2 + 1
        end do
  end subroutine
end module OpenGLUtil_m

