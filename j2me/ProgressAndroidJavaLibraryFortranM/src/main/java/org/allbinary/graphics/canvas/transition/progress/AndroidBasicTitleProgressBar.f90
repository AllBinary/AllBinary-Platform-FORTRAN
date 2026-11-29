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
! package org.allbinary.graphics.canvas.transition.progress
module AndroidBasicTitleProgressBar_m
  use JR_m
  use Graphics_m
  use Image_m
  use NullImage_m
  use Activity_m
  use AndroidUtil_m
  use GameFeatureImageCacheFactory_m
  use PreResourceImageUtil_m
  use ForcedLogUtil_m
  use ExceptionUtil_m
  use Animation_m
  use NullAnimationFactory_m
  use Features_m
  use MainFeatureFactory_m
  use BasicColor_m
  use DisplayInfoSingleton_m
  use DisplayChangeEvent_m
  use DisplayChangeEventHandler_m
  use DisplayChangeEventListener_m
  use ImageCacheFactory_m
  use ImageScaleUtil_m
  use AllBinaryEventObject_m
  use AnimationBehavior_m
  use ImageAnimation_m
  use ResourceUtil_m
  use EventStrings_m
  use ARunnable_m
  use NullRunnable_m
  use Integer_m
  use ProgressCanvas_m
  use ShowTitleProgressBarRunnable_m
  use DismissTitleProgressBarRunnable_m
  use TitleProgressBarSetProgressRunnable_m
  use TitleProgressBarPortionSetProgressRunnable_m
  use ImageCache_m
  implicit none

  type, extends(ProgressCanvas) :: AndroidBasicTitleProgressBar
    class(ARunnable), pointer :: f_showTitleProgressBarRunnable => null()
    class(ARunnable), pointer :: f_dismissTitleProgressBarRunnable => null()
    class(ARunnable), pointer :: f_titleProgressDialogPortionSetProgressRunnable => null()
    class(ARunnable), pointer :: f_titleProgressDialogSetProgressRunnable => null()
    class(Activity), pointer :: f_midletActivity => null()
    integer(4) :: f_portion = 0
    type(JRef), allocatable :: f_IMAGE_u5(:)
    class(Image), pointer :: f_image_u0 => null()
    class(Animation), pointer :: f_animation => null()
  contains
    procedure :: jm_init_0 => AndroidBasicTitleProgressBar_jm_init_0
    procedure :: jm_initActivity_1 => AndroidBasicTitleProgressBar_jm_initActivity_1
    procedure :: jm_updateCurrent_0 => AndroidBasicTitleProgressBar_jm_updateCurrent_0
    procedure :: jm_onEvent_1 => AndroidBasicTitleProgressBar_jm_onEvent_1
    procedure :: jm_onDisplayChangeEvent_1 => AndroidBasicTitleProgressBar_jm_onDisplayChangeEvent_1
    procedure :: jm_loadProgressImages_0 => AndroidBasicTitleProgressBar_jm_loadProgressImages_0
    procedure :: jm_isInitialized_0 => AndroidBasicTitleProgressBar_jm_isInitialized_0
    procedure :: jm_start_0 => AndroidBasicTitleProgressBar_jm_start_0
    procedure :: jm_end_0 => AndroidBasicTitleProgressBar_jm_end_0
    procedure :: jm_addEarlyPortion_3 => AndroidBasicTitleProgressBar_jm_addEarlyPortion_3
    procedure :: jm_addPortion_3 => AndroidBasicTitleProgressBar_jm_addPortion_3
    procedure :: jm_addNormalPortion_2 => AndroidBasicTitleProgressBar_jm_addNormalPortion_2
    procedure :: jm_setValue_1 => AndroidBasicTitleProgressBar_jm_setValue_1
    procedure :: jm_waitUntilDisplayed_0 => AndroidBasicTitleProgressBar_jm_waitUntilDisplayed_0
    procedure :: jm_setImages_3 => AndroidBasicTitleProgressBar_jm_setImages_3
    procedure :: jm_initOpenGL_1 => AndroidBasicTitleProgressBar_jm_initOpenGL_1
    procedure :: jm_update_1 => AndroidBasicTitleProgressBar_jm_update_1
    procedure :: jm_getImage_1 => AndroidBasicTitleProgressBar_jm_getImage_1
    procedure :: jm_paint2_1 => AndroidBasicTitleProgressBar_jm_paint2_1
    procedure :: jm_setBackground_1 => AndroidBasicTitleProgressBar_jm_setBackground_1
    procedure :: jm_setPortion_1 => AndroidBasicTitleProgressBar_jm_setPortion_1
    procedure :: jm_getPortion_0 => AndroidBasicTitleProgressBar_jm_getPortion_0
  end type

  ! AndroidBasicTitleProgressBar used as a DisplayChangeEventListener
  type, extends(DisplayChangeEventListener) :: AndroidBasicTitleProgressBar_jas_DisplayChangeEventListener
    class(AndroidBasicTitleProgressBar), pointer :: jtarget => null()
  contains
    procedure :: jm_onDisplayChangeEvent_1 => AndroidBasicTitleProgressBar_jas_DisplayChangeEventLis_4587c047
  end type

  character(len=:), allocatable, save :: AndroidBasicTitleProgressBar_jcell_RESOURCE
  logical, save :: AndroidBasicTitleProgressBar_jset_RESOURCE = .false.
  integer(4), save :: AndroidBasicTitleProgressBar_jcell_background
  logical, save :: AndroidBasicTitleProgressBar_jset_background = .false.

