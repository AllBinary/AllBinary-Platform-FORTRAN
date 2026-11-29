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
! package org.allbinary.data.tables
module TableDataFactory_m
  use JR_m
  use CommonPhoneStrings_m
  use Integer_m
  implicit none

  type, extends(JObject) :: TableDataFactory
    character(len=:), allocatable :: f_INTEGER_MAX_VALUE_STRING
    character(len=:), allocatable :: f_ZERO_STRING
  end type

  class(TableDataFactory), pointer, save :: TableDataFactory_jcell_instance => null()
  logical, save :: TableDataFactory_jset_instance = .false.

contains

  function TableDataFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TableDataFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TableDataFactory)
      jresult => object
    end select
  end function

  function TableDataFactory_jstatic_instance() result(jresult)
    class(TableDataFactory), pointer :: jresult
    if (.not. TableDataFactory_jset_instance) then
      TableDataFactory_jset_instance = .true.
      TableDataFactory_jcell_instance => TableDataFactory_jnew_0()
    end if
    jresult => TableDataFactory_jcell_instance
  end function

  subroutine TableDataFactory_jsetstatic_instance(jvalue)
    class(TableDataFactory), target, optional :: jvalue
    TableDataFactory_jset_instance = .true.
    if (present(jvalue)) then
      TableDataFactory_jcell_instance => jvalue
    else
      TableDataFactory_jcell_instance => null()
    end if
  end subroutine

  function TableDataFactory_jnew_0() result(this)
    class(TableDataFactory), pointer :: this
    class(CommonPhoneStrings), pointer :: jtemp1
    allocate(this)
    this%jclass = 'TableDataFactory'
    this%f_INTEGER_MAX_VALUE_STRING = ''
    this%f_ZERO_STRING = ''
    this%f_INTEGER_MAX_VALUE_STRING = JR_intString(Integer_jstatic_MAX_VALUE())
    jtemp1 => CommonPhoneStrings_jm_getInstance_0()
    this%f_ZERO_STRING = jtemp1%f_ZERO
  end function

  recursive function TableDataFactory_jm_getInstance_0() result(jresult)
    class(TableDataFactory), pointer :: jresult
        jresult => TableDataFactory_jstatic_instance()
        return
  end function
end module TableDataFactory_m

