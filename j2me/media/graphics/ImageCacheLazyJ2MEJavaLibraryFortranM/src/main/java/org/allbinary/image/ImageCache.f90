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
! package org.allbinary.image
module ImageCache_m
  use JR_m
  use InputStream_m
  use Image_m
  use NullImage_m
  use J2MEUtil_m
  use TsUtil_m
  use LazyImageRotationAnimation_m
  use GameGlobalsFactory_m
  use Processor_m
  use LogUtil_m
  use CommonStrings_m
  use StringMaker_m
  use ResourceUtil_m
  use ABToGBUtil_m
  use AllBinaryGameCanvas_m
  use GDLazyResources_m
  use GDResources_m
  use ProgressCanvas_m
  use ProgressCanvasFactory_m
  use CommonSeps_m
  use StringUtil_m
  use Memory_m
  use BaseImageLoadingProcessor_m
  use ConcurrentImageLoadingProcessor_m
  use SynchObject_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Thread_m
  use ImageCacheBase_m
  use ImageFactory_m
  implicit none

  type, extends(ImageCacheBase) :: ImageCache
    class(TsUtil), pointer :: f_tsUtil => null()
    class(BaseImageLoadingProcessor), pointer :: f_concurrentImageLoadingProcessor => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(ResourceUtil), pointer :: f_resourceUtil => null()
    class(GameGlobalsFactory), pointer :: f_gameGlobalsFactory => null()
    class(GDResources), pointer :: f_gdResources => null()
    class(BasicArrayList), pointer :: f_loadNowList => null()
    class(BasicArrayList), pointer :: f_loadSoonList => null()
    class(BasicArrayList), pointer :: f_loadList => null()
    class(BasicArrayList), pointer :: f_loadAfterList => null()
    class(SynchObject), pointer :: f_lock => null()
    logical :: f_firstTime = .false.
    integer(4) :: f_totalLoaded = 0
    logical :: f_progressEnded = .false.
    logical :: f_hasAnyLazyAnimationFactories = .false.
    class(Processor), pointer :: f_processor => null()
    class(Processor), pointer :: f_endProcessor => null()
    character(len=:), allocatable :: f_LOAD_IMAGE_FOR_ANIMATION
  contains
    procedure :: jm_firstProcess_0 => ImageCache_jm_firstProcess_0
    procedure :: jm_addListener_1 => ImageCache_jm_addListener_1
    procedure :: jm_waitForLoadNow_0 => ImageCache_jm_waitForLoadNow_0
    procedure :: jm_loadImageForAnimation_0 => ImageCache_jm_loadImageForAnimation_0
    procedure :: jm_loadImages_0 => ImageCache_jm_loadImages_0
    procedure :: jm_loadImageForAnimations_0 => ImageCache_jm_loadImageForAnimations_0
    procedure :: jm_loadRemainingAnimations_0 => ImageCache_jm_loadRemainingAnimations_0
    procedure :: jm_loadImageForLazyAnimation_1 => ImageCache_jm_loadImageForLazyAnimation_1
    procedure :: jm_loadNextImage_0 => ImageCache_jm_loadNextImage_0
    procedure :: jm_loadImage_1 => ImageCache_jm_loadImage_1
    procedure :: jm_init_2 => ImageCache_jm_init_2
    procedure :: jm_creatImage_1 => ImageCache_jm_creatImage_1
    procedure :: jm_get_3 => ImageCache_jm_get_3
    procedure :: jm_getWithKey_1 => ImageCache_jm_getWithKey_1
    procedure :: jm_getIndex_1 => ImageCache_jm_getIndex_1
    procedure :: jm_createImageFromInputStream_2 => ImageCache_jm_createImageFromInputStream_2
    procedure :: jm_createImageLater_3 => ImageCache_jm_createImageLater_3
    procedure :: jm_getAssociated_1 => ImageCache_jm_getAssociated_1
    procedure :: jm_add_1 => ImageCache_jm_add_1
    procedure :: jm_insertFirst_1 => ImageCache_jm_insertFirst_1
    procedure :: jm_progressEnded_0 => ImageCache_jm_progressEnded_0
    procedure :: jm_runTask_0 => ImageCache_jm_runTask_0
    procedure :: jm_initProgress_0 => ImageCache_jm_initProgress_0
    procedure :: jm_isLazy_0 => ImageCache_jm_isLazy_0
  end type

  class(ImageCache), pointer, save :: ImageCache_jcell_NULL_IMAGE_CACHE => null()
  logical, save :: ImageCache_jset_NULL_IMAGE_CACHE = .false.

