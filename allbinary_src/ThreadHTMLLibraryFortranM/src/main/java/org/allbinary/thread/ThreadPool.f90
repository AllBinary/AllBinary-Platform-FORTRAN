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
! package org.allbinary.thread
module ThreadPool_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use NullRunnable_m
  use ThreadPoolStrings_m
  use ThreadObjectUtil_m
  use PriorityRunnable_m
  implicit none

  type, extends(JObject) :: ThreadPool
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(NullRunnable), pointer :: f_NULL_RUNNABLE => null()
    class(ThreadPoolStrings), pointer :: f_threadPoolStrings => null()
    class(ThreadObjectUtil), pointer :: f_threadObjectUtil => null()
    logical :: f_isAlive = .false.
    class(BasicArrayList), pointer :: f_taskQueue => null()
    integer(4) :: f_numThreads = 0
    logical :: f_runningTask = .false.
    class(PriorityRunnable), pointer :: f_currentPriorityRunnable => null()
  contains
    procedure :: jm_runAPriorityTask_0 => ThreadPool_jm_runAPriorityTask_0
    procedure :: jm_runATask_0 => ThreadPool_jm_runATask_0
    procedure :: jm_init_0 => ThreadPool_jm_init_0
    procedure :: jm_runTaskWithPriority_1 => ThreadPool_jm_runTaskWithPriority_1
    procedure :: jm_runTask_1 => ThreadPool_jm_runTask_1
    procedure :: jm_getTask_0 => ThreadPool_jm_getTask_0
    procedure :: jm_clear_0 => ThreadPool_jm_clear_0
    procedure :: jm_close_0 => ThreadPool_jm_close_0
    procedure :: jm_join_0 => ThreadPool_jm_join_0
    procedure :: jm_isBusy_0 => ThreadPool_jm_isBusy_0
    procedure :: jm_threadStarted_0 => ThreadPool_jm_threadStarted_0
    procedure :: jm_threadStopped_0 => ThreadPool_jm_threadStopped_0
    procedure :: jm_startTask_1 => ThreadPool_jm_startTask_1
    procedure :: jm_completedTask_1 => ThreadPool_jm_completedTask_1
  end type

  integer(4), save :: ThreadPool_jcell_NORMAL_PRIORITY
  logical, save :: ThreadPool_jset_NORMAL_PRIORITY = .false.

