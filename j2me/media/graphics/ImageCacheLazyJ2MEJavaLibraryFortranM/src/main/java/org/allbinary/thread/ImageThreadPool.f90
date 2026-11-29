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
module ImageThreadPool_m
  use JR_m
  use LogUtil_m
  use ThreadPool_m
  implicit none

  type, extends(ThreadPool) :: ImageThreadPool
  contains
    procedure :: jm_runTask_1 => ImageThreadPool_jm_runTask_1
    procedure :: jm_startTask_1 => ImageThreadPool_jm_startTask_1
    procedure :: jm_completedTask_1 => ImageThreadPool_jm_completedTask_1
  end type

  class(ThreadPool), pointer, save :: ImageThreadPool_jcell_instance => null()
  logical, save :: ImageThreadPool_jset_instance = .false.

contains

  function ImageThreadPool_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageThreadPool), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageThreadPool)
      jresult => object
    end select
  end function

  function ImageThreadPool_jstatic_instance() result(jresult)
    class(ThreadPool), pointer :: jresult
    if (.not. ImageThreadPool_jset_instance) then
      ImageThreadPool_jset_instance = .true.
      ImageThreadPool_jcell_instance => ImageThreadPool_jnew_3('ImageLoader', 1, ThreadPool_jstatic_NORMAL_PRIORITY())
    end if
    jresult => ImageThreadPool_jcell_instance
  end function

  subroutine ImageThreadPool_jsetstatic_instance(jvalue)
    class(ThreadPool), target, optional :: jvalue
    ImageThreadPool_jset_instance = .true.
    if (present(jvalue)) then
      ImageThreadPool_jcell_instance => jvalue
    else
      ImageThreadPool_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageThreadPool_jnew_3(j_poolName, j_numThreads, j_priority) result(this)
    character(len=*), intent(in) :: j_poolName
    integer(4), value :: j_numThreads
    integer(4), value :: j_priority
    class(ImageThreadPool), pointer :: this
    allocate(this)
    this%jclass = 'ImageThreadPool'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function ImageThreadPool_jm_getInstance_0() result(jresult)
    class(ThreadPool), pointer :: jresult
        jresult => ImageThreadPool_jstatic_instance()
        return
  end function

  recursive subroutine ImageThreadPool_jm_runTask_1(this, j_task)
    class(ImageThreadPool), target :: this
    class(JObject), target, optional :: j_task
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ThreadPool%jm_runTask_1(j_task)
  end subroutine

  recursive subroutine ImageThreadPool_jm_startTask_1(this, j_task)
    class(ImageThreadPool), target :: this
    class(JObject), target, optional :: j_task
    continue
  end subroutine

  recursive subroutine ImageThreadPool_jm_completedTask_1(this, j_task)
    class(ImageThreadPool), target :: this
    class(JObject), target, optional :: j_task
    continue
  end subroutine
end module ImageThreadPool_m

function ImageThreadPool_jnew_3_jext(p1, p2, p3) result(this)
  use ImageThreadPool_m, only: JObject, ImageThreadPool_jnew_3
  implicit none
      character(len=*), intent(in) :: p1
      integer(4), value :: p2
      integer(4), value :: p3
  class(JObject), pointer :: this
  this => ImageThreadPool_jnew_3(p1, p2, p3)
end function

