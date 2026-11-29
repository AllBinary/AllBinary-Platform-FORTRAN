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
module GraphicItemBuilder_m
  use JR_m
  use Node_m
  use PointsDomUtil_m
  use LinesGraphicItem_m
  use GraphicItemInterface_m
  implicit none

  type, extends(JObject) :: GraphicItemBuilder
  end type


contains

  function GraphicItemBuilder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GraphicItemBuilder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GraphicItemBuilder)
      jresult => object
    end select
  end function

  recursive function GraphicItemBuilder_jnew_0() result(this)
    class(GraphicItemBuilder), pointer :: this
    allocate(this)
    this%jclass = 'GraphicItemBuilder'
        continue
  end function

  recursive function GraphicItemBuilder_jm_getInstance_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    class(GraphicItemInterface), pointer :: jresult
    character(len=:), allocatable :: j_graphicItemName
    class(PointsDomUtil), pointer :: jtemp1
        j_graphicItemName = j_node%jm_getNodeName_0()
        jtemp1 => PointsDomUtil_jm_getInstance_0()
        if ((JR_compareTo(j_graphicItemName, jtemp1%f_LINES) == 0)) then
            jresult => LinesGraphicItem_jnew_1(j_node)
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function
end module GraphicItemBuilder_m

