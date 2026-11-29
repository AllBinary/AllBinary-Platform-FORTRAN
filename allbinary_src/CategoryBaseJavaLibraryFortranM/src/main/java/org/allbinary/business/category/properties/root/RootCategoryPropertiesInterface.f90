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
! package org.allbinary.business.category.properties.root
module RootCategoryPropertiesInterface_m
  use JR_m
  use AbPath_m
  implicit none

  type, extends(JObject) :: RootCategoryPropertiesInterface
  contains
    procedure :: jm_setRootFilePath_1 => RootCategoryPropertiesInterface_jm_setRootFilePath_1
    procedure :: jm_getRootFilePath_0 => RootCategoryPropertiesInterface_jm_getRootFilePath_0
  end type


contains

  function RootCategoryPropertiesInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RootCategoryPropertiesInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RootCategoryPropertiesInterface)
      jresult => object
    end select
  end function

  function RootCategoryPropertiesInterface_jnew_0() result(this)
    class(RootCategoryPropertiesInterface), pointer :: this
    allocate(this)
    this%jclass = 'RootCategoryPropertiesInterface'
  end function

  recursive subroutine RootCategoryPropertiesInterface_jm_setRootFilePath_1(this, j_value)
    class(RootCategoryPropertiesInterface), target :: this
    class(AbPath), target, optional :: j_value
    error stop 'AbstractMethodError: RootCategoryPropertiesInterface.setRootFilePath'
  end subroutine

  recursive function RootCategoryPropertiesInterface_jm_getRootFilePath_0(this) result(jresult)
    class(RootCategoryPropertiesInterface), target :: this
    class(AbPath), pointer :: jresult
    error stop 'AbstractMethodError: RootCategoryPropertiesInterface.getRootFilePath'
  end function
end module RootCategoryPropertiesInterface_m

