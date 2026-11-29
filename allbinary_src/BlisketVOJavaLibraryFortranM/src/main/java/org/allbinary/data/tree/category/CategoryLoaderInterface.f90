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
module CategoryLoaderInterface_m
  use JR_m
  use CategoryInterface_m
  use Document_m
  use CategoryModifierTreeInterface_m
  implicit none

  type, extends(CategoryModifierTreeInterface) :: CategoryLoaderInterface
  contains
    procedure :: jm_getDoc_1 => CategoryLoaderInterface_jm_getDoc_1
    procedure :: jm_get_1 => CategoryLoaderInterface_jm_get_1
    procedure :: jm_getAll_1 => CategoryLoaderInterface_jm_getAll_1
  end type


contains

  function CategoryLoaderInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryLoaderInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryLoaderInterface)
      jresult => object
    end select
  end function

  function CategoryLoaderInterface_jnew_0() result(this)
    class(CategoryLoaderInterface), pointer :: this
    allocate(this)
    this%jclass = 'CategoryLoaderInterface'
  end function

  recursive function CategoryLoaderInterface_jm_getDoc_1(this, j_categoryInterface) result(jresult)
    class(CategoryLoaderInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(Document), pointer :: jresult
    error stop 'AbstractMethodError: CategoryLoaderInterface.getDoc'
  end function

  recursive function CategoryLoaderInterface_jm_get_1(this, j_categoryInterface) result(jresult)
    class(CategoryLoaderInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryLoaderInterface.get'
  end function

  recursive function CategoryLoaderInterface_jm_getAll_1(this, j_categoryInterface) result(jresult)
    class(CategoryLoaderInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryLoaderInterface.getAll'
  end function
end module CategoryLoaderInterface_m