contains

  function ImageCache_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageCache), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageCache)
      jresult => object
    end select
  end function

  function ImageCache_jstatic_NULL_IMAGE_CACHE() result(jresult)
    class(ImageCache), pointer :: jresult
    if (.not. ImageCache_jset_NULL_IMAGE_CACHE) then
      ImageCache_jset_NULL_IMAGE_CACHE = .true.
      ImageCache_jcell_NULL_IMAGE_CACHE => ImageCache_jnew_0()
    end if
    jresult => ImageCache_jcell_NULL_IMAGE_CACHE
  end function

  subroutine ImageCache_jsetstatic_NULL_IMAGE_CACHE(jvalue)
    class(ImageCache), target, optional :: jvalue
    ImageCache_jset_NULL_IMAGE_CACHE = .true.
    if (present(jvalue)) then
      ImageCache_jcell_NULL_IMAGE_CACHE => jvalue
    else
      ImageCache_jcell_NULL_IMAGE_CACHE => null()
    end if
  end subroutine

  recursive function ImageCache_jnew_0() result(this)
    class(ImageCache), pointer :: this
    allocate(this)
    this%jclass = 'ImageCache'
    this%f_LOAD_IMAGE_FOR_ANIMATION = ''
    this%f_tsUtil => TsUtil_jm_getInstance_0()
    this%f_concurrentImageLoadingProcessor => ConcurrentImageLoadingProcessor_jnew_1(this)
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_resourceUtil => ResourceUtil_jm_getInstance_0()
    this%f_gameGlobalsFactory => GameGlobalsFactory_jm_getInstance_0()
    this%f_gdResources => GDResources_jm_getInstance_0()
    this%f_loadNowList => BasicArrayListD_jnew_0()
    this%f_loadSoonList => BasicArrayListD_jnew_0()
    this%f_loadList => BasicArrayListD_jnew_0()
    this%f_loadAfterList => BasicArrayListD_jnew_0()
    this%f_lock => SynchObject_jnew_0()
    this%f_firstTime = .true.
    this%f_totalLoaded = 0
    this%f_progressEnded = .false.
    this%f_hasAnyLazyAnimationFactories = .false.
    this%f_processor => FirstProcessor_jnew_0()
    this%f_endProcessor => Processor_jm_getInstance_0()
    this%f_LOAD_IMAGE_FOR_ANIMATION = 'Load Image Animation'
        continue
  end function

  recursive subroutine ImageCache_jm_firstProcess_0(this)
    class(ImageCache), target :: this
    class(LogUtil), pointer :: j_logUtil
    logical :: j_isHTML
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        j_isHTML = J2MEUtil_jm_isHTML_0()
        if (j_isHTML) then
            this%f_processor => Processor_jm_getInstance_0()
            this%f_endProcessor => HTMLEndProcessor_jnew_0()
        else
            this%f_processor => NotHTMLProcessor_jnew_0()
            this%f_endProcessor => NotHTMLEndProcessor_jnew_0()
            continue ! try
                call this%jm_runTask_0()
        end if
  end subroutine

  recursive subroutine ImageCache_jm_addListener_1(this, j_renderer)
    class(ImageCache), target :: this
    class(JObject), target, optional :: j_renderer
    continue
  end subroutine

  recursive subroutine ImageCache_jm_waitForLoadNow_0(this)
    class(ImageCache), target :: this
    class(ABToGBUtil), pointer :: j_abToGBUtil
    class(AllBinaryGameCanvas), pointer :: j_abCanvas
    logical :: jsc_N94457
    logical :: jsc_N94483
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_firstTime) then
            j_abToGBUtil => ABToGBUtil_jm_getInstance_0()
            j_abCanvas => AllBinaryGameCanvas_jcast(j_abToGBUtil%f_abCanvas)
            do
                jsc_N94457 = this%f_loadNowList%jm_isEmpty_0()
                if (jsc_N94457) then
                    jsc_N94483 = (.not. j_abCanvas%jm_isInitialized_0())
                    if (.not. jsc_N94483) then
                        jsc_N94483 = ((j_abCanvas%jm_isInitialized_0() .and. this%f_hasAnyLazyAnimationFactories))
                    end if
                    jsc_N94457 = (jsc_N94483)
                end if
                if (.not. ((jsc_N94457 .and. (.not. this%f_progressEnded)))) exit
                call Thread_jm_sleep_1(120)
            end do
            this%f_firstTime = .false.
        end if
  end subroutine

  recursive subroutine ImageCache_jm_loadImageForAnimation_0(this)
    class(ImageCache), target :: this
    class(LazyImageRotationAnimation), pointer :: j_lazyImageRotationAnimation
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_size
    class(ProgressCanvas), pointer :: j_progressCanvas
    logical :: j_isHTML
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_lazyImageRotationAnimation => null()
        continue ! synchronized
            if (this%f_loadNowList%jm_isEmpty_0()) then
                call this%f_endProcessor%jm_process_0()
                if (this%f_loadSoonList%jm_isEmpty_0()) then
                    if (this%f_loadAfterList%jm_isEmpty_0()) then
                        if (this%f_firstTime) then
                            continue
                        else if (this%f_gameGlobalsFactory%f_newCanvas) then
                            continue
                        else
                            call this%jm_loadNextImage_0()
                        end if
                        return
                    else
                        j_lazyImageRotationAnimation => LazyImageRotationAnimation_jcast(this%f_loadAfterList%jm_get_1(0))
                        if (this%jm_loadImageForLazyAnimation_1(j_lazyImageRotationAnimation)) then
                            jdiscardBoolean = this%f_loadAfterList%jm_remove_1(j_lazyImageRotationAnimation)
                        end if
                    end if
                else
                    j_lazyImageRotationAnimation => LazyImageRotationAnimation_jcast(this%f_loadSoonList%jm_get_1(0))
                    if (this%jm_loadImageForLazyAnimation_1(j_lazyImageRotationAnimation)) then
                        jdiscardBoolean = this%f_loadSoonList%jm_remove_1(j_lazyImageRotationAnimation)
                    end if
                end if
                return
            end if
            j_lazyImageRotationAnimation => LazyImageRotationAnimation_jcast(this%f_loadNowList%jm_get_1(0))
        if (this%jm_loadImageForLazyAnimation_1(j_lazyImageRotationAnimation)) then
            continue ! synchronized
                jdiscardBoolean = this%f_loadNowList%jm_remove_1(j_lazyImageRotationAnimation)
            if ((j_lazyImageRotationAnimation%f_layoutIndex /= 0)) then
                j_list => this%jm_getAssociated_1(j_lazyImageRotationAnimation)
                continue ! synchronized
                    j_size = j_list%jm_size_0()
                    if ((j_size > 0)) then
                        jdiscardBoolean = this%f_loadSoonList%jm_addAllList_1(j_list)
                    end if
            end if
            j_progressCanvas => ProgressCanvasFactory_jm_getInstance_0()
            j_isHTML = J2MEUtil_jm_isHTML_0()
            if ((this%f_loadNowList%jm_isEmpty_0() .and. (((.not. j_isHTML) .or. this%f_firstTime)))) then
                call j_progressCanvas%jm_endFromInitialLazyLoadingComplete_0()
            else
                if ((mod(this%f_totalLoaded, 10) == 0)) then
                    call j_progressCanvas%jm_addNormalPortion_2(1, this%f_LOAD_IMAGE_FOR_ANIMATION)
                end if
            end if
        end if
  end subroutine

  recursive subroutine ImageCache_jm_loadImages_0(this)
    class(ImageCache), target :: this
    logical :: jsc_N95920
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        do
            jsc_N95920 = (.not. this%f_loadList%jm_isEmpty_0())
            if (.not. jsc_N95920) then
                jsc_N95920 = (.not. this%f_loadNowList%jm_isEmpty_0())
            end if
            if (.not. (jsc_N95920)) exit
            call this%jm_loadImageForAnimations_0()
            call this%jm_loadNextImage_0()
        end do
  end subroutine

  recursive subroutine ImageCache_jm_loadImageForAnimations_0(this)
    class(ImageCache), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        do while ((.not. this%f_loadNowList%jm_isEmpty_0()))
            call this%jm_loadImageForAnimation_0()
        end do
  end subroutine

  recursive subroutine ImageCache_jm_loadRemainingAnimations_0(this)
    class(ImageCache), target :: this
    class(LazyImageRotationAnimation), pointer :: j_lazyImageRotationAnimation
    logical :: jsc_N96360
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        do
            jsc_N96360 = (.not. this%f_loadAfterList%jm_isEmpty_0())
            if (.not. jsc_N96360) then
                jsc_N96360 = (.not. this%f_loadNowList%jm_isEmpty_0())
            end if
            if (.not. (jsc_N96360)) exit
            do while ((.not. this%f_loadNowList%jm_isEmpty_0()))
                call this%jm_loadImageForAnimation_0()
            end do
            j_lazyImageRotationAnimation => null()
            continue ! synchronized
                if ((.not. this%f_loadAfterList%jm_isEmpty_0())) then
                    j_lazyImageRotationAnimation => LazyImageRotationAnimation_jcast(this%f_loadAfterList%jm_removeAt_1(0))
                end if
            if (associated(j_lazyImageRotationAnimation)) then
                jdiscardBoolean = this%jm_loadImageForLazyAnimation_1(j_lazyImageRotationAnimation)
            end if
        end do
  end subroutine

  recursive function ImageCache_jm_loadImageForLazyAnimation_1(this, j_lazyImageRotationAnimation) result(jresult)
    class(ImageCache), target :: this
    class(LazyImageRotationAnimation), target, optional :: j_lazyImageRotationAnimation
    logical :: jresult
    class(Image), pointer :: j_image
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_image => j_lazyImageRotationAnimation%f_animationInterfaceFactoryInterface%jm_getImage_0()
        if (this%jm_loadImage_1(j_image)) then
            call j_lazyImageRotationAnimation%jm_setRealAnimation_0()
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive subroutine ImageCache_jm_loadNextImage_0(this)
    class(ImageCache), target :: this
    class(Image), pointer :: j_image
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_image => null()
        continue ! synchronized
            if ((this%f_loadList%jm_size_0() == 0)) then
                return
            end if
            j_image => Image_jcast(this%f_loadList%jm_removeAt_1(0))
        jdiscardBoolean = this%jm_loadImage_1(j_image)
  end subroutine

  recursive function ImageCache_jm_loadImage_1(this, j_image) result(jresult)
    class(ImageCache), target :: this
    class(Image), target, optional :: j_image
    logical :: jresult
    character(len=:), allocatable :: j_key
    class(Image), pointer :: j_image2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (j_image%jm_isReady_0()) then
            jresult = .true.
            return
        else
            if (associated(j_image%jm_getImage_0())) then
                if (j_image%jm_setReady_0()) then
                    if (j_image%jm_isReady_0()) then
                        this%f_totalLoaded = this%f_totalLoaded + 1
                        jresult = .true.
                        return
                    end if
                end if
            else
                j_key = j_image%jm_getName_0()
                j_image2 => this%jm_creatImage_1(j_key)
                if (j_image2%jm_isReady_0()) then
                    call this%jm_init_2(j_image, j_image2)
                    jresult = .true.
                    return
                else
                    call j_image%jm_setImage_1(j_image2%jm_getImage_0())
                end if
            end if
        end if
        jresult = .false.
        return
  end function

  recursive subroutine ImageCache_jm_init_2(this, j_image, j_image2)
    class(ImageCache), target :: this
    class(Image), target, optional :: j_image
    class(Image), target, optional :: j_image2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_image%jm_init_1(j_image2%jm_getImage_0())
  end subroutine

  recursive function ImageCache_jm_creatImage_1(this, j_key) result(jresult)
    class(ImageCache), target :: this
    character(len=*), intent(in) :: j_key
    class(Image), pointer :: jresult
    class(InputStream), pointer :: j_inputStream
    class(Image), pointer :: j_image
    class(ImageFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputStream => this%f_resourceUtil%jm_getResourceAsStream_1(j_key)
        jtemp1 => ImageFactory_jm_getInstance_0()
        j_image => jtemp1%jm_createImageFromInputStream_1(j_inputStream)
        call j_image%jm_setName_1(j_key)
        jresult => j_image
        return
  end function

  recursive function ImageCache_jm_get_3(this, j_caller, j_width, j_height) result(jresult)
    class(ImageCache), target :: this
    character(len=*), intent(in) :: j_caller
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(Image), pointer :: jresult
    integer(4) :: j_foundIndex
    class(Image), pointer :: j_image
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_foundIndex = this%jm_getIndexWH_2(j_width, j_height)
        j_image => this%jm_getFromAvailable_3(j_foundIndex, j_width, j_height)
        if (JR_same(j_image, NullImage_jstatic_NULL_IMAGE())) then
            this%f_volume = (this%f_volume + (j_width * j_height))
            if ((this%f_volume > 32000)) then
                call this%f_tsUtil%jm_gc_0()
                this%f_volume = 0
            end if
            j_image => this%jm_createImage_3(j_caller, j_width, j_height)
            if ((this%f_nextIndex > (size(this%f_widths, 1) - 1))) then
                if ((j_foundIndex == (-1))) then
                    j_foundIndex = this%f_nextIndex
                    this%f_widths((this%f_nextIndex) + 1) = j_width
                    this%f_heights((this%f_nextIndex) + 1) = j_height
                    this%f_nextIndex = this%f_nextIndex + 1
                end if
                associate (jstaticref1 => BasicArrayList_jcast(this%f_listOfList((j_foundIndex) + 1)%v))
                jdiscardBoolean = jstaticref1%jm_add_1(j_image)
                end associate
            end if
        end if
        jresult => j_image
        return
  end function

  recursive function ImageCache_jm_getWithKey_1(this, j_key) result(jresult)
    class(ImageCache), target :: this
    class(JObject), target, optional :: j_key
    class(Image), pointer :: jresult
    class(Image), pointer :: j_image
    class(InputStream), pointer :: j_inputStream
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_image => this%jm_getImage_1(j_key)
        if (JR_same(j_image, NullImage_jstatic_NULL_IMAGE())) then
            j_inputStream => null()
            continue ! try
                j_image => this%jm_createImageFromInputStream_2(j_key, j_inputStream)
            jdiscardRef => this%f_hashtable%jm_put_2(j_key, j_image)
        end if
        jresult => j_image
        return
  end function

  recursive function ImageCache_jm_getIndex_1(this, j_key) result(jresult)
    class(ImageCache), target :: this
    class(JObject), target, optional :: j_key
    integer(4) :: jresult
    class(GDResources), pointer :: j_gdResources
    type(JString), allocatable :: j_resourceStringArray(:)
    integer(4) :: j_size
    integer(4) :: j_index
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringUtil), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_gdResources => GDResources_jm_getInstance_0()
        j_resourceStringArray = j_gdResources%f_resourceStringArray
        j_size = size(j_resourceStringArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            if (JR_strEquals(j_resourceStringArray((j_index) + 1)%v, j_key)) then
                jresult = j_index
                return
            end if
            j_index = j_index + 1
        end do
        jtemp9 => StringUtil_jm_getInstance_0()
        jtemp8 => StringMaker_jnew_0()
        jtemp7 => jtemp8%jm_append_1('unable to find key: ')
        jtemp6 => jtemp7%jm_append_1(jtemp9%jm_toString_1(j_key))
        call this%f_logUtil%jm_putF_3(jtemp6%jm_toString_0(), this, this%f_commonStrings%f_RUN)
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function ImageCache_jm_createImageFromInputStream_2(this, j_key, j_inputStream) result(jresult)
    class(ImageCache), target :: this
    class(JObject), target, optional :: j_key
    class(InputStream), target, optional :: j_inputStream
    class(Image), pointer :: jresult
    class(GDLazyResources), pointer :: j_gdLazyResources
    type(JString), allocatable :: j_resourceStringArray(:)
    integer(4) :: j_size
    integer(4) :: j_index
    integer(4) :: j_width
    integer(4) :: j_height
    class(Image), pointer :: j_image
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_gdLazyResources => GDLazyResources_jm_getInstance_0()
        j_resourceStringArray = j_gdLazyResources%f_requiredResourcesBeforeLoadingArray
        j_size = size(j_resourceStringArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            if (JR_same(j_key, j_resourceStringArray((j_index) + 1)%v)) then
                jresult => this%jm_creatImage_1(j_key)
                return
            end if
            j_index = j_index + 1
        end do
        call this%jm_runTask_0()
        j_index = this%jm_getIndex_1(j_key)
        j_width = j_gdLazyResources%f_imageResourceWidthArray((j_index) + 1)
        j_height = j_gdLazyResources%f_imageResourceHeightArray((j_index) + 1)
        j_image => this%jm_createImageLater_3(j_key, j_width, j_height)
        continue ! synchronized
            jdiscardBoolean = this%f_loadList%jm_add_1(j_image)
        jresult => j_image
        return
  end function

  recursive function ImageCache_jm_createImageLater_3(this, j_key, j_width, j_height) result(jresult)
    class(ImageCache), target :: this
    character(len=*), intent(in) :: j_key
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(Image), pointer :: jresult
        jresult => Image_jm_createImageLater_3(j_key, j_width, j_height)
        return
  end function

  recursive function ImageCache_jm_getAssociated_1(this, j_lazyImageRotationAnimation) result(jresult)
    class(ImageCache), target :: this
    class(LazyImageRotationAnimation), target, optional :: j_lazyImageRotationAnimation
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_list
    class(LazyImageRotationAnimation), pointer :: j_lazyImageRotationAnimation2
    integer(4) :: j_size
    integer(4) :: j_index
    integer(4) :: j_size2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_list => BasicArrayListD_jnew_0()
        continue ! synchronized
            j_lazyImageRotationAnimation2 => null()
            j_size = this%f_loadAfterList%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_lazyImageRotationAnimation2 => LazyImageRotationAnimation_jcast(this%f_loadAfterList%jm_get_1(j_index))
                if ((j_lazyImageRotationAnimation2%f_instanceId == j_lazyImageRotationAnimation%f_instanceId)) then
                    jdiscardBoolean = j_list%jm_add_1(j_lazyImageRotationAnimation2)
                end if
                j_index = j_index + 1
            end do
            j_size2 = j_list%jm_size_0()
            j_index = 0
            do while ((j_index < j_size2))
                jdiscardBoolean = this%f_loadAfterList%jm_remove_1(j_list%jm_get_1(j_index))
                j_index = j_index + 1
            end do
        jresult => j_list
        return
  end function

  recursive subroutine ImageCache_jm_add_1(this, j_lazyImageRotationAnimation)
    class(ImageCache), target :: this
    class(LazyImageRotationAnimation), target, optional :: j_lazyImageRotationAnimation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! synchronized
            jdiscardBoolean = this%f_loadAfterList%jm_add_1(j_lazyImageRotationAnimation)
  end subroutine

  recursive subroutine ImageCache_jm_insertFirst_1(this, j_lazyImageRotationAnimation)
    class(ImageCache), target :: this
    class(LazyImageRotationAnimation), target, optional :: j_lazyImageRotationAnimation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_loadNowList%jm_contains_1(j_lazyImageRotationAnimation)) then
            continue
        else
            continue ! synchronized
                jdiscardBoolean = this%f_loadNowList%jm_add_1(j_lazyImageRotationAnimation)
                jdiscardBoolean = this%f_loadAfterList%jm_remove_1(j_lazyImageRotationAnimation)
        end if
        call this%jm_runTask_0()
  end subroutine

  recursive subroutine ImageCache_jm_progressEnded_0(this)
    class(ImageCache), target :: this
        this%f_progressEnded = .true.
  end subroutine

  recursive subroutine ImageCache_jm_runTask_0(this)
    class(ImageCache), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_processor%jm_process_0()
  end subroutine

  recursive subroutine ImageCache_jm_initProgress_0(this)
    class(ImageCache), target :: this
        if (this%f_firstTime) then
            this%f_firstTime = .false.
        end if
  end subroutine

  recursive function ImageCache_jm_isLazy_0(this) result(jresult)
    class(ImageCache), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function
end module ImageCache_m

function ImageCache_jnew_0_jext() result(this)
  use ImageCache_m, only: JObject, ImageCache_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ImageCache_jnew_0()
end function

