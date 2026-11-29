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
! package org.allbinary.data.tree.category
module CategoryLoaderFactoryInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: CategoryLoaderFactoryInterface
  end type


contains

  function CategoryLoaderFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryLoaderFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryLoaderFactoryInterface)
      jresult => object
    end select
  end function

  function CategoryLoaderFactoryInterface_jnew_0() result(this)
    class(CategoryLoaderFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'CategoryLoaderFactoryInterface'
  end function
end module CategoryLoaderFactoryInterface_m

