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
module GraphicItemFactory_m
  use JR_m
  use HashMap_m
  use LOGGING_m
  use StdUtil_m
  use BasicArrayList_m
  use Node_m
  use SelectionToolFactory_m
  use GraphicsItemInterfaceFactoryInterface_m
  use LinesGraphicItem_m
  use LinesGraphicItemFactory_m
  use GraphicItemBuilder_m
  use GraphicItemInterface_m
  implicit none

  type, extends(JObject) :: GraphicItemFactory
    class(HashMap), pointer :: f_graphicItems => null()
    class(GraphicsItemInterfaceFactoryInterface), pointer :: f_DEFAULT => null()
  contains
    procedure :: jm_getInstance_1 => GraphicItemFactory_jm_getInstance_1
    procedure :: jm_getInstance_1b => GraphicItemFactory_jm_getInstance_1b
  end type

  class(GraphicItemFactory), pointer, save :: GraphicItemFactory_jcell_instance => null()
  logical, save :: GraphicItemFactory_jset_instance = .false.

contains

  function GraphicItemFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GraphicItemFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GraphicItemFactory)
      jresult => object
    end select
  end function

  function GraphicItemFactory_jstatic_instance() result(jresult)
    class(GraphicItemFactory), pointer :: jresult
    if (.not. GraphicItemFactory_jset_instance) then
      GraphicItemFactory_jset_instance = .true.
      GraphicItemFactory_jcell_instance => GraphicItemFactory_jnew_0()
    end if
    jresult => GraphicItemFactory_jcell_instance
  end function

  subroutine GraphicItemFactory_jsetstatic_instance(jvalue)
    class(GraphicItemFactory), target, optional :: jvalue
    GraphicItemFactory_jset_instance = .true.
    if (present(jvalue)) then
      GraphicItemFactory_jcell_instance => jvalue
    else
      GraphicItemFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function GraphicItemFactory_jnew_0() result(this)
    class(GraphicItemFactory), pointer :: this
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GraphicItemFactory'
    
    this%f_DEFAULT => SelectionToolFactory_jnew_0()
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_graphicItems => jtemp1%jm_createHashMap_0()
        jdiscardRef => this%f_graphicItems%jm_put_2(LinesGraphicItem_jm_getStaticName_0(), LinesGraphicItemFactory_jnew_0())
  end function

  recursive function GraphicItemFactory_jm_getInstance_0() result(jresult)
    class(GraphicItemFactory), pointer :: jresult
        jresult => GraphicItemFactory_jstatic_instance()
        return
  end function

  recursive function GraphicItemFactory_jm_getInstance_1(this, j_itemName) result(jresult)
    class(GraphicItemFactory), target :: this
    character(len=*), intent(in) :: j_itemName
    class(GraphicsItemInterfaceFactoryInterface), pointer :: jresult
    class(GraphicsItemInterfaceFactoryInterface), pointer :: j_graphicsItemInterfaceFactoryInterface
        j_graphicsItemInterfaceFactoryInterface => GraphicsItemInterfaceFactoryInterface_jcast(this%f_graphicItems%jm_get_1(j_itemName))
        if ((.not. associated(j_graphicsItemInterfaceFactoryInterface))) then
            j_graphicsItemInterfaceFactoryInterface => this%f_DEFAULT
        end if
        jresult => j_graphicsItemInterfaceFactoryInterface
        return
  end function

  recursive function GraphicItemFactory_jm_getInstance_1b(this, j_graphicItemNodeList) result(jresult)
    class(GraphicItemFactory), target :: this
    class(BasicArrayList), target, optional :: j_graphicItemNodeList
    class(HashMap), pointer :: jresult
    integer(4) :: j_numberOfItems
    class(HashMap), pointer :: j_graphicItemHashMap
    class(GraphicItemInterface), pointer :: j_graphicItem
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_numberOfItems = j_graphicItemNodeList%jm_size_0()
        jtemp2 => StdUtil_jm_getInstance_0()
        j_graphicItemHashMap => jtemp2%jm_createHashMap_0()
        if (LOGGING_jm_contains_1(LOGGING_jstatic_MENUEVENT())) then
            continue
        end if
        j_index = 0
        do while ((j_index < j_numberOfItems))
            j_graphicItem => GraphicItemBuilder_jm_getInstance_1(Node_jcast(j_graphicItemNodeList%jm_get_1(j_index)))
            jdiscardRef => j_graphicItemHashMap%jm_put_2(j_graphicItem%jm_getTreeNode_0(), j_graphicItem)
            j_index = j_index + 1
        end do
        jresult => j_graphicItemHashMap
        return
  end function
end module GraphicItemFactory_m

