! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
! package org.allbinary.data.tables.generator
module IdGeneratorEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  use Long_m
  implicit none

  type, extends(BasicDataTableInterface) :: IdGeneratorEntityInterface
  contains
    procedure :: jm_get_1 => IdGeneratorEntityInterface_jm_get_1
    procedure :: jm_deleteWhere_2 => IdGeneratorEntityInterface_jm_deleteWhere_2
    procedure :: jm_insert_1 => IdGeneratorEntityInterface_jm_insert_1
    procedure :: jm_update_1 => IdGeneratorEntityInterface_jm_update_1
  end type


contains

  function IdGeneratorEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(IdGeneratorEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (IdGeneratorEntityInterface)
      jresult => object
    end select
  end function

  function IdGeneratorEntityInterface_jnew_0() result(this)
    class(IdGeneratorEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'IdGeneratorEntityInterface'
  end function

  recursive function IdGeneratorEntityInterface_jm_get_1(this, j_name) result(jresult)
    class(IdGeneratorEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    integer(8) :: jresult
    error stop 'AbstractMethodError: IdGeneratorEntityInterface.get'
  end function

  recursive subroutine IdGeneratorEntityInterface_jm_deleteWhere_2(this, j_key, j_value)
    class(IdGeneratorEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: IdGeneratorEntityInterface.deleteWhere'
  end subroutine

  recursive subroutine IdGeneratorEntityInterface_jm_insert_1(this, j_values)
    class(IdGeneratorEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: IdGeneratorEntityInterface.insert'
  end subroutine

  recursive subroutine IdGeneratorEntityInterface_jm_update_1(this, j_updatedValues)
    class(IdGeneratorEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: IdGeneratorEntityInterface.update'
  end subroutine
end module IdGeneratorEntityInterface_m

