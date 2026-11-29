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
module JvmStatisticsMapping_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TableMappingInterface_m
  use StdUtil_m
  use JvmStatistics_m
  use JvmStatisticsData_m
  implicit none

  type, extends(JvmStatistics) :: JvmStatisticsMapping
  contains
    procedure :: jm_toHashMap_0 => JvmStatisticsMapping_jm_toHashMap_0
    procedure :: jm_getKey_0 => JvmStatisticsMapping_jm_getKey_0
    procedure :: jm_toVector_0 => JvmStatisticsMapping_jm_toVector_0
  end type

  ! JvmStatisticsMapping used as a TableMappingInterface
  type, extends(TableMappingInterface) :: JvmStatisticsMapping_jas_TableMappingInterface
    class(JvmStatisticsMapping), pointer :: jtarget => null()
  contains
    procedure :: jm_toHashMap_0 => JvmStatisticsMapping_jas_TableMappingInterface_jm_toHashMap_0
    procedure :: jm_getKey_0 => JvmStatisticsMapping_jas_TableMappingInterface_jm_getKey_0
    procedure :: jm_toVector_0 => JvmStatisticsMapping_jas_TableMappingInterface_jm_toVector_0
  end type


contains

  function JvmStatisticsMapping_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JvmStatisticsMapping), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JvmStatisticsMapping)
      jresult => object
    class is (JvmStatisticsMapping_jas_TableMappingInterface)
      jresult => object%jtarget
    end select
  end function

  function JvmStatisticsMapping_jas_TableMappingInterface_jnew(object) result(jresult)
    class(JvmStatisticsMapping), target :: object
    class(JvmStatisticsMapping_jas_TableMappingInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'JvmStatisticsMapping'
    jresult%jtarget => object
  end function

  recursive function JvmStatisticsMapping_jas_TableMappingInterface_jm_toHashMap_0(this) result(jresult)
    class(JvmStatisticsMapping_jas_TableMappingInterface), target :: this
    class(HashMap), pointer :: jresult
    jresult => this%jtarget%jm_toHashMap_0()
  end function

  recursive function JvmStatisticsMapping_jas_TableMappingInterface_jm_getKey_0(this) result(jresult)
    class(JvmStatisticsMapping_jas_TableMappingInterface), target :: this
    class(JObject), pointer :: jresult
    jresult => this%jtarget%jm_getKey_0()
  end function

  recursive function JvmStatisticsMapping_jas_TableMappingInterface_jm_toVector_0(this) result(jresult)
    class(JvmStatisticsMapping_jas_TableMappingInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_toVector_0()
  end function

  recursive function JvmStatisticsMapping_jnew_0() result(this)
    class(JvmStatisticsMapping), pointer :: this
    allocate(this)
    this%jclass = 'JvmStatisticsMapping'
        continue ! super()
  end function

  recursive function JvmStatisticsMapping_jm_toHashMap_0(this) result(jresult)
    class(JvmStatisticsMapping), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_FREE_MEMORY_BYTES(), this%jm_getFreeMemoryBytesString_0())
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_FREE_MEMORY_KILOBYTES(), this%jm_getFreeMemoryKilobytesString_0())
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_FREE_MEMORY_MEGABYTES(), this%jm_getFreeMemoryMegabytesString_0())
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_MAX_MEMORY_BYTES(), this%jm_getMaxMemoryBytesString_0())
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_MAX_MEMORY_KILOBYTES(), this%jm_getMaxMemoryKilobytesString_0())
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_MAX_MEMORY_MEGABYTES(), this%jm_getMaxMemoryMegabytesString_0())
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_NUMBER_OF_THREADS(), this%jm_getNumberOfThreadsString_0())
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_TOTAL_MEMORY_BYTES(), this%jm_getTotalMemoryBytesString_0())
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_TOTAL_MEMORY_KILOBYTES(), this%jm_getTotalMemoryKilobytesString_0())
        jdiscardRef => j_hashMap%jm_put_2(JvmStatisticsData_jstatic_TOTAL_MEMORY_MEGABYTES(), this%jm_getTotalMemoryMegabytesString_0())
        jresult => j_hashMap
        return
  end function

  recursive function JvmStatisticsMapping_jm_getKey_0(this) result(jresult)
    class(JvmStatisticsMapping), target :: this
    class(JObject), pointer :: jresult
        jresult => JR_boxString(JvmStatisticsData_jstatic_NAME())
        return
  end function

  recursive function JvmStatisticsMapping_jm_toVector_0(this) result(jresult)
    class(JvmStatisticsMapping), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getFreeMemoryBytesString_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getFreeMemoryKilobytesString_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getFreeMemoryMegabytesString_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getMaxMemoryBytesString_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getMaxMemoryKilobytesString_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getMaxMemoryMegabytesString_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getNumberOfThreadsString_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getTotalMemoryBytesString_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getTotalMemoryKilobytesString_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getTotalMemoryMegabytesString_0())
        jresult => j_vector
        return
  end function
end module JvmStatisticsMapping_m

function JvmStatisticsMapping_jnew_0_jext() result(this)
  use JvmStatisticsMapping_m, only: JObject, JvmStatisticsMapping_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => JvmStatisticsMapping_jnew_0()
end function

