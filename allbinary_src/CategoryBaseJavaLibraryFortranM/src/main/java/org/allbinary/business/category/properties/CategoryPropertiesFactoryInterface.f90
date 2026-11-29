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
! package org.allbinary.business.category.properties
module CategoryPropertiesFactoryInterface_m
  use JR_m
  use CategoryPropertiesInterface_m
  implicit none

  type, extends(JObject) :: CategoryPropertiesFactoryInterface
  contains
    procedure :: jm_getInstance_0 => CategoryPropertiesFactoryInterface_jm_getInstance_0
  end type


contains

  function CategoryPropertiesFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryPropertiesFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryPropertiesFactoryInterface)
      jresult => object
    end select
  end function

  function CategoryPropertiesFactoryInterface_jnew_0() result(this)
    class(CategoryPropertiesFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'CategoryPropertiesFactoryInterface'
  end function

  recursive function CategoryPropertiesFactoryInterface_jm_getInstance_0(this) result(jresult)
    class(CategoryPropertiesFactoryInterface), target :: this
    class(CategoryPropertiesInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryPropertiesFactoryInterface.getInstance'
  end function
end module CategoryPropertiesFactoryInterface_m

