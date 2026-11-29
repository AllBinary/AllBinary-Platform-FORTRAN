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
! package org.allbinary.media.image
module ImageCompleteUtil_m
  use JR_m
  use Image_m
  use PreLogUtil_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use PlaynImage_m
  use CoreImage_m
  implicit none

  type, extends(JObject) :: ImageCompleteUtil
    character(len=:), allocatable :: f_ISREADY
    character(len=:), allocatable :: f_COMPLETE
  contains
    procedure :: jm_waitForImage_2 => ImageCompleteUtil_jm_waitForImage_2
    procedure :: jm_isReady_3 => ImageCompleteUtil_jm_isReady_3
    procedure :: jm_handleTimeout_1 => ImageCompleteUtil_jm_handleTimeout_1
    procedure :: jm_waitForAll_0 => ImageCompleteUtil_jm_waitForAll_0
  end type

  class(ImageCompleteUtil), pointer, save :: ImageCompleteUtil_jcell_instance => null()
  logical, save :: ImageCompleteUtil_jset_instance = .false.

contains

  function ImageCompleteUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageCompleteUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageCompleteUtil)
      jresult => object
    end select
  end function

  function ImageCompleteUtil_jstatic_instance() result(jresult)
    class(ImageCompleteUtil), pointer :: jresult
    if (.not. ImageCompleteUtil_jset_instance) then
      ImageCompleteUtil_jset_instance = .true.
      ImageCompleteUtil_jcell_instance => ImageCompleteUtil_jnew_0()
    end if
    jresult => ImageCompleteUtil_jcell_instance
  end function

  subroutine ImageCompleteUtil_jsetstatic_instance(jvalue)
    class(ImageCompleteUtil), target, optional :: jvalue
    ImageCompleteUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageCompleteUtil_jcell_instance => jvalue
    else
      ImageCompleteUtil_jcell_instance => null()
    end if
  end subroutine

  function ImageCompleteUtil_jnew_0() result(this)
    class(ImageCompleteUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageCompleteUtil'
    this%f_ISREADY = ''
    this%f_COMPLETE = ''
    this%f_ISREADY = 'isReady'
    this%f_COMPLETE = 'Image loading complete for: '
  end function

  recursive function ImageCompleteUtil_jm_getInstance_0() result(jresult)
    class(ImageCompleteUtil), pointer :: jresult
        jresult => ImageCompleteUtil_jstatic_instance()
        return
  end function

  recursive subroutine ImageCompleteUtil_jm_waitForImage_2(this, j_image, j_name)
    class(ImageCompleteUtil), target :: this
    class(Image), target, optional :: j_image
    character(len=*), intent(in) :: j_name
    continue
  end subroutine

  recursive function ImageCompleteUtil_jm_isReady_3(this, j_image, j_name, j_timeDelayHelper) result(jresult)
    class(ImageCompleteUtil), target :: this
    class(Image), target, optional :: j_image
    character(len=*), intent(in) :: j_name
    class(TimeDelayHelper), target, optional :: j_timeDelayHelper
    logical :: jresult
    class(PlaynImage), pointer :: j_playnImage
    class(CoreImage), pointer :: j_playnCoreImage
    class(CommonStrings), pointer :: j_commonStrings
    logical :: jsc_N71050
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_playnImage => PlaynImage_jcast(j_image)
        j_playnCoreImage => CoreImage_jcast(j_playnImage%jm_getImage_0())
        jsc_N71050 = (.not. j_playnCoreImage%jm_isReady_0())
        if (.not. jsc_N71050) then
            jsc_N71050 = ((j_playnCoreImage%jm_width_0() + j_playnCoreImage%jm_height_0()) <= 0)
        end if
        if (jsc_N71050) then
            call this%jm_handleTimeout_1(j_name)
            jresult = .false.
            return
        end if
        if ((.not. j_image%jm_isReady_0())) then
            call j_image%jm_init_1(j_image%jm_getImage_0())
            if ((.not. j_image%jm_isReady_0())) then
                call PreLogUtil_jm_put_3(('Waiting for Not Ready Image: ' // j_image%jm_getName_0()), this, this%f_ISREADY)
            end if
        end if
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call PreLogUtil_jm_put_3((this%f_COMPLETE // j_image%jm_getName_0()), this, j_commonStrings%f_SUCCESS)
        jresult = .true.
        return
  end function

  recursive subroutine ImageCompleteUtil_jm_handleTimeout_1(this, j_name)
    class(ImageCompleteUtil), target :: this
    character(len=*), intent(in) :: j_name
    continue
  end subroutine

  recursive subroutine ImageCompleteUtil_jm_waitForAll_0(this)
    class(ImageCompleteUtil), target :: this
    continue
  end subroutine
end module ImageCompleteUtil_m

