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
module JvmStatistics_m
  use JR_m
  use Long_m
  use Thread_m
  use Runtime_m
  use Long_m
  implicit none

  type, extends(JObject) :: JvmStatistics
    class(Runtime), pointer :: f_runtime => null()
  contains
    procedure :: jm_getFreeMemoryBytes_0 => JvmStatistics_jm_getFreeMemoryBytes_0
    procedure :: jm_getFreeMemoryKilobytes_0 => JvmStatistics_jm_getFreeMemoryKilobytes_0
    procedure :: jm_getFreeMemoryMegabytes_0 => JvmStatistics_jm_getFreeMemoryMegabytes_0
    procedure :: jm_getMaxMemoryBytes_0 => JvmStatistics_jm_getMaxMemoryBytes_0
    procedure :: jm_getMaxMemoryKilobytes_0 => JvmStatistics_jm_getMaxMemoryKilobytes_0
    procedure :: jm_getMaxMemoryMegabytes_0 => JvmStatistics_jm_getMaxMemoryMegabytes_0
    procedure :: jm_getTotalMemoryBytes_0 => JvmStatistics_jm_getTotalMemoryBytes_0
    procedure :: jm_getTotalMemoryKilobytes_0 => JvmStatistics_jm_getTotalMemoryKilobytes_0
    procedure :: jm_getTotalMemoryMegabytes_0 => JvmStatistics_jm_getTotalMemoryMegabytes_0
    procedure :: jm_getFreeMemoryBytesLong_0 => JvmStatistics_jm_getFreeMemoryBytesLong_0
    procedure :: jm_getFreeMemoryKilobytesLong_0 => JvmStatistics_jm_getFreeMemoryKilobytesLong_0
    procedure :: jm_getFreeMemoryMegabytesLong_0 => JvmStatistics_jm_getFreeMemoryMegabytesLong_0
    procedure :: jm_getMaxMemoryBytesLong_0 => JvmStatistics_jm_getMaxMemoryBytesLong_0
    procedure :: jm_getMaxMemoryKilobytesLong_0 => JvmStatistics_jm_getMaxMemoryKilobytesLong_0
    procedure :: jm_getMaxMemoryMegabytesLong_0 => JvmStatistics_jm_getMaxMemoryMegabytesLong_0
    procedure :: jm_getTotalMemoryBytesLong_0 => JvmStatistics_jm_getTotalMemoryBytesLong_0
    procedure :: jm_getTotalMemoryKilobytesLong_0 => JvmStatistics_jm_getTotalMemoryKilobytesLong_0
    procedure :: jm_getTotalMemoryMegabytesLong_0 => JvmStatistics_jm_getTotalMemoryMegabytesLong_0
    procedure :: jm_getFreeMemoryBytesString_0 => JvmStatistics_jm_getFreeMemoryBytesString_0
    procedure :: jm_getFreeMemoryKilobytesString_0 => JvmStatistics_jm_getFreeMemoryKilobytesString_0
    procedure :: jm_getFreeMemoryMegabytesString_0 => JvmStatistics_jm_getFreeMemoryMegabytesString_0
    procedure :: jm_getMaxMemoryBytesString_0 => JvmStatistics_jm_getMaxMemoryBytesString_0
    procedure :: jm_getMaxMemoryKilobytesString_0 => JvmStatistics_jm_getMaxMemoryKilobytesString_0
    procedure :: jm_getMaxMemoryMegabytesString_0 => JvmStatistics_jm_getMaxMemoryMegabytesString_0
    procedure :: jm_getTotalMemoryBytesString_0 => JvmStatistics_jm_getTotalMemoryBytesString_0
    procedure :: jm_getTotalMemoryKilobytesString_0 => JvmStatistics_jm_getTotalMemoryKilobytesString_0
    procedure :: jm_getTotalMemoryMegabytesString_0 => JvmStatistics_jm_getTotalMemoryMegabytesString_0
    procedure :: jm_getNumberOfThreads_0 => JvmStatistics_jm_getNumberOfThreads_0
    procedure :: jm_getNumberOfThreadsLong_0 => JvmStatistics_jm_getNumberOfThreadsLong_0
    procedure :: jm_getNumberOfThreadsString_0 => JvmStatistics_jm_getNumberOfThreadsString_0
    procedure :: jm_collectGarbage_0 => JvmStatistics_jm_collectGarbage_0
  end type


