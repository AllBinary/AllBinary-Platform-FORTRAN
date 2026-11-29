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
! package org.allbinary.data.tables.staticpages
module StaticPagesEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: StaticPagesEntityInterface
  contains
    procedure :: jm_getFile_2 => StaticPagesEntityInterface_jm_getFile_2
    procedure :: jm_delete_1 => StaticPagesEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => StaticPagesEntityInterface_jm_insert_1
    procedure :: jm_update_1 => StaticPagesEntityInterface_jm_update_1
  end type


contains

  function StaticPagesEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticPagesEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticPagesEntityInterface)
      jresult => object
    end select
  end function

  function StaticPagesEntityInterface_jnew_0() result(this)
    class(StaticPagesEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'StaticPagesEntityInterface'
  end function

  recursive function StaticPagesEntityInterface_jm_getFile_2(this, j_store, j_keywords) result(jresult)
    class(StaticPagesEntityInterface), target :: this
    character(len=*), intent(in) :: j_store
    character(len=*), intent(in) :: j_keywords
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StaticPagesEntityInterface.getFile'
  end function

  recursive subroutine StaticPagesEntityInterface_jm_delete_1(this, j_value)
    class(StaticPagesEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StaticPagesEntityInterface.delete'
  end subroutine

  recursive subroutine StaticPagesEntityInterface_jm_insert_1(this, j_values)
    class(StaticPagesEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: StaticPagesEntityInterface.insert'
  end subroutine

  recursive subroutine StaticPagesEntityInterface_jm_update_1(this, j_updatedValues)
    class(StaticPagesEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: StaticPagesEntityInterface.update'
  end subroutine
end module StaticPagesEntityInterface_m

