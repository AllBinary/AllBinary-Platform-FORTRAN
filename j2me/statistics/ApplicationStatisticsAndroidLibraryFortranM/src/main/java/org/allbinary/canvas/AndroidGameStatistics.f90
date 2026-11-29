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
! package org.allbinary.canvas
module AndroidGameStatistics_m
  use JR_m
  use View_m
  use BaseViewWrapper_m
  use ViewWrapper_m
  use StringMaker_m
  use StringUtil_m
  use Long_m
  use BaseGameStatistics_m
  use TimeDelayHelper_m
  implicit none

  type, extends(BaseGameStatistics) :: AndroidGameStatistics
    class(BaseViewWrapper), pointer :: f_view => null()
    integer(8) :: f_totalOnDraws = 0_8
    type(JString), allocatable :: f_ANDROID_STRING_ARRAY(:)
    character(len=:), allocatable :: f_TOTAL_ONDRAWS
    character(len=:), allocatable :: f_ONDRAWS_RATE
  contains
    procedure :: jm_initView_1 => AndroidGameStatistics_jm_initView_1
    procedure :: jm_process_0 => AndroidGameStatistics_jm_process_0
    procedure :: jm_nextOnDraw_0 => AndroidGameStatistics_jm_nextOnDraw_0
    procedure :: jm_toStringArray_0 => AndroidGameStatistics_jm_toStringArray_0
    procedure :: jm_toString_0 => AndroidGameStatistics_jm_toString_0
  end type


contains

  function AndroidGameStatistics_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidGameStatistics), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidGameStatistics)
      jresult => object
    end select
  end function

  recursive function AndroidGameStatistics_jnew_0() result(this)
    class(AndroidGameStatistics), pointer :: this
    class(StringUtil), pointer :: j_stringUtil
    integer(4) :: j_index
    allocate(this)
    this%jclass = 'AndroidGameStatistics'
    this%f_TOTAL_ONDRAWS = ''
    this%f_ONDRAWS_RATE = ''
    this%f_view => BaseViewWrapper_jstatic_NULL_VIEW_WRAPPER()
    
    this%f_ANDROID_STRING_ARRAY = JR_newStringArray(14)
    this%f_TOTAL_ONDRAWS = ' Total onDraws: '
    this%f_ONDRAWS_RATE = ' onDraws(/10) Sec: '
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_index = 0
        do while ((j_index < size(this%f_ANDROID_STRING_ARRAY, 1)))
            this%f_ANDROID_STRING_ARRAY((j_index) + 1)%v = j_stringUtil%f_EMPTY_STRING
            j_index = j_index + 1
        end do
  end function

  recursive subroutine AndroidGameStatistics_jm_initView_1(this, j_view)
    class(AndroidGameStatistics), target :: this
    class(View), target, optional :: j_view
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BaseGameStatistics%jm_init_0()
        this%f_view => ViewWrapper_jnew_1(j_view)
        this%f_totalOnDraws = 0_8
  end subroutine

  recursive subroutine AndroidGameStatistics_jm_process_0(this)
    class(AndroidGameStatistics), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_view%jm_postInvalidate_0()
  end subroutine

  recursive subroutine AndroidGameStatistics_jm_nextOnDraw_0(this)
    class(AndroidGameStatistics), target :: this
        this%f_totalOnDraws = this%f_totalOnDraws + 1
  end subroutine

  recursive function AndroidGameStatistics_jm_toStringArray_0(this) result(jresult)
    class(AndroidGameStatistics), target :: this
    type(JString), allocatable :: jresult(:)
    type(JString), allocatable :: j_stringArray(:)
    integer(4) :: j_index
    integer(8) :: j_totalTime
    class(TimeDelayHelper), pointer :: jtemp1
        j_stringArray = this%BaseGameStatistics%jm_toStringArray_0()
        j_index = 0
        do while ((j_index < size(j_stringArray, 1)))
            this%f_ANDROID_STRING_ARRAY((j_index) + 1)%v = j_stringArray((j_index) + 1)%v
            j_index = j_index + 1
        end do
        jtemp1 => this%jm_getTimeDelayHelper_0()
        j_totalTime = jtemp1%jm_getElapsed_1(this%f_gameTickTimeDelayHelper%f_startTime)
        j_totalTime = ((j_totalTime / 10000_8))
        this%f_ANDROID_STRING_ARRAY((10) + 1)%v = this%f_TOTAL_ONDRAWS
        this%f_ANDROID_STRING_ARRAY((11) + 1)%v = JR_longString(this%f_totalOnDraws)
        this%f_ANDROID_STRING_ARRAY((12) + 1)%v = this%f_ONDRAWS_RATE
        this%f_ANDROID_STRING_ARRAY((13) + 1)%v = JR_longString((this%f_totalOnDraws / j_totalTime))
        jresult = this%f_ANDROID_STRING_ARRAY
        return
  end function

  recursive function AndroidGameStatistics_jm_toString_0(this) result(jresult)
    class(AndroidGameStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: j_totalTime
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_drawsOverTime
    class(TimeDelayHelper), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => this%jm_getTimeDelayHelper_0()
        j_totalTime = jtemp2%jm_getElapsed_1(this%f_gameTickTimeDelayHelper%f_startTime)
        j_totalTime = ((j_totalTime / 1000_8))
        if ((j_totalTime > 0_8)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%BaseGameStatistics%jm_toStringAt_1(j_totalTime))
            if ((this%f_totalOnDraws > 0_8)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_TOTAL_ONDRAWS)
                jdiscardRef => j_stringBuffer%jm_append_1(JR_longString(this%f_totalOnDraws))
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_ONDRAWS_RATE)
                j_drawsOverTime = JR_longString((this%f_totalOnDraws / j_totalTime))
                jdiscardRef => j_stringBuffer%jm_append_1(j_drawsOverTime)
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
        else
            jresult = this%f_NOT
            return
        end if
  end function
end module AndroidGameStatistics_m

function AndroidGameStatistics_jnew_0_jext() result(this)
  use AndroidGameStatistics_m, only: JObject, AndroidGameStatistics_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AndroidGameStatistics_jnew_0()
end function

