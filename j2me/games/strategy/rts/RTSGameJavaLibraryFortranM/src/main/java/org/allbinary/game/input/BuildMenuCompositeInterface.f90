! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.input
module BuildMenuCompositeInterface_m
  use JR_m
  use ScrollSelectionForm_m
  implicit none

  type, extends(JObject) :: BuildMenuCompositeInterface
  contains
    procedure :: jm_getCurrentScrollSelectionForm_0 => BuildMenuCompositeInterface_jm_getCurrentScrollSelectionForm_0
    procedure :: jm_setCurrentScrollSelectionForm_1 => BuildMenuCompositeInterface_jm_setCurrentScrollSelectionForm_1
    procedure :: jm_getBuildingScrollSelectionForm_0 => BuildMenuCompositeInterface_jm_getBuildingScrollSelectionForm_0
  end type


contains

  function BuildMenuCompositeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BuildMenuCompositeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BuildMenuCompositeInterface)
      jresult => object
    end select
  end function

  function BuildMenuCompositeInterface_jnew_0() result(this)
    class(BuildMenuCompositeInterface), pointer :: this
    allocate(this)
    this%jclass = 'BuildMenuCompositeInterface'
  end function

  recursive function BuildMenuCompositeInterface_jm_getCurrentScrollSelectionForm_0(this) result(jresult)
    class(BuildMenuCompositeInterface), target :: this
    class(ScrollSelectionForm), pointer :: jresult
    error stop 'AbstractMethodError: BuildMenuCompositeInterface.getCurrentScrollSelectionForm'
  end function

  recursive subroutine BuildMenuCompositeInterface_jm_setCurrentScrollSelectionForm_1(this, j_currentScrollSelectionForm)
    class(BuildMenuCompositeInterface), target :: this
    class(ScrollSelectionForm), target, optional :: j_currentScrollSelectionForm
    error stop 'AbstractMethodError: BuildMenuCompositeInterface.setCurrentScrollSelectionForm'
  end subroutine

  recursive function BuildMenuCompositeInterface_jm_getBuildingScrollSelectionForm_0(this) result(jresult)
    class(BuildMenuCompositeInterface), target :: this
    class(ScrollSelectionForm), pointer :: jresult
    error stop 'AbstractMethodError: BuildMenuCompositeInterface.getBuildingScrollSelectionForm'
  end function
end module BuildMenuCompositeInterface_m

