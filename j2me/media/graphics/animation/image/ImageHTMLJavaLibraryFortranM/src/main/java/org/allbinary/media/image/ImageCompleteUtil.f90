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
  use GameFeatureImageCacheFactory_m
  use PreLogUtil_m
  use TimeDelayHelper_m
  use HashtableUtil_m
  use PlaynImage_m
  use Hashtable_m
  use ImageCache_m
  implicit none

  type, extends(JObject) :: ImageCompleteUtil
    class(TimeDelayHelper), pointer :: f_timeDelayHelper => null()
    class(TimeDelayHelper), pointer :: f_allTimeDelayHelper => null()
  contains
    procedure :: jm_waitForImage_2 => ImageCompleteUtil_jm_waitForImage_2
    procedure :: jm_isReady_3 => ImageCompleteUtil_jm_isReady_3
    procedure :: jm_waitForATime_3 => ImageCompleteUtil_jm_waitForATime_3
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
    this%f_timeDelayHelper => TimeDelayHelper_jnew_1(18000)
    this%f_allTimeDelayHelper => TimeDelayHelper_jnew_1(120000)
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_timeDelayHelper%jm_setStartTime_0()
        call this%jm_waitForATime_3(j_image, j_name, this%f_timeDelayHelper)
  end subroutine

  recursive function ImageCompleteUtil_jm_isReady_3(this, j_image, j_name, j_timeDelayHelper) result(jresult)
    class(ImageCompleteUtil), target :: this
    class(Image), target, optional :: j_image
    character(len=*), intent(in) :: j_name
    class(TimeDelayHelper), target, optional :: j_timeDelayHelper
    logical :: jresult
    class(PlaynImage), pointer :: j_playnImage
    class(Image), pointer :: jtemp1
    class(Image), pointer :: jtemp2
    class(Image), pointer :: jtemp3
    logical :: jsc_N72092
        j_playnImage => PlaynImage_jcast(j_image)
        jtemp1 => j_playnImage%jm_getImage_0()
        jsc_N72092 = (.not. jtemp1%jm_isReady_0())
        if (jsc_N72092) then
            jtemp2 => j_playnImage%jm_getImage_0()
            jtemp3 => j_playnImage%jm_getImage_0()
            jsc_N72092 = ((jtemp2%jm_width_0() + jtemp3%jm_height_0()) == 0)
        end if
        if (jsc_N72092) then
            if (j_timeDelayHelper%jm_isTime_0()) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive subroutine ImageCompleteUtil_jm_waitForATime_3(this, j_image, j_name, j_timeDelayHelper)
    class(ImageCompleteUtil), target :: this
    class(Image), target, optional :: j_image
    character(len=*), intent(in) :: j_name
    class(TimeDelayHelper), target, optional :: j_timeDelayHelper
    class(PlaynImage), pointer :: j_playnImage
    class(Image), pointer :: jtemp4
    class(Image), pointer :: jtemp5
    class(Image), pointer :: jtemp6
    logical :: jsc_N72498
        j_playnImage => PlaynImage_jcast(j_image)
        do
            jtemp4 => j_playnImage%jm_getImage_0()
            jsc_N72498 = (.not. jtemp4%jm_isReady_0())
            if (jsc_N72498) then
                jtemp5 => j_playnImage%jm_getImage_0()
                jtemp6 => j_playnImage%jm_getImage_0()
                jsc_N72498 = ((jtemp5%jm_width_0() + jtemp6%jm_height_0()) == 0)
            end if
            if (.not. (jsc_N72498)) exit
            if (j_timeDelayHelper%jm_isTime_0()) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        end do
  end subroutine

  recursive subroutine ImageCompleteUtil_jm_waitForAll_0(this)
    class(ImageCompleteUtil), target :: this
    class(Hashtable), pointer :: j_hashtable
    type(JRef), allocatable :: j_objectArray(:)
    integer(4) :: j_size
    integer(4) :: j_index
    class(ImageCache), pointer :: jtemp7
    class(HashtableUtil), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_allTimeDelayHelper%jm_setStartTime_0()
        jtemp7 => GameFeatureImageCacheFactory_jm_getInstance_0()
        j_hashtable => jtemp7%jm_getHashtable_0()
        jtemp8 => HashtableUtil_jm_getInstance_0()
        j_objectArray = jtemp8%jm_getKeysAsArray_1(j_hashtable)
        j_size = size(j_objectArray, 1)
        call PreLogUtil_jm_put_3(('Total: ' // JR_intString(j_size)), this, 'waitForAll')
        j_index = 0
        do while ((j_index < j_size))
            call this%jm_waitForATime_3(Image_jcast(j_hashtable%jm_get_1(j_objectArray((j_index) + 1)%v)), JR_toString(j_objectArray((j_index) + 1)%v), this%f_allTimeDelayHelper)
            j_index = j_index + 1
        end do
  end subroutine
end module ImageCompleteUtil_m

