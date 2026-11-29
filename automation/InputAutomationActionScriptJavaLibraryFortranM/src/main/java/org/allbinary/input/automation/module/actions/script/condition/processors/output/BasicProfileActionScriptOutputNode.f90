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
! package org.allbinary.input.automation.module.actions.script.condition.processors.output
module BasicProfileActionScriptOutputNode_m
  use JR_m
  use DomSearchHelper_m
  use Document_m
  use Node_m
  use GenericProfileActionScriptOutputData_m
  implicit none

  type, extends(JObject) :: BasicProfileActionScriptOutputNode
  contains
    procedure :: jm_toXmlNode_1 => BasicProfileActionScriptOutputNode_jm_toXmlNode_1
  end type


contains

  function BasicProfileActionScriptOutputNode_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicProfileActionScriptOutputNode), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicProfileActionScriptOutputNode)
      jresult => object
    end select
  end function

  recursive function BasicProfileActionScriptOutputNode_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(BasicProfileActionScriptOutputNode), pointer :: this
    class(Node), pointer :: j_actionNode
    allocate(this)
    this%jclass = 'BasicProfileActionScriptOutputNode'
        j_actionNode => DomSearchHelper_jm_getNode_2(GenericProfileActionScriptOutputData_jstatic_NAME(), j_node%jm_getChildNodes_0())
  end function

  recursive function BasicProfileActionScriptOutputNode_jnew_0() result(this)
    class(BasicProfileActionScriptOutputNode), pointer :: this
    allocate(this)
    this%jclass = 'BasicProfileActionScriptOutputNode'
        continue
  end function

  recursive function BasicProfileActionScriptOutputNode_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicProfileActionScriptOutputNode), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => j_document%jm_createElement_1(GenericProfileActionScriptOutputData_jstatic_NAME())
        jresult => j_node
        return
  end function
end module BasicProfileActionScriptOutputNode_m

