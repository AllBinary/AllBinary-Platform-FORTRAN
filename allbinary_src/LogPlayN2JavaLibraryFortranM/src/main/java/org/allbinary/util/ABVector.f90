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
module ABVector_m
  use JR_m
  use Vector_m
  implicit none

  type, extends(Vector) :: ABVector
  contains
    procedure :: jm_ensureCapacity_1 => ABVector_jm_ensureCapacity_1
    procedure :: jm_capacity_0 => ABVector_jm_capacity_0
    procedure :: jm_size_0 => ABVector_jm_size_0
    procedure :: jm_isEmpty_0 => ABVector_jm_isEmpty_0
    procedure :: jm_contains_1 => ABVector_jm_contains_1
    procedure :: jm_indexOf_1 => ABVector_jm_indexOf_1
    procedure :: jm_lastIndexOf_1 => ABVector_jm_lastIndexOf_1
    procedure :: jm_elementAt_1 => ABVector_jm_elementAt_1
    procedure :: jm_firstElement_0 => ABVector_jm_firstElement_0
    procedure :: jm_lastElement_0 => ABVector_jm_lastElement_0
    procedure :: jm_setElementAt_2 => ABVector_jm_setElementAt_2
    procedure :: jm_removeElementAt_1 => ABVector_jm_removeElementAt_1
    procedure :: jm_addElement_1 => ABVector_jm_addElement_1
    procedure :: jm_insertElementAt_2 => ABVector_jm_insertElementAt_2
    procedure :: jm_removeElement_1 => ABVector_jm_removeElement_1
    procedure :: jm_removeAllElements_0 => ABVector_jm_removeAllElements_0
    procedure :: jm_clone_0 => ABVector_jm_clone_0
    procedure :: jm_toArray_0 => ABVector_jm_toArray_0
    procedure :: jm_set_2 => ABVector_jm_set_2
    procedure :: jm_add_1 => ABVector_jm_add_1
    procedure :: jm_remove_1 => ABVector_jm_remove_1
    procedure :: jm_add_2 => ABVector_jm_add_2
    procedure :: jm_remove_1b => ABVector_jm_remove_1b
    procedure :: jm_clear_0 => ABVector_jm_clear_0
    procedure :: jm_equals_1 => ABVector_jm_equals_1
    procedure :: jm_hashCode_0 => ABVector_jm_hashCode_0
    procedure :: jm_toString_0 => ABVector_jm_toString_0
    procedure :: jm_removeRange_2 => ABVector_jm_removeRange_2
  end type


