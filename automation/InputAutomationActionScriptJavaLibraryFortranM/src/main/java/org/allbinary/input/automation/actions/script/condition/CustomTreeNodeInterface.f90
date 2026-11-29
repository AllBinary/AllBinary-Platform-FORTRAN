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
! package org.allbinary.input.automation.actions.script.condition
module CustomTreeNodeInterface_m
  use JR_m
  use JPopupMenu_m
  implicit none

  type, extends(MutableTreeNode) :: CustomTreeNodeInterface
  contains
    procedure :: jm_getJPopupMenu_0 => CustomTreeNodeInterface_jm_getJPopupMenu_0
  end type


contains

  function CustomTreeNodeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomTreeNodeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomTreeNodeInterface)
      jresult => object
    end select
  end function

  function CustomTreeNodeInterface_jnew_0() result(this)
    class(CustomTreeNodeInterface), pointer :: this
    allocate(this)
    this%jclass = 'CustomTreeNodeInterface'
  end function

  recursive function CustomTreeNodeInterface_jm_getJPopupMenu_0(this) result(jresult)
    class(CustomTreeNodeInterface), target :: this
    class(JPopupMenu), pointer :: jresult
    error stop 'AbstractMethodError: CustomTreeNodeInterface.getJPopupMenu'
  end function
end module CustomTreeNodeInterface_m

