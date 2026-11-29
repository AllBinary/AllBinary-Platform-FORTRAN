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
! package org.allbinary.input.automation.actions.script.condition.processors.input
module BasicProfileActionScriptInputNode_m
  use JR_m
  use DomSearchHelper_m
  use Document_m
  use Node_m
  use GenericProfileActionScriptInputData_m
  implicit none

  type, extends(JObject) :: BasicProfileActionScriptInputNode
  contains
    procedure :: jm_toXmlNode_1 => BasicProfileActionScriptInputNode_jm_toXmlNode_1
  end type


contains

  function BasicProfileActionScriptInputNode_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicProfileActionScriptInputNode), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicProfileActionScriptInputNode)
      jresult => object
    end select
  end function

  recursive function BasicProfileActionScriptInputNode_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(BasicProfileActionScriptInputNode), pointer :: this
    class(Node), pointer :: j_actionNode
    allocate(this)
    this%jclass = 'BasicProfileActionScriptInputNode'
        j_actionNode => DomSearchHelper_jm_getNode_2(GenericProfileActionScriptInputData_jstatic_NAME(), j_node%jm_getChildNodes_0())
  end function

  recursive function BasicProfileActionScriptInputNode_jnew_0() result(this)
    class(BasicProfileActionScriptInputNode), pointer :: this
    allocate(this)
    this%jclass = 'BasicProfileActionScriptInputNode'
        continue
  end function

  recursive function BasicProfileActionScriptInputNode_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicProfileActionScriptInputNode), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => j_document%jm_createElement_1(GenericProfileActionScriptInputData_jstatic_NAME())
        jresult => j_node
        return
  end function
end module BasicProfileActionScriptInputNode_m

