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
! package org.allbinary.input.automation.actions.script.condition.processors
module BasicProfileActionScriptProcessor_m
  use JR_m
  use ActionEvent_m
  use JTreeInterfaceFactory_m
  use ProfileActionScriptItem_m
  use ProfileActionScriptConditionInterface_m
  use Document_m
  use Node_m
  use ProfileActionScriptProcessorInterface_m
  use GenericProfileActionScriptProcessorData_m
  use JTreeInterface_m
  implicit none

  type, extends(ProfileActionScriptItem) :: BasicProfileActionScriptProcessor
  contains
    procedure :: jm_actionPerformed_1 => BasicProfileActionScriptProcessor_jm_actionPerformed_1
    procedure :: jm_toXmlNode_1 => BasicProfileActionScriptProcessor_jm_toXmlNode_1
  end type

  ! BasicProfileActionScriptProcessor used as a ProfileActionScriptProcessorInterface
  type, extends(ProfileActionScriptProcessorInterface) :: BasicProfileActionScriptProcessor_jas_ProfileActionScr_3aa29c45
    class(BasicProfileActionScriptProcessor), pointer :: jtarget => null()
  end type


contains

  function BasicProfileActionScriptProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicProfileActionScriptProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicProfileActionScriptProcessor)
      jresult => object
    class is (BasicProfileActionScriptProcessor_jas_ProfileActionScr_3aa29c45)
      jresult => object%jtarget
    end select
  end function

  function BasicProfileActionScriptProcessor_jas_ProfileActionScr_c9c9d8b0(object) result(jresult)
    class(BasicProfileActionScriptProcessor), target :: object
    class(BasicProfileActionScriptProcessor_jas_ProfileActionScr_3aa29c45), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasicProfileActionScriptProcessor'
    jresult%jtarget => object
  end function

  recursive function BasicProfileActionScriptProcessor_jnew_2(j_label, j_node) result(this)
    character(len=*), intent(in) :: j_label
    class(Node), target, optional :: j_node
    class(BasicProfileActionScriptProcessor), pointer :: this
    allocate(this)
    this%jclass = 'BasicProfileActionScriptProcessor'
        continue ! super()
  end function

  recursive function BasicProfileActionScriptProcessor_jnew_1(j_label) result(this)
    character(len=*), intent(in) :: j_label
    class(BasicProfileActionScriptProcessor), pointer :: this
    allocate(this)
    this%jclass = 'BasicProfileActionScriptProcessor'
        continue ! super()
  end function

  recursive subroutine BasicProfileActionScriptProcessor_jm_actionPerformed_1(this, j_actionEvent)
    class(BasicProfileActionScriptProcessor), target :: this
    class(ActionEvent), target, optional :: j_actionEvent
    class(ProfileActionScriptConditionInterface), pointer :: j_profileActionScriptConditionInterface
    class(JObject), pointer :: jtemp1
    class(JTreeInterface), pointer :: jtemp2
    class(JTreeInterfaceFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ProfileActionScriptItem%jm_actionPerformed_1(j_actionEvent)
        jtemp1 => j_actionEvent%jm_getActionCommand_0()
        if ((jtemp1%jm_compareTo_1(ProfileActionScriptItem_jstatic_DELETE()) == 0)) then
            if ((JR_className(this%jm_getParent_0()) == 'ProfileActionScriptConditionInterface')) then
                j_profileActionScriptConditionInterface => ProfileActionScriptConditionInterface_jcast(this%jm_getParent_0())
                call j_profileActionScriptConditionInterface%jm_removeProcessor_1(ProfileActionScriptProcessorInterface_jcast(this))
                jtemp3 => JTreeInterfaceFactory_jm_getInstance_0()
                jtemp2 => jtemp3%jm_getJTreeInterface_0()
                call jtemp2%jm_updateJTree_0()
            end if
        end if
  end subroutine

  recursive function BasicProfileActionScriptProcessor_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicProfileActionScriptProcessor), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => j_document%jm_createElement_1(GenericProfileActionScriptProcessorData_jstatic_NAME())
        jresult => j_node
        return
  end function
end module BasicProfileActionScriptProcessor_m

function BasicProfileActionScriptProcessor_jnew_1_jext(p1) result(this)
  use BasicProfileActionScriptProcessor_m, only: JObject, BasicProfileActionScriptProcessor_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => BasicProfileActionScriptProcessor_jnew_1(p1)
end function

