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
! package org.allbinary.business.category.store.theme
module StoreThemeCategoryInterface_m
  use JR_m
  use BasicArrayList_m
  use CategoryInterface_m
  use TableMappingInterface_m
  use ValidationInterface_m
  use ThemeValidation_m
  use CompositeTransformInfoInterface_m
  implicit none

  type, extends(CategoryInterface) :: StoreThemeCategoryInterface
  contains
    procedure :: jm_addTheme_1 => StoreThemeCategoryInterface_jm_addTheme_1
    procedure :: jm_getThemes_0 => StoreThemeCategoryInterface_jm_getThemes_0
  end type


contains

  function StoreThemeCategoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreThemeCategoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreThemeCategoryInterface)
      jresult => object
    end select
  end function

  function StoreThemeCategoryInterface_jnew_0() result(this)
    class(StoreThemeCategoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'StoreThemeCategoryInterface'
  end function

  recursive subroutine StoreThemeCategoryInterface_jm_addTheme_1(this, j_themeValidation)
    class(StoreThemeCategoryInterface), target :: this
    class(ThemeValidation), target, optional :: j_themeValidation
    error stop 'AbstractMethodError: StoreThemeCategoryInterface.addTheme'
  end subroutine

  recursive function StoreThemeCategoryInterface_jm_getThemes_0(this) result(jresult)
    class(StoreThemeCategoryInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: StoreThemeCategoryInterface.getThemes'
  end function
end module StoreThemeCategoryInterface_m

