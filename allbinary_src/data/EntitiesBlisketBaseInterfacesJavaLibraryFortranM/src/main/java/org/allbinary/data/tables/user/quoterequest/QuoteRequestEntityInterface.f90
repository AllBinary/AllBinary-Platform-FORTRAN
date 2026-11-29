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
! package org.allbinary.data.tables.user.quoterequest
module QuoteRequestEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use QuoteRequest_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: QuoteRequestEntityInterface
  contains
    procedure :: jm_get_2 => QuoteRequestEntityInterface_jm_get_2
    procedure :: jm_getIds_1 => QuoteRequestEntityInterface_jm_getIds_1
    procedure :: jm_deleteWhere_2 => QuoteRequestEntityInterface_jm_deleteWhere_2
    procedure :: jm_insert_1 => QuoteRequestEntityInterface_jm_insert_1
    procedure :: jm_update_2 => QuoteRequestEntityInterface_jm_update_2
  end type


contains

  function QuoteRequestEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteRequestEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteRequestEntityInterface)
      jresult => object
    end select
  end function

  function QuoteRequestEntityInterface_jnew_0() result(this)
    class(QuoteRequestEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'QuoteRequestEntityInterface'
  end function

  recursive function QuoteRequestEntityInterface_jm_get_2(this, j_userName, j_id) result(jresult)
    class(QuoteRequestEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    integer(4), value :: j_id
    class(QuoteRequest), pointer :: jresult
    error stop 'AbstractMethodError: QuoteRequestEntityInterface.get'
  end function

  recursive function QuoteRequestEntityInterface_jm_getIds_1(this, j_userName) result(jresult)
    class(QuoteRequestEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: QuoteRequestEntityInterface.getIds'
  end function

  recursive subroutine QuoteRequestEntityInterface_jm_deleteWhere_2(this, j_key, j_value)
    class(QuoteRequestEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: QuoteRequestEntityInterface.deleteWhere'
  end subroutine

  recursive subroutine QuoteRequestEntityInterface_jm_insert_1(this, j_values)
    class(QuoteRequestEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: QuoteRequestEntityInterface.insert'
  end subroutine

  recursive subroutine QuoteRequestEntityInterface_jm_update_2(this, j_userName, j_updatedValues)
    class(QuoteRequestEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: QuoteRequestEntityInterface.update'
  end subroutine
end module QuoteRequestEntityInterface_m

