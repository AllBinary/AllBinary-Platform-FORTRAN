! 
! AllBinary Open License Version 1 
! Copyright (c) 2026 AllBinary 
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
! package org.allbinary.util
module ABHashMap_m
  use JR_m
  use HashMap_m
  use Map_m
  use Set_m
  implicit none

  type, extends(HashMap) :: ABHashMap
  contains
    procedure :: jm_size_0 => ABHashMap_jm_size_0
    procedure :: jm_isEmpty_0 => ABHashMap_jm_isEmpty_0
    procedure :: jm_get_1 => ABHashMap_jm_get_1
    procedure :: jm_containsKey_1 => ABHashMap_jm_containsKey_1
    procedure :: jm_put_2 => ABHashMap_jm_put_2
    procedure :: jm_putAll_1 => ABHashMap_jm_putAll_1
    procedure :: jm_remove_1 => ABHashMap_jm_remove_1
    procedure :: jm_clear_0 => ABHashMap_jm_clear_0
    procedure :: jm_containsValue_1 => ABHashMap_jm_containsValue_1
    procedure :: jm_keySet_0 => ABHashMap_jm_keySet_0
    procedure :: jm_entrySet_0 => ABHashMap_jm_entrySet_0
    procedure :: jm_getOrDefault_2 => ABHashMap_jm_getOrDefault_2
    procedure :: jm_putIfAbsent_2 => ABHashMap_jm_putIfAbsent_2
    procedure :: jm_clone_0 => ABHashMap_jm_clone_0
  end type


contains

  function ABHashMap_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ABHashMap), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ABHashMap)
      jresult => object
    end select
  end function

  function ABHashMap_jnew_0() result(this)
    class(ABHashMap), pointer :: this
    allocate(this)
    this%jclass = 'ABHashMap'
  end function

  recursive function ABHashMap_jm_size_0(this) result(jresult)
    class(ABHashMap), target :: this
    integer(4) :: jresult
        jresult = this%HashMap%jm_size_0()
        return
  end function

  recursive function ABHashMap_jm_isEmpty_0(this) result(jresult)
    class(ABHashMap), target :: this
    logical :: jresult
        jresult = this%HashMap%jm_isEmpty_0()
        return
  end function

  recursive function ABHashMap_jm_get_1(this, j_key) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), target, optional :: j_key
    class(JObject), pointer :: jresult
        jresult => this%HashMap%jm_get_1(j_key)
        return
  end function

  recursive function ABHashMap_jm_containsKey_1(this, j_key) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), target, optional :: j_key
    logical :: jresult
        jresult = this%HashMap%jm_containsKey_1(j_key)
        return
  end function

  recursive function ABHashMap_jm_put_2(this, j_key, j_value) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), target, optional :: j_key
    class(JObject), target, optional :: j_value
    class(JObject), pointer :: jresult
        jresult => this%HashMap%jm_put_2(j_key, j_value)
        return
  end function

  recursive subroutine ABHashMap_jm_putAll_1(this, j_map)
    class(ABHashMap), target :: this
    class(JObject), target, optional :: j_map
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%HashMap%jm_putAll_1(j_map)
  end subroutine

  recursive function ABHashMap_jm_remove_1(this, j_key) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), target, optional :: j_key
    class(JObject), pointer :: jresult
        jresult => this%HashMap%jm_remove_1(j_key)
        return
  end function

  recursive subroutine ABHashMap_jm_clear_0(this)
    class(ABHashMap), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%HashMap%jm_clear_0()
  end subroutine

  recursive function ABHashMap_jm_containsValue_1(this, j_value) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), target, optional :: j_value
    logical :: jresult
        jresult = this%HashMap%jm_containsValue_1(j_value)
        return
  end function

  recursive function ABHashMap_jm_keySet_0(this) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), pointer :: jresult
        jresult => this%HashMap%jm_keySet_0()
        return
  end function

  recursive function ABHashMap_jm_entrySet_0(this) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), pointer :: jresult
        jresult => this%HashMap%jm_entrySet_0()
        return
  end function

  recursive function ABHashMap_jm_getOrDefault_2(this, j_key, j_defaultValue) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), target, optional :: j_key
    class(JObject), target, optional :: j_defaultValue
    class(JObject), pointer :: jresult
        jresult => this%HashMap%jm_getOrDefault_2(j_key, j_defaultValue)
        return
  end function

  recursive function ABHashMap_jm_putIfAbsent_2(this, j_key, j_value) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), target, optional :: j_key
    class(JObject), target, optional :: j_value
    class(JObject), pointer :: jresult
        jresult => this%HashMap%jm_putIfAbsent_2(j_key, j_value)
        return
  end function

  recursive function ABHashMap_jm_clone_0(this) result(jresult)
    class(ABHashMap), target :: this
    class(JObject), pointer :: jresult
        jresult => this%HashMap%jm_clone_0()
        return
  end function
end module ABHashMap_m

function ABHashMap_jnew_0_jext() result(this)
  use ABHashMap_m, only: JObject, ABHashMap_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ABHashMap_jnew_0()
end function

