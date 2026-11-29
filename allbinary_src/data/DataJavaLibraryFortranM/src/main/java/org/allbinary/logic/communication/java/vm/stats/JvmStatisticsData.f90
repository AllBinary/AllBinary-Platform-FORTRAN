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
! package org.allbinary.logic.communication.java.vm.stats
module JvmStatisticsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: JvmStatisticsData
  end type

  character(len=:), allocatable, save :: JvmStatisticsData_jcell_JVM_STATISTICS
  logical, save :: JvmStatisticsData_jset_JVM_STATISTICS = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_NAME
  logical, save :: JvmStatisticsData_jset_NAME = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_TOTAL_MEMORY_BYTES
  logical, save :: JvmStatisticsData_jset_TOTAL_MEMORY_BYTES = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_TOTAL_MEMORY_KILOBYTES
  logical, save :: JvmStatisticsData_jset_TOTAL_MEMORY_KILOBYTES = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_TOTAL_MEMORY_MEGABYTES
  logical, save :: JvmStatisticsData_jset_TOTAL_MEMORY_MEGABYTES = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_FREE_MEMORY_BYTES
  logical, save :: JvmStatisticsData_jset_FREE_MEMORY_BYTES = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_FREE_MEMORY_KILOBYTES
  logical, save :: JvmStatisticsData_jset_FREE_MEMORY_KILOBYTES = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_FREE_MEMORY_MEGABYTES
  logical, save :: JvmStatisticsData_jset_FREE_MEMORY_MEGABYTES = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_MAX_MEMORY_BYTES
  logical, save :: JvmStatisticsData_jset_MAX_MEMORY_BYTES = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_MAX_MEMORY_KILOBYTES
  logical, save :: JvmStatisticsData_jset_MAX_MEMORY_KILOBYTES = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_MAX_MEMORY_MEGABYTES
  logical, save :: JvmStatisticsData_jset_MAX_MEMORY_MEGABYTES = .false.
  character(len=:), allocatable, save :: JvmStatisticsData_jcell_NUMBER_OF_THREADS
  logical, save :: JvmStatisticsData_jset_NUMBER_OF_THREADS = .false.

