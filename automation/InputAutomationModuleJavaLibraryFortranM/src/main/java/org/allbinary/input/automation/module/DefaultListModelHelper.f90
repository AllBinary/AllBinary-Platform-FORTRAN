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
! package org.allbinary.input.automation.module
module DefaultListModelHelper_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DefaultListModel_m
  use ListModel_m
  implicit none

  type, extends(JObject) :: DefaultListModelHelper
    class(DefaultListModel), pointer :: f_defaultListModel => null()
    class(BasicArrayList), pointer :: f_vector => null()
  contains
    procedure :: jm_initDefaultModelList_0 => DefaultListModelHelper_jm_initDefaultModelList_0
    procedure :: jm_getListModel_0 => DefaultListModelHelper_jm_getListModel_0
    procedure :: jm_add_1 => DefaultListModelHelper_jm_add_1
    procedure :: jm_remove_1 => DefaultListModelHelper_jm_remove_1
  end type


contains

  function DefaultListModelHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DefaultListModelHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DefaultListModelHelper)
      jresult => object
    end select
  end function

  recursive function DefaultListModelHelper_jnew_0() result(this)
    class(DefaultListModelHelper), pointer :: this
    allocate(this)
    this%jclass = 'DefaultListModelHelper'
    
    
        this%f_vector => BasicArrayListD_jnew_0()
        this%f_defaultListModel => DefaultListModel_jnew_0()
  end function

  recursive subroutine DefaultListModelHelper_jm_initDefaultModelList_0(this)
    class(DefaultListModelHelper), target :: this
    integer(4) :: j_size
    character(len=:), allocatable :: j_moduleName
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_defaultListModel => DefaultListModel_jnew_0()
        j_size = this%f_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_moduleName = JR_toString(this%f_vector%jm_get_1(j_index))
            call this%f_defaultListModel%jm_addElement_1(j_moduleName)
            j_index = j_index + 1
        end do
  end subroutine

  recursive function DefaultListModelHelper_jm_getListModel_0(this) result(jresult)
    class(DefaultListModelHelper), target :: this
    class(ListModel), pointer :: jresult
        jresult => ListModel_jcast(this%f_defaultListModel)
        return
  end function

  recursive subroutine DefaultListModelHelper_jm_add_1(this, j_string)
    class(DefaultListModelHelper), target :: this
    character(len=*), intent(in) :: j_string
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_vector%jm_add_1(JR_boxString(j_string))
  end subroutine

  recursive subroutine DefaultListModelHelper_jm_remove_1(this, j_string)
    class(DefaultListModelHelper), target :: this
    character(len=*), intent(in) :: j_string
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_vector%jm_remove_1(JR_boxString(j_string))
  end subroutine
end module DefaultListModelHelper_m

