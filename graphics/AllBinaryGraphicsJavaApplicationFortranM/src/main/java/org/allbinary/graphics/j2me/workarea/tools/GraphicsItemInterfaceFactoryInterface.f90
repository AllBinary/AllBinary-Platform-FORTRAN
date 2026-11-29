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
module GraphicsItemInterfaceFactoryInterface_m
  use JR_m
  use CanvasJPanel_m
  use GraphicItemInterface_m
  implicit none

  type, extends(JObject) :: GraphicsItemInterfaceFactoryInterface
  contains
    procedure :: jm_getInstance_1 => GraphicsItemInterfaceFactoryInterface_jm_getInstance_1
  end type


contains

  function GraphicsItemInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GraphicsItemInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GraphicsItemInterfaceFactoryInterface)
      jresult => object
    end select
  end function

  function GraphicsItemInterfaceFactoryInterface_jnew_0() result(this)
    class(GraphicsItemInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'GraphicsItemInterfaceFactoryInterface'
  end function

  recursive function GraphicsItemInterfaceFactoryInterface_jm_getInstance_1(this, j_canvasJPanel) result(jresult)
    class(GraphicsItemInterfaceFactoryInterface), target :: this
    class(CanvasJPanel), target, optional :: j_canvasJPanel
    class(GraphicItemInterface), pointer :: jresult
    error stop 'AbstractMethodError: GraphicsItemInterfaceFactoryInterface.getInstance'
  end function
end module GraphicsItemInterfaceFactoryInterface_m

