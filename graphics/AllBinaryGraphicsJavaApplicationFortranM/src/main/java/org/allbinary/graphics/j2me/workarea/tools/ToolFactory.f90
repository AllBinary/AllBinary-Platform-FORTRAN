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
module ToolFactory_m
  use JR_m
  use StatusFactory_m
  use LogUtil_m
  use CommonStrings_m
  use GraphicsItemInterfaceFactoryInterface_m
  use GraphicItemFactory_m
  implicit none

  type, extends(JObject) :: ToolFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(GraphicsItemInterfaceFactoryInterface), pointer :: f_selectedTool => null()
    character(len=:), allocatable :: f_tool
    character(len=:), allocatable :: f_SELECTED_LABEL
  contains
    procedure :: jm_setSelectedTool_1 => ToolFactory_jm_setSelectedTool_1
    procedure :: jm_getSelectedToolFactory_0 => ToolFactory_jm_getSelectedToolFactory_0
  end type

  class(ToolFactory), pointer, save :: ToolFactory_jcell_instance => null()
  logical, save :: ToolFactory_jset_instance = .false.

contains

  function ToolFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ToolFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ToolFactory)
      jresult => object
    end select
  end function

  function ToolFactory_jstatic_instance() result(jresult)
    class(ToolFactory), pointer :: jresult
    if (.not. ToolFactory_jset_instance) then
      ToolFactory_jset_instance = .true.
      ToolFactory_jcell_instance => ToolFactory_jnew_0()
    end if
    jresult => ToolFactory_jcell_instance
  end function

  subroutine ToolFactory_jsetstatic_instance(jvalue)
    class(ToolFactory), target, optional :: jvalue
    ToolFactory_jset_instance = .true.
    if (present(jvalue)) then
      ToolFactory_jcell_instance => jvalue
    else
      ToolFactory_jcell_instance => null()
    end if
  end subroutine

  function ToolFactory_jnew_0() result(this)
    class(ToolFactory), pointer :: this
    allocate(this)
    this%jclass = 'ToolFactory'
    this%f_tool = ''
    this%f_SELECTED_LABEL = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_selectedTool => null()
    this%f_tool = null()
    this%f_SELECTED_LABEL = 'Selected: '
  end function

  recursive function ToolFactory_jm_getInstance_0() result(jresult)
    class(ToolFactory), pointer :: jresult
        jresult => ToolFactory_jstatic_instance()
        return
  end function

  recursive subroutine ToolFactory_jm_setSelectedTool_1(this, j_tool)
    class(ToolFactory), target :: this
    character(len=*), intent(in) :: j_tool
    class(StatusFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => StatusFactory_jm_getInstance_0()
            call jtemp1%jm_setStatus_1((this%f_SELECTED_LABEL // j_tool))
            this%f_tool = j_tool
  end subroutine

  recursive function ToolFactory_jm_getSelectedToolFactory_0(this) result(jresult)
    class(ToolFactory), target :: this
    class(GraphicsItemInterfaceFactoryInterface), pointer :: jresult
    class(StatusFactory), pointer :: jtemp2
    class(GraphicItemFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => StatusFactory_jm_getInstance_0()
        call jtemp2%jm_setStatus_1(('Tool In Use: ' // this%f_tool))
        if (.true.) then
            jtemp3 => GraphicItemFactory_jm_getInstance_0()
            this%f_selectedTool => jtemp3%jm_getInstance_1(this%f_tool)
            call this%f_logUtil%jm_putF_3(('New Tool: ' // JR_toString(this%f_selectedTool)), this, 'getSelectedToolFactory')
            jresult => this%f_selectedTool
            return
        else
            jresult => null()
            return
        end if
  end function
end module ToolFactory_m