contains

  function AndroidBasicTitleProgressBar_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidBasicTitleProgressBar), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidBasicTitleProgressBar)
      jresult => object
    class is (AndroidBasicTitleProgressBar_jas_DisplayChangeEventListener)
      jresult => object%jtarget
    end select
  end function

  function AndroidBasicTitleProgressBar_jas_DisplayChangeEventLis_f178f8c4(object) result(jresult)
    class(AndroidBasicTitleProgressBar), target :: object
    class(AndroidBasicTitleProgressBar_jas_DisplayChangeEventListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AndroidBasicTitleProgressBar'
    jresult%jtarget => object
  end function

  recursive subroutine AndroidBasicTitleProgressBar_jas_DisplayChangeEventLis_4587c047(this, j_displayChangeEvent)
    class(AndroidBasicTitleProgressBar_jas_DisplayChangeEventListener), target :: this
    class(DisplayChangeEvent), target, optional :: j_displayChangeEvent
    call this%jtarget%jm_onDisplayChangeEvent_1(j_displayChangeEvent)
  end subroutine

  function AndroidBasicTitleProgressBar_jstatic_RESOURCE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AndroidBasicTitleProgressBar_jset_RESOURCE) then
      AndroidBasicTitleProgressBar_jset_RESOURCE = .true.
      AndroidBasicTitleProgressBar_jcell_RESOURCE = 'ProgressImage'
    end if
    jresult = AndroidBasicTitleProgressBar_jcell_RESOURCE
  end function

  subroutine AndroidBasicTitleProgressBar_jsetstatic_RESOURCE(jvalue)
    character(len=*), intent(in) :: jvalue
    AndroidBasicTitleProgressBar_jset_RESOURCE = .true.
    AndroidBasicTitleProgressBar_jcell_RESOURCE = jvalue
  end subroutine

  function AndroidBasicTitleProgressBar_jstatic_background() result(jresult)
    integer(4) :: jresult
    if (.not. AndroidBasicTitleProgressBar_jset_background) then
      AndroidBasicTitleProgressBar_jset_background = .true.
    end if
    jresult = AndroidBasicTitleProgressBar_jcell_background
  end function

  subroutine AndroidBasicTitleProgressBar_jsetstatic_background(jvalue)
    integer(4), value :: jvalue
    AndroidBasicTitleProgressBar_jset_background = .true.
    AndroidBasicTitleProgressBar_jcell_background = jvalue
  end subroutine

  recursive function AndroidBasicTitleProgressBar_jnew_3(j_title, j_backgroundBasicColor, j_foregroundBasicColor) result(this)
    character(len=*), intent(in) :: j_title
    class(BasicColor), target, optional :: j_backgroundBasicColor
    class(BasicColor), target, optional :: j_foregroundBasicColor
    class(AndroidBasicTitleProgressBar), pointer :: this
    integer(4) :: j_size
    integer(4) :: j_index
    class(DisplayChangeEventHandler), pointer :: jtemp2
    class(NullAnimationFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AndroidBasicTitleProgressBar'
    this%f_showTitleProgressBarRunnable => NullRunnable_jm_getInstance_0()
    this%f_dismissTitleProgressBarRunnable => NullRunnable_jm_getInstance_0()
    this%f_titleProgressDialogPortionSetProgressRunnable => NullRunnable_jm_getInstance_0()
    this%f_titleProgressDialogSetProgressRunnable => NullRunnable_jm_getInstance_0()
    this%f_midletActivity => AndroidUtil_jstatic_NULL_ACTIVITY()
    this%f_portion = 0
    this%f_IMAGE_u5 = JR_newRefArray(4)
    this%f_image_u0 => NullImage_jstatic_NULL_IMAGE()
    jtemp1 => NullAnimationFactory_jm_getFactoryInstance_0()
    this%f_animation => jtemp1%jm_getInstance_1(0)
        continue ! super()
        call this%jm_init_0()
        jtemp2 => DisplayChangeEventHandler_jm_getInstance_0()
        call jtemp2%jm_addListenerInterface_1(this)
        j_size = size(this%f_IMAGE_u5, 1)
        j_index = 0
        do while ((j_index < j_size))
            this%f_IMAGE_u5((j_index) + 1)%v => NullImage_jstatic_NULL_IMAGE()
            j_index = j_index + 1
        end do
  end function

  recursive subroutine AndroidBasicTitleProgressBar_jm_init_0(this)
    class(AndroidBasicTitleProgressBar), target :: this
    class(ResourceUtil), pointer :: jtemp3
    class(ImageCache), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((AndroidBasicTitleProgressBar_jstatic_background() /= 0)) then
                jtemp3 => ResourceUtil_jm_getInstance_0()
                call jtemp3%jm_addResource_2(AndroidBasicTitleProgressBar_jstatic_RESOURCE(), AndroidBasicTitleProgressBar_jstatic_background())
                call GameFeatureImageCacheFactory_jm_init_0()
                jtemp4 => ImageCacheFactory_jm_getInstance_0()
                this%f_image_u0 => jtemp4%jm_getWithKey_1(JR_boxString(AndroidBasicTitleProgressBar_jstatic_RESOURCE()))
            end if
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_initActivity_1(this, j_activity)
    class(AndroidBasicTitleProgressBar), target :: this
    class(Activity), target, optional :: j_activity
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((.not. JR_same(this%f_midletActivity, j_activity))) then
                this%f_midletActivity => j_activity
                this%f_showTitleProgressBarRunnable => ShowTitleProgressBarRunnable_jnew_2(this%f_midletActivity, this)
                this%f_dismissTitleProgressBarRunnable => DismissTitleProgressBarRunnable_jnew_2(this%f_midletActivity, this)
                this%f_titleProgressDialogSetProgressRunnable => TitleProgressBarSetProgressRunnable_jnew_2(this%f_midletActivity, this)
                this%f_titleProgressDialogPortionSetProgressRunnable => TitleProgressBarPortionSetProgressRunnable_jnew_2(this%f_midletActivity, this)
                call this%jm_loadProgressImages_0()
            end if
            call this%jm_updateCurrent_0()
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_updateCurrent_0(this)
    class(AndroidBasicTitleProgressBar), target :: this
    class(DisplayInfoSingleton), pointer :: j_displayInfo
    class(Image), pointer :: j_currentImage
    class(NullAnimationFactory), pointer :: jtemp5
    class(NullAnimationFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((.not. this%jm_isBackground_0())) then
                jtemp6 => NullAnimationFactory_jm_getFactoryInstance_0()
                this%f_animation => jtemp6%jm_getInstance_1(0)
            else if ((AndroidBasicTitleProgressBar_jstatic_background() /= 0)) then
                j_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
                continue
                if (j_displayInfo%jm_isPortrait_0()) then
                    j_currentImage => this%jm_getImage_1(0)
                else
                    j_currentImage => this%jm_getImage_1(2)
                end if
                if ((.not. associated(j_currentImage))) then
                    jtemp5 => NullAnimationFactory_jm_getFactoryInstance_0()
                    this%f_animation => jtemp5%jm_getInstance_1(0)
                else
                    this%f_animation => ImageAnimation_jnew_2(j_currentImage, AnimationBehavior_jm_getInstance_0())
                end if
            end if
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_onEvent_1(this, j_eventObject)
    class(AndroidBasicTitleProgressBar), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventStrings), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp7%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_onDisplayChangeEvent_1(this, j_displayChangeEvent)
    class(AndroidBasicTitleProgressBar), target :: this
    class(DisplayChangeEvent), target, optional :: j_displayChangeEvent
    class(ExceptionUtil), pointer :: jtemp8
    class(NullAnimationFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_loadProgressImages_0()
            call this%jm_updateCurrent_0()
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_loadProgressImages_0(this)
    class(AndroidBasicTitleProgressBar), target :: this
    class(DisplayInfoSingleton), pointer :: j_displayInfo
    integer(4) :: j_lastWidth
    integer(4) :: j_lastHeight
    class(ExceptionUtil), pointer :: jtemp10
    class(NullAnimationFactory), pointer :: jtemp11
    class(ExceptionUtil), pointer :: jtemp12
    class(NullAnimationFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
            j_lastWidth = j_displayInfo%jm_getLastWidth_0()
            j_lastHeight = j_displayInfo%jm_getLastHeight_0()
            if (j_displayInfo%jm_isPortraitWH_2(j_lastWidth, j_lastHeight)) then
                call this%jm_setImages_3(0, j_lastWidth, j_lastHeight)
            else
                call this%jm_setImages_3(2, j_lastWidth, j_lastHeight)
            end if
  end subroutine

  recursive function AndroidBasicTitleProgressBar_jm_isInitialized_0(this) result(jresult)
    class(AndroidBasicTitleProgressBar), target :: this
    logical :: jresult
        if ((.not. JR_same(this%f_midletActivity, AndroidUtil_jstatic_NULL_ACTIVITY()))) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine AndroidBasicTitleProgressBar_jm_start_0(this)
    class(AndroidBasicTitleProgressBar), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_START_METHOD_NAME)
            call this%ProgressCanvas%jm_start_0()
            call this%f_midletActivity%jm_runOnUiThread_1(this%f_showTitleProgressBarRunnable)
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_end_0(this)
    class(AndroidBasicTitleProgressBar), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_END_METHOD_NAME)
            call this%f_midletActivity%jm_runOnUiThread_1(this%f_dismissTitleProgressBarRunnable)
            call this%ProgressCanvas%jm_end_0()
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_addEarlyPortion_3(this, j_value, j_text, j_index)
    class(AndroidBasicTitleProgressBar), target :: this
    integer(4), value :: j_value
    character(len=*), intent(in) :: j_text
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            this%f_portion = j_value
            call this%ProgressCanvas%jm_addEarlyPortion_3(j_value, j_text, j_index)
            if ((.not. JR_same(this%f_midletActivity, AndroidUtil_jstatic_NULL_ACTIVITY()))) then
                call this%f_midletActivity%jm_runOnUiThread_1(this%f_titleProgressDialogPortionSetProgressRunnable)
            end if
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_addPortion_3(this, j_value, j_text, j_index)
    class(AndroidBasicTitleProgressBar), target :: this
    integer(4), value :: j_value
    character(len=*), intent(in) :: j_text
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            this%f_portion = j_value
            call this%ProgressCanvas%jm_addPortion_3(j_value, j_text, j_index)
            call this%f_midletActivity%jm_runOnUiThread_1(this%f_titleProgressDialogPortionSetProgressRunnable)
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_addNormalPortion_2(this, j_value, j_text)
    class(AndroidBasicTitleProgressBar), target :: this
    integer(4), value :: j_value
    character(len=*), intent(in) :: j_text
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            this%f_portion = j_value
            call this%ProgressCanvas%jm_addNormalPortion_2(j_value, j_text)
            call this%f_midletActivity%jm_runOnUiThread_1(this%f_titleProgressDialogPortionSetProgressRunnable)
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_setValue_1(this, j_value)
    class(AndroidBasicTitleProgressBar), target :: this
    integer(4), value :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%ProgressCanvas%jm_setValue_1(j_value)
            call this%f_midletActivity%jm_runOnUiThread_1(this%f_titleProgressDialogSetProgressRunnable)
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_waitUntilDisplayed_0(this)
    class(AndroidBasicTitleProgressBar), target :: this
    continue
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_setImages_3(this, j_index, j_lastWidth, j_lastHeight)
    class(AndroidBasicTitleProgressBar), target :: this
    integer(4), value :: j_index
    integer(4), value :: j_lastWidth
    integer(4), value :: j_lastHeight
    class(Image), pointer :: j_image
    integer(4) :: j_nextIndex
    class(Features), pointer :: jtemp14
    class(MainFeatureFactory), pointer :: jtemp15
    class(ImageScaleUtil), pointer :: jtemp16
    class(ImageScaleUtil), pointer :: jtemp17
        j_image => this%f_image_u0
        if ((.not. JR_same(j_image, NullImage_jstatic_NULL_IMAGE()))) then
            jtemp15 => MainFeatureFactory_jm_getInstance_0()
            jtemp14 => Features_jm_getInstance_0()
            if (jtemp14%jm_isFeature_1(jtemp15%f_FULL_SCREEN)) then
                if (JR_same(Image_jcast(this%f_IMAGE_u5((j_index) + 1)%v), NullImage_jstatic_NULL_IMAGE())) then
                    jtemp17 => ImageScaleUtil_jm_getInstance_0()
                    this%f_IMAGE_u5((j_index) + 1)%v => jtemp17%jm_createImage2_7(ImageCacheFactory_jm_getInstance_0(), j_image, real(j_lastWidth, 4), real(j_image%jm_getWidth_0(), 4), (real(j_lastHeight, 4) - 20.0), real(j_image%jm_getHeight_0(), 4), .false.)
                end if
            else
                j_nextIndex = (j_index + 1)
                if (JR_same(Image_jcast(this%f_IMAGE_u5((j_nextIndex) + 1)%v), NullImage_jstatic_NULL_IMAGE())) then
                    jtemp16 => ImageScaleUtil_jm_getInstance_0()
                    this%f_IMAGE_u5((j_nextIndex) + 1)%v => jtemp16%jm_createImage2_7(ImageCacheFactory_jm_getInstance_0(), j_image, real(j_lastWidth, 4), real(j_image%jm_getWidth_0(), 4), (real(j_lastHeight, 4) - 28.0), real(j_image%jm_getHeight_0(), 4), .false.)
                end if
            end if
        end if
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_initOpenGL_1(this, j_graphics)
    class(AndroidBasicTitleProgressBar), target :: this
    class(Graphics), target, optional :: j_graphics
    class(PreResourceImageUtil), pointer :: j_preResourceImageUtil
    integer(4) :: j_size
    integer(4) :: j_index
    class(ImageCache), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_INIT)
        jtemp18 => GameFeatureImageCacheFactory_jm_getInstance_0()
        this%f_image_u0 => jtemp18%jm_getWithKey_1(JR_boxString(AndroidBasicTitleProgressBar_jstatic_RESOURCE()))
        j_preResourceImageUtil => PreResourceImageUtil_jm_getInstance_0()
        j_size = size(this%f_IMAGE_u5, 1)
        j_index = 0
        do while ((j_index < j_size))
            if ((.not. JR_same(Image_jcast(this%f_IMAGE_u5((j_index) + 1)%v), NullImage_jstatic_NULL_IMAGE()))) then
                this%f_IMAGE_u5((j_index) + 1)%v => j_preResourceImageUtil%jm_encapsulate_1(Image_jcast(this%f_IMAGE_u5((j_index) + 1)%v))
            end if
            j_index = j_index + 1
        end do
        call this%jm_updateCurrent_0()
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_update_1(this, j_graphics)
    class(AndroidBasicTitleProgressBar), target :: this
    class(Graphics), target, optional :: j_graphics
    class(PreResourceImageUtil), pointer :: j_preResourceImageUtil
    integer(4) :: j_size
    integer(4) :: j_index
    class(ImageCache), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_UPDATE)
        call this%jm_initOpenGL_1(j_graphics)
        jtemp19 => GameFeatureImageCacheFactory_jm_getInstance_0()
        this%f_image_u0 => jtemp19%jm_getWithKey_1(JR_boxString(AndroidBasicTitleProgressBar_jstatic_RESOURCE()))
        j_preResourceImageUtil => PreResourceImageUtil_jm_getInstance_0()
        j_size = size(this%f_IMAGE_u5, 1)
        j_index = 0
        do while ((j_index < j_size))
            if ((.not. JR_same(Image_jcast(this%f_IMAGE_u5((j_index) + 1)%v), NullImage_jstatic_NULL_IMAGE()))) then
                call j_preResourceImageUtil%jm_update_2(j_graphics, Image_jcast(this%f_IMAGE_u5((j_index) + 1)%v))
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function AndroidBasicTitleProgressBar_jm_getImage_1(this, j_index) result(jresult)
    class(AndroidBasicTitleProgressBar), target :: this
    integer(4), value :: j_index
    class(Image), pointer :: jresult
    class(Image), pointer :: j_image
    class(Features), pointer :: jtemp20
    class(MainFeatureFactory), pointer :: jtemp21
        j_image => NullImage_jstatic_NULL_IMAGE()
        jtemp21 => MainFeatureFactory_jm_getInstance_0()
        jtemp20 => Features_jm_getInstance_0()
        if (jtemp20%jm_isFeature_1(jtemp21%f_FULL_SCREEN)) then
            j_image => Image_jcast(this%f_IMAGE_u5((j_index) + 1)%v)
        else
            j_image => Image_jcast(this%f_IMAGE_u5(((j_index + 1)) + 1)%v)
        end if
        jresult => j_image
        return
  end function

  recursive subroutine AndroidBasicTitleProgressBar_jm_paint2_1(this, j_graphics)
    class(AndroidBasicTitleProgressBar), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_animation%jm_paintXY_3(j_graphics, 0, 20)
            call this%ProgressCanvas%jm_paint2_1(j_graphics)
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_setBackgroundResource_1(j_background)
    integer(4), value :: j_background
        call AndroidBasicTitleProgressBar_jsetstatic_background(j_background)
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_setBackground_1(this, j_background)
    class(AndroidBasicTitleProgressBar), target :: this
    logical, value :: j_background
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ProgressCanvas%jm_setBackground_1(j_background)
        call this%jm_updateCurrent_0()
  end subroutine

  recursive subroutine AndroidBasicTitleProgressBar_jm_setPortion_1(this, j_portion)
    class(AndroidBasicTitleProgressBar), target :: this
    integer(4), value :: j_portion
        this%f_portion = j_portion
  end subroutine

  recursive function AndroidBasicTitleProgressBar_jm_getPortion_0(this) result(jresult)
    class(AndroidBasicTitleProgressBar), target :: this
    integer(4) :: jresult
        jresult = this%f_portion
        return
  end function
end module AndroidBasicTitleProgressBar_m