contains

  function JvmStatisticsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JvmStatisticsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JvmStatisticsData)
      jresult => object
    end select
  end function

  function JvmStatisticsData_jstatic_JVM_STATISTICS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_JVM_STATISTICS) then
      JvmStatisticsData_jset_JVM_STATISTICS = .true.
      JvmStatisticsData_jcell_JVM_STATISTICS = 'JVM_STATISTICS_'
    end if
    jresult = JvmStatisticsData_jcell_JVM_STATISTICS
  end function

  subroutine JvmStatisticsData_jsetstatic_JVM_STATISTICS(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_JVM_STATISTICS = .true.
    JvmStatisticsData_jcell_JVM_STATISTICS = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_NAME) then
      JvmStatisticsData_jset_NAME = .true.
      JvmStatisticsData_jcell_NAME = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'NAME')
    end if
    jresult = JvmStatisticsData_jcell_NAME
  end function

  subroutine JvmStatisticsData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_NAME = .true.
    JvmStatisticsData_jcell_NAME = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_TOTAL_MEMORY_BYTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_TOTAL_MEMORY_BYTES) then
      JvmStatisticsData_jset_TOTAL_MEMORY_BYTES = .true.
      JvmStatisticsData_jcell_TOTAL_MEMORY_BYTES = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'TOTAL_MEMORY_BYTES')
    end if
    jresult = JvmStatisticsData_jcell_TOTAL_MEMORY_BYTES
  end function

  subroutine JvmStatisticsData_jsetstatic_TOTAL_MEMORY_BYTES(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_TOTAL_MEMORY_BYTES = .true.
    JvmStatisticsData_jcell_TOTAL_MEMORY_BYTES = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_TOTAL_MEMORY_KILOBYTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_TOTAL_MEMORY_KILOBYTES) then
      JvmStatisticsData_jset_TOTAL_MEMORY_KILOBYTES = .true.
      JvmStatisticsData_jcell_TOTAL_MEMORY_KILOBYTES = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'TOTAL_MEMORY_KILOBYTES')
    end if
    jresult = JvmStatisticsData_jcell_TOTAL_MEMORY_KILOBYTES
  end function

  subroutine JvmStatisticsData_jsetstatic_TOTAL_MEMORY_KILOBYTES(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_TOTAL_MEMORY_KILOBYTES = .true.
    JvmStatisticsData_jcell_TOTAL_MEMORY_KILOBYTES = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_TOTAL_MEMORY_MEGABYTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_TOTAL_MEMORY_MEGABYTES) then
      JvmStatisticsData_jset_TOTAL_MEMORY_MEGABYTES = .true.
      JvmStatisticsData_jcell_TOTAL_MEMORY_MEGABYTES = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'TOTAL_MEMORY_MEGABYTES')
    end if
    jresult = JvmStatisticsData_jcell_TOTAL_MEMORY_MEGABYTES
  end function

  subroutine JvmStatisticsData_jsetstatic_TOTAL_MEMORY_MEGABYTES(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_TOTAL_MEMORY_MEGABYTES = .true.
    JvmStatisticsData_jcell_TOTAL_MEMORY_MEGABYTES = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_FREE_MEMORY_BYTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_FREE_MEMORY_BYTES) then
      JvmStatisticsData_jset_FREE_MEMORY_BYTES = .true.
      JvmStatisticsData_jcell_FREE_MEMORY_BYTES = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'FREE_MEMORY_BYTES')
    end if
    jresult = JvmStatisticsData_jcell_FREE_MEMORY_BYTES
  end function

  subroutine JvmStatisticsData_jsetstatic_FREE_MEMORY_BYTES(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_FREE_MEMORY_BYTES = .true.
    JvmStatisticsData_jcell_FREE_MEMORY_BYTES = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_FREE_MEMORY_KILOBYTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_FREE_MEMORY_KILOBYTES) then
      JvmStatisticsData_jset_FREE_MEMORY_KILOBYTES = .true.
      JvmStatisticsData_jcell_FREE_MEMORY_KILOBYTES = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'FREE_MEMORY_KILOBYTES')
    end if
    jresult = JvmStatisticsData_jcell_FREE_MEMORY_KILOBYTES
  end function

  subroutine JvmStatisticsData_jsetstatic_FREE_MEMORY_KILOBYTES(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_FREE_MEMORY_KILOBYTES = .true.
    JvmStatisticsData_jcell_FREE_MEMORY_KILOBYTES = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_FREE_MEMORY_MEGABYTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_FREE_MEMORY_MEGABYTES) then
      JvmStatisticsData_jset_FREE_MEMORY_MEGABYTES = .true.
      JvmStatisticsData_jcell_FREE_MEMORY_MEGABYTES = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'FREE_MEMORY_MEGABYTES')
    end if
    jresult = JvmStatisticsData_jcell_FREE_MEMORY_MEGABYTES
  end function

  subroutine JvmStatisticsData_jsetstatic_FREE_MEMORY_MEGABYTES(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_FREE_MEMORY_MEGABYTES = .true.
    JvmStatisticsData_jcell_FREE_MEMORY_MEGABYTES = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_MAX_MEMORY_BYTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_MAX_MEMORY_BYTES) then
      JvmStatisticsData_jset_MAX_MEMORY_BYTES = .true.
      JvmStatisticsData_jcell_MAX_MEMORY_BYTES = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'MAX_MEMORY_BYTES')
    end if
    jresult = JvmStatisticsData_jcell_MAX_MEMORY_BYTES
  end function

  subroutine JvmStatisticsData_jsetstatic_MAX_MEMORY_BYTES(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_MAX_MEMORY_BYTES = .true.
    JvmStatisticsData_jcell_MAX_MEMORY_BYTES = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_MAX_MEMORY_KILOBYTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_MAX_MEMORY_KILOBYTES) then
      JvmStatisticsData_jset_MAX_MEMORY_KILOBYTES = .true.
      JvmStatisticsData_jcell_MAX_MEMORY_KILOBYTES = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'MAX_MEMORY_KILOBYTES')
    end if
    jresult = JvmStatisticsData_jcell_MAX_MEMORY_KILOBYTES
  end function

  subroutine JvmStatisticsData_jsetstatic_MAX_MEMORY_KILOBYTES(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_MAX_MEMORY_KILOBYTES = .true.
    JvmStatisticsData_jcell_MAX_MEMORY_KILOBYTES = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_MAX_MEMORY_MEGABYTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_MAX_MEMORY_MEGABYTES) then
      JvmStatisticsData_jset_MAX_MEMORY_MEGABYTES = .true.
      JvmStatisticsData_jcell_MAX_MEMORY_MEGABYTES = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'MAX_MEMORY_MEGABYTES')
    end if
    jresult = JvmStatisticsData_jcell_MAX_MEMORY_MEGABYTES
  end function

  subroutine JvmStatisticsData_jsetstatic_MAX_MEMORY_MEGABYTES(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_MAX_MEMORY_MEGABYTES = .true.
    JvmStatisticsData_jcell_MAX_MEMORY_MEGABYTES = jvalue
  end subroutine

  function JvmStatisticsData_jstatic_NUMBER_OF_THREADS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. JvmStatisticsData_jset_NUMBER_OF_THREADS) then
      JvmStatisticsData_jset_NUMBER_OF_THREADS = .true.
      JvmStatisticsData_jcell_NUMBER_OF_THREADS = (JvmStatisticsData_jstatic_JVM_STATISTICS() // 'NUMBER_OF_THREADS')
    end if
    jresult = JvmStatisticsData_jcell_NUMBER_OF_THREADS
  end function

  subroutine JvmStatisticsData_jsetstatic_NUMBER_OF_THREADS(jvalue)
    character(len=*), intent(in) :: jvalue
    JvmStatisticsData_jset_NUMBER_OF_THREADS = .true.
    JvmStatisticsData_jcell_NUMBER_OF_THREADS = jvalue
  end subroutine

  recursive function JvmStatisticsData_jnew_0() result(this)
    class(JvmStatisticsData), pointer :: this
    allocate(this)
    this%jclass = 'JvmStatisticsData'
        continue ! super()
  end function
end module JvmStatisticsData_m

