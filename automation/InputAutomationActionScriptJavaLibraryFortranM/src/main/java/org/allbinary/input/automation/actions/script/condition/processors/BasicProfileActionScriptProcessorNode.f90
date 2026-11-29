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
module BasicProfileActionScriptProcessorNode_m
  use JR_m
  use DomSearchHelper_m
  use Document_m
  use Node_m
  use GenericProfileActionScriptProcessorData_m
  implicit none

  type, extends(JObject) :: BasicProfileActionScriptProcessorNode
  contains
    procedure :: jm_toXmlNode_1 => BasicProfileActionScriptProcessorNode_jm_toXmlNode_1
  end type


contains

  function BasicProfileActionScriptProcessorNode_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicProfileActionScriptProcessorNode), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicProfileActionScriptProcessorNode)
      jresult => object
    end select
  end function

  recursive function BasicProfileActionScriptProcessorNode_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(BasicProfileActionScriptProcessorNode), pointer :: this
    class(Node), pointer :: j_actionNode
    allocate(this)
    this%jclass = 'BasicProfileActionScriptProcessorNode'
        j_actionNode => DomSearchHelper_jm_getNode_2(GenericProfileActionScriptProcessorData_jstatic_NAME(), j_node%jm_getChildNodes_0())
  end function

  recursive function BasicProfileActionScriptProcessorNode_jnew_0() result(this)
    class(BasicProfileActionScriptProcessorNode), pointer :: this
    allocate(this)
    this%jclass = 'BasicProfileActionScriptProcessorNode'
        continue
  end function

  recursive function BasicProfileActionScriptProcessorNode_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicProfileActionScriptProcessorNode), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => j_document%jm_createElement_1(GenericProfileActionScriptProcessorData_jstatic_NAME())
        jresult => j_node
        return
  end function
end module BasicProfileActionScriptProcessorNode_m

