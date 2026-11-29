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
! package org.allbinary.graphics.j2me.workarea
module WorkAreaDom_m
  use JR_m
  use DomHelper_m
  use BasicArrayList_m
  use Document_m
  use Node_m
  use NodeList_m
  implicit none

  type, extends(JObject) :: WorkAreaDom
    character(len=:), allocatable :: f_name_u0
    class(BasicArrayList), pointer :: f_canvasNodeList => null()
  contains
    procedure :: jm_getName_0 => WorkAreaDom_jm_getName_0
    procedure :: jm_getCanvasNodes_0 => WorkAreaDom_jm_getCanvasNodes_0
  end type

  character(len=:), allocatable, save :: WorkAreaDom_jcell_WORKAREA
  logical, save :: WorkAreaDom_jset_WORKAREA = .false.
  character(len=:), allocatable, save :: WorkAreaDom_jcell_NAME
  logical, save :: WorkAreaDom_jset_NAME = .false.
  character(len=:), allocatable, save :: WorkAreaDom_jcell_FRAMES
  logical, save :: WorkAreaDom_jset_FRAMES = .false.

contains

  function WorkAreaDom_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkAreaDom), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkAreaDom)
      jresult => object
    end select
  end function

  function WorkAreaDom_jstatic_WORKAREA() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WorkAreaDom_jset_WORKAREA) then
      WorkAreaDom_jset_WORKAREA = .true.
      WorkAreaDom_jcell_WORKAREA = 'workArea'
    end if
    jresult = WorkAreaDom_jcell_WORKAREA
  end function

  subroutine WorkAreaDom_jsetstatic_WORKAREA(jvalue)
    character(len=*), intent(in) :: jvalue
    WorkAreaDom_jset_WORKAREA = .true.
    WorkAreaDom_jcell_WORKAREA = jvalue
  end subroutine

  function WorkAreaDom_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WorkAreaDom_jset_NAME) then
      WorkAreaDom_jset_NAME = .true.
      WorkAreaDom_jcell_NAME = 'name'
    end if
    jresult = WorkAreaDom_jcell_NAME
  end function

  subroutine WorkAreaDom_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    WorkAreaDom_jset_NAME = .true.
    WorkAreaDom_jcell_NAME = jvalue
  end subroutine

  function WorkAreaDom_jstatic_FRAMES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WorkAreaDom_jset_FRAMES) then
      WorkAreaDom_jset_FRAMES = .true.
      WorkAreaDom_jcell_FRAMES = 'frames'
    end if
    jresult = WorkAreaDom_jcell_FRAMES
  end function

  subroutine WorkAreaDom_jsetstatic_FRAMES(jvalue)
    character(len=*), intent(in) :: jvalue
    WorkAreaDom_jset_FRAMES = .true.
    WorkAreaDom_jcell_FRAMES = jvalue
  end subroutine

  recursive function WorkAreaDom_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(WorkAreaDom), pointer :: this
    class(NodeList), pointer :: j_workAreaNodeList
    integer(4) :: j_numberOfworkAreas
    integer(4) :: j_numberOfNodes
    class(Node), pointer :: j_nameNode
    class(Node), pointer :: j_nameTextNode
    class(DomHelper), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(DomHelper), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    allocate(this)
    this%jclass = 'WorkAreaDom'
    this%f_name_u0 = ''
    
    
        j_workAreaNodeList => j_document%jm_getElementsByTagName_1(WorkAreaDom_jstatic_WORKAREA())
        if (associated(j_workAreaNodeList)) then
            j_numberOfworkAreas = j_workAreaNodeList%jm_getLength_0()
            if ((j_numberOfworkAreas == 1)) then
                j_numberOfNodes = j_workAreaNodeList%jm_getLength_0()
                jtemp2 => j_workAreaNodeList%jm_item_1(0)
                jtemp1 => DomHelper_jm_getInstance_0()
                j_nameNode => jtemp1%jm_searchNodeList_2(WorkAreaDom_jstatic_NAME(), jtemp2%jm_getChildNodes_0())
                j_nameTextNode => j_nameNode%jm_getFirstChild_0()
                this%f_name_u0 = j_nameTextNode%jm_getNodeValue_0()
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jtemp4 => j_workAreaNodeList%jm_item_1(0)
            jtemp3 => DomHelper_jm_getInstance_0()
            this%f_canvasNodeList => jtemp3%jm_getChildrenWithoutTextNodes_2(WorkAreaDom_jstatic_FRAMES(), jtemp4%jm_getChildNodes_0())
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function WorkAreaDom_jm_getName_0(this) result(jresult)
    class(WorkAreaDom), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name_u0
        return
  end function

  recursive function WorkAreaDom_jm_getCanvasNodes_0(this) result(jresult)
    class(WorkAreaDom), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_canvasNodeList
        return
  end function
end module WorkAreaDom_m

