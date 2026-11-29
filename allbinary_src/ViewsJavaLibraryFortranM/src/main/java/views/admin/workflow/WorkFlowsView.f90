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
! package views.admin.workflow
module WorkFlowsView_m
  use JR_m
  use BasicArrayList_m
  use WorkFlowEntityFactory_m
  use DomNodeInterface_m
  use LogUtil_m
  use WorkFlowData_m
  use WorkFlowInterface_m
  use LicensingException_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WorkFlowEntity_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: WorkFlowsView
    class(BasicArrayList), pointer :: f_workFlowsVector => null()
  contains
    procedure :: jm_addDomNodeInterfaces_0 => WorkFlowsView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => WorkFlowsView_jm_view_0
    procedure :: jm_toXmlNode_1 => WorkFlowsView_jm_toXmlNode_1
  end type

  ! WorkFlowsView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: WorkFlowsView_jas_DomNodeInterface
    class(WorkFlowsView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => WorkFlowsView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function WorkFlowsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowsView)
      jresult => object
    class is (WorkFlowsView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function WorkFlowsView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(WorkFlowsView), target :: object
    class(WorkFlowsView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'WorkFlowsView'
    jresult%jtarget => object
  end function

  recursive function WorkFlowsView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(WorkFlowsView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function WorkFlowsView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(WorkFlowsView), pointer :: this
    class(WorkFlowEntity), pointer :: jtemp1
    class(WorkFlowEntityFactory), pointer :: jtemp2
    class(WeblisketSession), pointer :: jtemp3
    allocate(this)
    this%jclass = 'WorkFlowsView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp3 => this%jm_getWeblisketSession_0()
        jtemp2 => WorkFlowEntityFactory_jm_getInstance_0()
        jtemp1 => jtemp2%jm_create2_0()
        this%f_workFlowsVector => jtemp1%jm_get_1(jtemp3%jm_getStoreName_0())
  end function

  recursive subroutine WorkFlowsView_jm_addDomNodeInterfaces_0(this)
    class(WorkFlowsView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this))
  end subroutine

  recursive function WorkFlowsView_jm_view_0(this) result(jresult)
    class(WorkFlowsView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function

  recursive function WorkFlowsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(WorkFlowsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    integer(4) :: j_size
    class(WorkFlowInterface), pointer :: j_workFlowInterface
    integer(4) :: j_index
    class(WorkFlowData), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp5 => WorkFlowData_jm_getInstance_0()
            j_node => j_document%jm_createElement_1(jtemp5%f_WORKFLOWS)
            j_size = this%f_workFlowsVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_workFlowInterface => WorkFlowInterface_jcast(this%f_workFlowsVector%jm_get_1(j_index))
                j_index = j_index + 1
            end do
            jresult => j_node
            return
  end function
end module WorkFlowsView_m