contains

  function JvmStatistics_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JvmStatistics), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JvmStatistics)
      jresult => object
    end select
  end function

  recursive function JvmStatistics_jnew_0() result(this)
    class(JvmStatistics), pointer :: this
    allocate(this)
    this%jclass = 'JvmStatistics'
    
        this%f_runtime => Runtime_jm_getRuntime_0()
  end function

  recursive function JvmStatistics_jm_getFreeMemoryBytes_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%f_runtime%jm_freeMemory_0()
        return
  end function

  recursive function JvmStatistics_jm_getFreeMemoryKilobytes_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = (this%jm_getFreeMemoryBytes_0() / 1024_8)
        return
  end function

  recursive function JvmStatistics_jm_getFreeMemoryMegabytes_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = (this%jm_getFreeMemoryKilobytes_0() / 1024_8)
        return
  end function

  recursive function JvmStatistics_jm_getMaxMemoryBytes_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%f_runtime%jm_maxMemory_0()
        return
  end function

  recursive function JvmStatistics_jm_getMaxMemoryKilobytes_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = (this%jm_getMaxMemoryBytes_0() / 1024_8)
        return
  end function

  recursive function JvmStatistics_jm_getMaxMemoryMegabytes_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = (this%jm_getMaxMemoryKilobytes_0() / 1024_8)
        return
  end function

  recursive function JvmStatistics_jm_getTotalMemoryBytes_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%f_runtime%jm_totalMemory_0()
        return
  end function

  recursive function JvmStatistics_jm_getTotalMemoryKilobytes_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = (this%jm_getTotalMemoryBytes_0() / 1024_8)
        return
  end function

  recursive function JvmStatistics_jm_getTotalMemoryMegabytes_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = (this%jm_getTotalMemoryKilobytes_0() / 1024_8)
        return
  end function

  recursive function JvmStatistics_jm_getFreeMemoryBytesLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getFreeMemoryBytes_0()
        return
  end function

  recursive function JvmStatistics_jm_getFreeMemoryKilobytesLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getFreeMemoryKilobytes_0()
        return
  end function

  recursive function JvmStatistics_jm_getFreeMemoryMegabytesLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getFreeMemoryMegabytes_0()
        return
  end function

  recursive function JvmStatistics_jm_getMaxMemoryBytesLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getMaxMemoryBytes_0()
        return
  end function

  recursive function JvmStatistics_jm_getMaxMemoryKilobytesLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getMaxMemoryKilobytes_0()
        return
  end function

  recursive function JvmStatistics_jm_getMaxMemoryMegabytesLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getMaxMemoryMegabytes_0()
        return
  end function

  recursive function JvmStatistics_jm_getTotalMemoryBytesLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getTotalMemoryBytes_0()
        return
  end function

  recursive function JvmStatistics_jm_getTotalMemoryKilobytesLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getTotalMemoryKilobytes_0()
        return
  end function

  recursive function JvmStatistics_jm_getTotalMemoryMegabytesLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getTotalMemoryMegabytes_0()
        return
  end function

  recursive function JvmStatistics_jm_getFreeMemoryBytesString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp1
        jtemp1 = this%jm_getFreeMemoryBytesLong_0()
        jresult = JR_toString(jtemp1)
        return
  end function

  recursive function JvmStatistics_jm_getFreeMemoryKilobytesString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp2
        jtemp2 = this%jm_getFreeMemoryKilobytesLong_0()
        jresult = JR_toString(jtemp2)
        return
  end function

  recursive function JvmStatistics_jm_getFreeMemoryMegabytesString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp3
        jtemp3 = this%jm_getFreeMemoryMegabytesLong_0()
        jresult = JR_toString(jtemp3)
        return
  end function

  recursive function JvmStatistics_jm_getMaxMemoryBytesString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp4
        jtemp4 = this%jm_getMaxMemoryBytesLong_0()
        jresult = JR_toString(jtemp4)
        return
  end function

  recursive function JvmStatistics_jm_getMaxMemoryKilobytesString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp5
        jtemp5 = this%jm_getMaxMemoryKilobytesLong_0()
        jresult = JR_toString(jtemp5)
        return
  end function

  recursive function JvmStatistics_jm_getMaxMemoryMegabytesString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp6
        jtemp6 = this%jm_getMaxMemoryMegabytesLong_0()
        jresult = JR_toString(jtemp6)
        return
  end function

  recursive function JvmStatistics_jm_getTotalMemoryBytesString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp7
        jtemp7 = this%jm_getTotalMemoryBytesLong_0()
        jresult = JR_toString(jtemp7)
        return
  end function

  recursive function JvmStatistics_jm_getTotalMemoryKilobytesString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp8
        jtemp8 = this%jm_getTotalMemoryKilobytesLong_0()
        jresult = JR_toString(jtemp8)
        return
  end function

  recursive function JvmStatistics_jm_getTotalMemoryMegabytesString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp9
        jtemp9 = this%jm_getTotalMemoryMegabytesLong_0()
        jresult = JR_toString(jtemp9)
        return
  end function

  recursive function JvmStatistics_jm_getNumberOfThreads_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = int(Thread_jm_activeCount_0(), 8)
        return
  end function

  recursive function JvmStatistics_jm_getNumberOfThreadsLong_0(this) result(jresult)
    class(JvmStatistics), target :: this
    integer(8) :: jresult
        jresult = this%jm_getNumberOfThreads_0()
        return
  end function

  recursive function JvmStatistics_jm_getNumberOfThreadsString_0(this) result(jresult)
    class(JvmStatistics), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp10
        jtemp10 = this%jm_getNumberOfThreadsLong_0()
        jresult = JR_toString(jtemp10)
        return
  end function

  recursive subroutine JvmStatistics_jm_collectGarbage_0(this)
    class(JvmStatistics), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_runtime%jm_gc_0()
  end subroutine
end module JvmStatistics_m

