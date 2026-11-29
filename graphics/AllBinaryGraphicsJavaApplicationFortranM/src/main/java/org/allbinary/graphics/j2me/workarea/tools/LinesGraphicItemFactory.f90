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
module LinesGraphicItemFactory_m
  use JR_m
  use CanvasJPanel_m
  use GraphicsItemInterfaceFactoryInterface_m
  use LinesGraphicItem_m
  use GraphicItemInterface_m
  implicit none

  type, extends(GraphicsItemInterfaceFactoryInterface) :: LinesGraphicItemFactory
  contains
    procedure :: jm_getInstance_1 => LinesGraphicItemFactory_jm_getInstance_1
  end type


contains

  function LinesGraphicItemFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LinesGraphicItemFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LinesGraphicItemFactory)
      jresult => object
    end select
  end function

  function LinesGraphicItemFactory_jnew_0() result(this)
    class(LinesGraphicItemFactory), pointer :: this
    allocate(this)
    this%jclass = 'LinesGraphicItemFactory'
  end function

  recursive function LinesGraphicItemFactory_jm_getInstance_1(this, j_canvasJPanel) result(jresult)
    class(LinesGraphicItemFactory), target :: this
    class(CanvasJPanel), target, optional :: j_canvasJPanel
    class(GraphicItemInterface), pointer :: jresult
        jresult => LinesGraphicItem_jnew_0()
        return
  end function
end module LinesGraphicItemFactory_m

