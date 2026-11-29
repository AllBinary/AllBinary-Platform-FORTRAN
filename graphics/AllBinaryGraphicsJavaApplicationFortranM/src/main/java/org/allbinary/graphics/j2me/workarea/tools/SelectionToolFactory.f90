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
! package org.allbinary.graphics.j2me.workarea.tools
module SelectionToolFactory_m
  use JR_m
  use CanvasJPanel_m
  use GraphicsItemInterfaceFactoryInterface_m
  use SelectionTool_m
  use GraphicItemInterface_m
  implicit none

  type, extends(GraphicsItemInterfaceFactoryInterface) :: SelectionToolFactory
  contains
    procedure :: jm_getInstance_1 => SelectionToolFactory_jm_getInstance_1
  end type


contains

  function SelectionToolFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectionToolFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectionToolFactory)
      jresult => object
    end select
  end function

  function SelectionToolFactory_jnew_0() result(this)
    class(SelectionToolFactory), pointer :: this
    allocate(this)
    this%jclass = 'SelectionToolFactory'
  end function

  recursive function SelectionToolFactory_jm_getInstance_1(this, j_canvasJPanel) result(jresult)
    class(SelectionToolFactory), target :: this
    class(CanvasJPanel), target, optional :: j_canvasJPanel
    class(GraphicItemInterface), pointer :: jresult
        jresult => SelectionTool_jnew_1(j_canvasJPanel)
        return
  end function
end module SelectionToolFactory_m