contains

  function ThreadPool_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ThreadPool), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ThreadPool)
      jresult => object
    end select
  end function

  function ThreadPool_jstatic_NORMAL_PRIORITY() result(jresult)
    integer(4) :: jresult
    if (.not. ThreadPool_jset_NORMAL_PRIORITY) then
      ThreadPool_jset_NORMAL_PRIORITY = .true.
      ThreadPool_jcell_NORMAL_PRIORITY = 5
    end if
    jresult = ThreadPool_jcell_NORMAL_PRIORITY
  end function

  subroutine ThreadPool_jsetstatic_NORMAL_PRIORITY(jvalue)
    integer(4), value :: jvalue
    ThreadPool_jset_NORMAL_PRIORITY = .true.
    ThreadPool_jcell_NORMAL_PRIORITY = jvalue
  end subroutine

  recursive function ThreadPool_jnew_3(j_poolName, j_numThreads, j_priority) result(this)
    character(len=*), intent(in) :: j_poolName
    integer(4), value :: j_numThreads
    integer(4), value :: j_priority
    class(ThreadPool), pointer :: this
    allocate(this)
    this%jclass = 'ThreadPool'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_NULL_RUNNABLE => NullRunnable_jm_getInstance_0()
    this%f_threadPoolStrings => ThreadPoolStrings_jm_getInstance_0()
    this%f_threadObjectUtil => ThreadObjectUtil_jm_getInstance_0()
    
    this%f_taskQueue => BasicArrayListD_jnew_0()
    
    
    this%f_currentPriorityRunnable => this%f_threadObjectUtil%f_NULL_PRIORITY_RUNNABLE
        continue
  end function

  recursive subroutine ThreadPool_jm_runAPriorityTask_0(this)
    class(ThreadPool), target :: this
    class(JObject), pointer :: j_runnable
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_currentPriorityRunnable%jm_isDone_0())) then
            call this%f_currentPriorityRunnable%jm_run_0()
        else
            j_runnable => this%jm_getTask_0()
            if (JR_same(j_runnable, this%f_NULL_RUNNABLE)) then
                return
            end if
            this%f_currentPriorityRunnable => PriorityRunnable_jcast(j_runnable)
            if ((.not. (JR_same(this%f_currentPriorityRunnable, this%f_threadObjectUtil%f_NULL_PRIORITY_RUNNABLE)))) then
                call this%f_currentPriorityRunnable%jm_reset_0()
                call this%f_currentPriorityRunnable%jm_run_0()
            end if
        end if
  end subroutine

  recursive subroutine ThreadPool_jm_runATask_0(this)
    class(ThreadPool), target :: this
    class(JObject), pointer :: j_runnable
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_runnable => this%jm_getTask_0()
        if (associated(j_runnable)) then
            call j_runnable%jm_run_0()
        end if
  end subroutine

  recursive subroutine ThreadPool_jm_init_0(this)
    class(ThreadPool), target :: this
        if ((.not. this%f_isAlive)) then
            this%f_isAlive = .true.
            this%f_taskQueue => BasicArrayListD_jnew_0()
        end if
  end subroutine

  recursive subroutine ThreadPool_jm_runTaskWithPriority_1(this, j_task)
    class(ThreadPool), target :: this
    class(PriorityRunnable), target, optional :: j_task
    integer(4) :: j_size
    class(PriorityRunnable), pointer :: j_runnable
    class(PriorityRunnable), pointer :: j_lowerPriorityRunnable
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_isAlive)) then
            call this%jm_init_0()
        end if
        if (present(j_task)) then
            j_size = this%f_taskQueue%jm_size_0()
            continue
            j_lowerPriorityRunnable => this%f_threadObjectUtil%f_NULL_PRIORITY_RUNNABLE
            j_index = 0
            do while ((j_index < j_size))
                j_runnable => PriorityRunnable_jcast(this%f_taskQueue%jm_get_1(j_index))
                if ((j_runnable%jm_getPriority_0() > j_task%jm_getPriority_0())) then
                    j_lowerPriorityRunnable => j_runnable
                    exit
                end if
                j_index = j_index + 1
            end do
            if (JR_same(j_lowerPriorityRunnable, this%f_threadObjectUtil%f_NULL_PRIORITY_RUNNABLE)) then
                jdiscardBoolean = this%f_taskQueue%jm_add_1(j_task)
            else
                j_index = this%f_taskQueue%jm_indexOf_1(j_lowerPriorityRunnable)
                call this%f_taskQueue%jm_addAt_2(j_index, j_task)
            end if
        end if
  end subroutine

  recursive subroutine ThreadPool_jm_runTask_1(this, j_task)
    class(ThreadPool), target :: this
    class(JObject), target, optional :: j_task
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_isAlive)) then
            call this%jm_init_0()
        end if
        if (present(j_task)) then
            jdiscardBoolean = this%f_taskQueue%jm_add_1(j_task)
        end if
  end subroutine

  recursive function ThreadPool_jm_getTask_0(this) result(jresult)
    class(ThreadPool), target :: this
    class(JObject), pointer :: jresult
        if (this%f_taskQueue%jm_isEmpty_0()) then
            jresult => this%f_NULL_RUNNABLE
            return
        end if
        jresult => this%f_taskQueue%jm_removeAt_1(0)
        return
  end function

  recursive subroutine ThreadPool_jm_clear_0(this)
    class(ThreadPool), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_taskQueue%jm_clear_0()
  end subroutine

  recursive subroutine ThreadPool_jm_close_0(this)
    class(ThreadPool), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_isAlive) then
            this%f_isAlive = .false.
            call this%f_taskQueue%jm_clear_0()
            this%f_currentPriorityRunnable => this%f_threadObjectUtil%f_NULL_PRIORITY_RUNNABLE
        end if
  end subroutine

  recursive subroutine ThreadPool_jm_join_0(this)
    class(ThreadPool), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_isAlive = .false.
        call this%f_taskQueue%jm_clear_0()
        this%f_currentPriorityRunnable => this%f_threadObjectUtil%f_NULL_PRIORITY_RUNNABLE
  end subroutine

  recursive function ThreadPool_jm_isBusy_0(this) result(jresult)
    class(ThreadPool), target :: this
    logical :: jresult
        if ((.not. this%f_isAlive)) then
            jresult = .false.
            return
        end if
        if ((this%f_taskQueue%jm_size_0() > 0)) then
            jresult = .true.
            return
        end if
        if (this%f_runningTask) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive subroutine ThreadPool_jm_threadStarted_0(this)
    class(ThreadPool), target :: this
    continue
  end subroutine

  recursive subroutine ThreadPool_jm_threadStopped_0(this)
    class(ThreadPool), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%f_numThreads == 1)) then
            this%f_isAlive = .false.
            call this%f_taskQueue%jm_clear_0()
            this%f_currentPriorityRunnable => this%f_threadObjectUtil%f_NULL_PRIORITY_RUNNABLE
        end if
  end subroutine

  recursive subroutine ThreadPool_jm_startTask_1(this, j_task)
    class(ThreadPool), target :: this
    class(JObject), target, optional :: j_task
    continue
  end subroutine

  recursive subroutine ThreadPool_jm_completedTask_1(this, j_task)
    class(ThreadPool), target :: this
    class(JObject), target, optional :: j_task
    continue
  end subroutine
end module ThreadPool_m