contains

  function ABVector_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ABVector), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ABVector)
      jresult => object
    end select
  end function

  function ABVector_jnew_0() result(this)
    class(ABVector), pointer :: this
    allocate(this)
    this%jclass = 'ABVector'
  end function

  recursive subroutine ABVector_jm_ensureCapacity_1(this, j_minCapacity)
    class(ABVector), target :: this
    integer(4), value :: j_minCapacity
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Vector%jm_ensureCapacity_1(j_minCapacity)
  end subroutine

  recursive function ABVector_jm_capacity_0(this) result(jresult)
    class(ABVector), target :: this
    integer(4) :: jresult
        jresult = this%Vector%jm_capacity_0()
        return
  end function

  recursive function ABVector_jm_size_0(this) result(jresult)
    class(ABVector), target :: this
    integer(4) :: jresult
        jresult = this%Vector%jm_size_0()
        return
  end function

  recursive function ABVector_jm_isEmpty_0(this) result(jresult)
    class(ABVector), target :: this
    logical :: jresult
        jresult = this%Vector%jm_isEmpty_0()
        return
  end function

  recursive function ABVector_jm_contains_1(this, j_elem) result(jresult)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_elem
    logical :: jresult
        jresult = this%Vector%jm_contains_1(j_elem)
        return
  end function

  recursive function ABVector_jm_indexOf_1(this, j_elem) result(jresult)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_elem
    integer(4) :: jresult
        jresult = this%Vector%jm_indexOf_1(j_elem)
        return
  end function

  recursive function ABVector_jm_lastIndexOf_1(this, j_elem) result(jresult)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_elem
    integer(4) :: jresult
        jresult = this%Vector%jm_lastIndexOf_1(j_elem)
        return
  end function

  recursive function ABVector_jm_elementAt_1(this, j_index) result(jresult)
    class(ABVector), target :: this
    integer(4), value :: j_index
    class(JObject), pointer :: jresult
        jresult => this%Vector%jm_elementAt_1(j_index)
        return
  end function

  recursive function ABVector_jm_firstElement_0(this) result(jresult)
    class(ABVector), target :: this
    class(JObject), pointer :: jresult
        jresult => this%Vector%jm_firstElement_0()
        return
  end function

  recursive function ABVector_jm_lastElement_0(this) result(jresult)
    class(ABVector), target :: this
    class(JObject), pointer :: jresult
        jresult => this%Vector%jm_lastElement_0()
        return
  end function

  recursive subroutine ABVector_jm_setElementAt_2(this, j_obj, j_index)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_obj
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Vector%jm_setElementAt_2(j_obj, j_index)
  end subroutine

  recursive subroutine ABVector_jm_removeElementAt_1(this, j_index)
    class(ABVector), target :: this
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Vector%jm_removeElementAt_1(j_index)
  end subroutine

  recursive subroutine ABVector_jm_addElement_1(this, j_obj)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_obj
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Vector%jm_addElement_1(j_obj)
  end subroutine

  recursive subroutine ABVector_jm_insertElementAt_2(this, j_obj, j_index)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_obj
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Vector%jm_insertElementAt_2(j_obj, j_index)
  end subroutine

  recursive function ABVector_jm_removeElement_1(this, j_obj) result(jresult)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_obj
    logical :: jresult
        jresult = this%Vector%jm_removeElement_1(j_obj)
        return
  end function

  recursive subroutine ABVector_jm_removeAllElements_0(this)
    class(ABVector), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Vector%jm_removeAllElements_0()
  end subroutine

  recursive function ABVector_jm_clone_0(this) result(jresult)
    class(ABVector), target :: this
    class(JObject), pointer :: jresult
        jresult => this%Vector%jm_clone_0()
        return
  end function

  recursive function ABVector_jm_toArray_0(this) result(jresult)
    class(ABVector), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%Vector%jm_toArray_0()
        return
  end function

  recursive function ABVector_jm_set_2(this, j_index, j_element) result(jresult)
    class(ABVector), target :: this
    integer(4), value :: j_index
    class(JObject), target, optional :: j_element
    class(JObject), pointer :: jresult
        jresult => this%Vector%jm_set_2(j_index, j_element)
        return
  end function

  recursive function ABVector_jm_add_1(this, j_element) result(jresult)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_element
    logical :: jresult
        jresult = this%Vector%jm_add_1(j_element)
        return
  end function

  recursive function ABVector_jm_remove_1(this, j_obj) result(jresult)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_obj
    logical :: jresult
        jresult = this%Vector%jm_remove_1(j_obj)
        return
  end function

  recursive subroutine ABVector_jm_add_2(this, j_index, j_element)
    class(ABVector), target :: this
    integer(4), value :: j_index
    class(JObject), target, optional :: j_element
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Vector%jm_add_2(j_index, j_element)
  end subroutine

  recursive function ABVector_jm_remove_1b(this, j_index) result(jresult)
    class(ABVector), target :: this
    integer(4), value :: j_index
    class(JObject), pointer :: jresult
        jresult => this%Vector%jm_remove_1b(j_index)
        return
  end function

  recursive subroutine ABVector_jm_clear_0(this)
    class(ABVector), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Vector%jm_clear_0()
  end subroutine

  recursive function ABVector_jm_equals_1(this, j_obj) result(jresult)
    class(ABVector), target :: this
    class(JObject), target, optional :: j_obj
    logical :: jresult
        jresult = this%Vector%jm_equals_1(j_obj)
        return
  end function

  recursive function ABVector_jm_hashCode_0(this) result(jresult)
    class(ABVector), target :: this
    integer(4) :: jresult
        jresult = this%Vector%jm_hashCode_0()
        return
  end function

  recursive function ABVector_jm_toString_0(this) result(jresult)
    class(ABVector), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%Vector%jm_toString_0()
        return
  end function

  recursive subroutine ABVector_jm_removeRange_2(this, j_fromIndex, j_toIndex)
    class(ABVector), target :: this
    integer(4), value :: j_fromIndex
    integer(4), value :: j_toIndex
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Vector%jm_removeRange_2(j_fromIndex, j_toIndex)
  end subroutine
end module ABVector_m

function ABVector_jnew_0_jext() result(this)
  use ABVector_m, only: JObject, ABVector_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ABVector_jnew_0()
end function

