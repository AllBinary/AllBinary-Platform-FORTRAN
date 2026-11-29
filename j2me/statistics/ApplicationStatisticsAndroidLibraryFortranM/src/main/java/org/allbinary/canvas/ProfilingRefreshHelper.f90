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
module ProfilingRefreshHelper_m
  use JR_m
  use View_m
  use StringMaker_m
  use System_m
  use Integer_m
  use AndroidGameStatistics_m
  use TimeDelayHelper_m
  implicit none

  type, extends(AndroidGameStatistics) :: ProfilingRefreshHelper
    logical :: f_firstTime = .false.
    integer(4) :: f_bestFrameProcessingTime = 0
    integer(4) :: f_worstFrameProcessingTime = 0
    integer(8) :: f_frameProcessingTimeElapsed = 0_8
  contains
    procedure :: jm_initView_1 => ProfilingRefreshHelper_jm_initView_1
    procedure :: jm_nextFrame_0 => ProfilingRefreshHelper_jm_nextFrame_0
    procedure :: jm_toString_0 => ProfilingRefreshHelper_jm_toString_0
  end type

  class(ProfilingRefreshHelper), pointer, save :: ProfilingRefreshHelper_jcell_instance => null()
  logical, save :: ProfilingRefreshHelper_jset_instance = .false.

contains

  function ProfilingRefreshHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfilingRefreshHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfilingRefreshHelper)
      jresult => object
    end select
  end function

  function ProfilingRefreshHelper_jstatic_instance() result(jresult)
    class(ProfilingRefreshHelper), pointer :: jresult
    if (.not. ProfilingRefreshHelper_jset_instance) then
      ProfilingRefreshHelper_jset_instance = .true.
      ProfilingRefreshHelper_jcell_instance => ProfilingRefreshHelper_jnew_0()
    end if
    jresult => ProfilingRefreshHelper_jcell_instance
  end function

  subroutine ProfilingRefreshHelper_jsetstatic_instance(jvalue)
    class(ProfilingRefreshHelper), target, optional :: jvalue
    ProfilingRefreshHelper_jset_instance = .true.
    if (present(jvalue)) then
      ProfilingRefreshHelper_jcell_instance => jvalue
    else
      ProfilingRefreshHelper_jcell_instance => null()
    end if
  end subroutine

  recursive function ProfilingRefreshHelper_jnew_0() result(this)
    class(ProfilingRefreshHelper), pointer :: this
    allocate(this)
    this%jclass = 'ProfilingRefreshHelper'
    this%f_firstTime = .true.
    
    
    
        continue
  end function

  recursive function ProfilingRefreshHelper_jm_getInstance_0() result(jresult)
    class(AndroidGameStatistics), pointer :: jresult
        jresult => ProfilingRefreshHelper_jstatic_instance()
        return
  end function

  recursive subroutine ProfilingRefreshHelper_jm_initView_1(this, j_view)
    class(ProfilingRefreshHelper), target :: this
    class(View), target, optional :: j_view
    class(TimeDelayHelper), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AndroidGameStatistics%jm_initView_1(j_view)
        jtemp1 => this%jm_getTimeDelayHelper_0()
        this%f_frameProcessingTimeElapsed = jtemp1%jm_getStartTime_0()
        this%f_bestFrameProcessingTime = Integer_jstatic_MAX_VALUE()
        this%f_worstFrameProcessingTime = 0
  end subroutine

  recursive subroutine ProfilingRefreshHelper_jm_nextFrame_0(this)
    class(ProfilingRefreshHelper), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_frameProcessingTimeElapsed = (JR_currentTimeMillis() - this%f_frameProcessingTimeElapsed)
        if ((this%f_firstTime .neqv. .true.)) then
            if ((this%f_frameProcessingTimeElapsed > int(this%f_worstFrameProcessingTime, 8))) then
                this%f_worstFrameProcessingTime = JR_l2i(this%f_frameProcessingTimeElapsed)
            end if
            if ((this%f_frameProcessingTimeElapsed < int(this%f_bestFrameProcessingTime, 8))) then
                this%f_bestFrameProcessingTime = JR_l2i(this%f_frameProcessingTimeElapsed)
            end if
        else
            this%f_firstTime = .false.
        end if
        call this%AndroidGameStatistics%jm_nextFrame_0()
  end subroutine

  recursive function ProfilingRefreshHelper_jm_toString_0(this) result(jresult)
    class(ProfilingRefreshHelper), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
        jtemp7 => StringMaker_jnew_0()
        jtemp6 => jtemp7%jm_append_1(this%AndroidGameStatistics%jm_toString_0())
        jtemp5 => jtemp6%jm_append_1(' Worst: ')
        jtemp4 => jtemp5%jm_appendint_1(this%f_worstFrameProcessingTime)
        jtemp3 => jtemp4%jm_append_1(' Best: ')
        jtemp2 => jtemp3%jm_appendint_1(this%f_bestFrameProcessingTime)
        jresult = jtemp2%jm_toString_0()
        return
  end function
end module ProfilingRefreshHelper_m

function ProfilingRefreshHelper_jnew_0_jext() result(this)
  use ProfilingRefreshHelper_m, only: JObject, ProfilingRefreshHelper_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ProfilingRefreshHelper_jnew_0()
end function

