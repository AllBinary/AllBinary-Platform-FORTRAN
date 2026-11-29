! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module ImageWaitCompleteUtil_m
  use JR_m
  use Image_m
  use GameFeatureImageCacheFactory_m
  use LogUtil_m
  use PreLogUtil_m
  use TimeDelayHelper_m
  use ABHashtable_m
  use HashtableUtil_m
  use PlaynImage_m
  use CoreImage_m
  use ImageCompleteUtil_m
  use ImageCache_m
  implicit none

  type, extends(ImageCompleteUtil) :: ImageWaitCompleteUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_waitForImage_2 => ImageWaitCompleteUtil_jm_waitForImage_2
    procedure :: jm_handleTimeout_1 => ImageWaitCompleteUtil_jm_handleTimeout_1
    procedure :: jm_waitForATime_3 => ImageWaitCompleteUtil_jm_waitForATime_3
    procedure :: jm_waitForAll_0 => ImageWaitCompleteUtil_jm_waitForAll_0
  end type


contains

  function ImageWaitCompleteUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageWaitCompleteUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageWaitCompleteUtil)
      jresult => object
    end select
  end function

  recursive function ImageWaitCompleteUtil_jnew_0() result(this)
    class(ImageWaitCompleteUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageWaitCompleteUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_timeDelayHelper => TimeDelayHelper_jnew_1(18000)
    this%f_allTimeDelayHelper => TimeDelayHelper_jnew_1(120000)
        continue
  end function

  recursive subroutine ImageWaitCompleteUtil_jm_waitForImage_2(this, j_image, j_name)
    class(ImageWaitCompleteUtil), target :: this
    class(Image), target, optional :: j_image
    character(len=*), intent(in) :: j_name
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_timeDelayHelper%jm_setStartTimeTNT_0()
        call this%jm_waitForATime_3(j_image, j_name, this%f_timeDelayHelper)
  end subroutine

  recursive subroutine ImageWaitCompleteUtil_jm_handleTimeout_1(this, j_name)
    class(ImageWaitCompleteUtil), target :: this
    character(len=*), intent(in) :: j_name
        if (this%f_timeDelayHelper%jm_isTimeTNT_0()) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine

  recursive subroutine ImageWaitCompleteUtil_jm_waitForATime_3(this, j_image, j_name, j_timeDelayHelper)
    class(ImageWaitCompleteUtil), target :: this
    class(Image), target, optional :: j_image
    character(len=*), intent(in) :: j_name
    class(TimeDelayHelper), target, optional :: j_timeDelayHelper
    class(PlaynImage), pointer :: j_playnImage
    class(CoreImage), pointer :: j_playnCoreImage
    logical :: jsc_N73401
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
        do
            jsc_N73401 = (.not. j_playnCoreImage%jm_isReady_0())
            if (.not. jsc_N73401) then
                jsc_N73401 = ((j_playnCoreImage%jm_width_0() + j_playnCoreImage%jm_height_0()) <= 0)
            end if
            if (.not. (jsc_N73401)) exit
            if (j_timeDelayHelper%jm_isTimeTNT_0()) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        end do
        if ((.not. j_image%jm_isReady_0())) then
            call j_image%jm_init_1(j_image%jm_getImage_0())
        end if
  end subroutine

  recursive subroutine ImageWaitCompleteUtil_jm_waitForAll_0(this)
    class(ImageWaitCompleteUtil), target :: this
    class(ABHashtable), pointer :: j_hashtable
    type(JRef), allocatable :: j_objectArray(:)
    integer(4) :: j_size
    integer(4) :: j_index
    class(ImageCache), pointer :: jtemp1
    class(HashtableUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_allTimeDelayHelper%jm_setStartTimeTNT_0()
        jtemp1 => GameFeatureImageCacheFactory_jm_getInstance_0()
        j_hashtable => jtemp1%jm_getHashtableP_0()
        jtemp2 => HashtableUtil_jm_getInstance_0()
        j_objectArray = jtemp2%jm_getKeysAsArray_1(j_hashtable)
        j_size = size(j_objectArray, 1)
        call PreLogUtil_jm_put_3(('Image Total: ' // JR_intString(j_size)), this, 'waitForAll')
        j_index = 0
        do while ((j_index < j_size))
            call this%jm_waitForATime_3(Image_jcast(j_hashtable%jm_get_1(j_objectArray((j_index) + 1)%v)), JR_toString(j_objectArray((j_index) + 1)%v), this%f_allTimeDelayHelper)
            j_index = j_index + 1
        end do
  end subroutine
end module ImageWaitCompleteUtil_m

function ImageWaitCompleteUtil_jnew_0_jext() result(this)
  use ImageWaitCompleteUtil_m, only: JObject, ImageWaitCompleteUtil_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ImageWaitCompleteUtil_jnew_0()
end function

