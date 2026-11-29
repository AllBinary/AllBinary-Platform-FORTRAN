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
module BasicProfileActionScriptOutput_m
  use JR_m
  use BasicProfileActionScriptProcessor_m
  use Document_m
  use Node_m
  use ProfileActionScriptOutputInterface_m
  use GenericProfileActionScriptOutputData_m
  implicit none

  type, extends(BasicProfileActionScriptProcessor) :: BasicProfileActionScriptOutput
  contains
    procedure :: jm_toXmlNode_1 => BasicProfileActionScriptOutput_jm_toXmlNode_1
  end type

  ! BasicProfileActionScriptOutput used as a ProfileActionScriptOutputInterface
  type, extends(ProfileActionScriptOutputInterface) :: BasicProfileActionScriptOutput_jas_ProfileActionScript_5b395073
    class(BasicProfileActionScriptOutput), pointer :: jtarget => null()
  end type


contains

  function BasicProfileActionScriptOutput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicProfileActionScriptOutput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicProfileActionScriptOutput)
      jresult => object
    class is (BasicProfileActionScriptOutput_jas_ProfileActionScript_5b395073)
      jresult => object%jtarget
    end select
  end function

  function BasicProfileActionScriptOutput_jas_ProfileActionScript_0dc29142(object) result(jresult)
    class(BasicProfileActionScriptOutput), target :: object
    class(BasicProfileActionScriptOutput_jas_ProfileActionScript_5b395073), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasicProfileActionScriptOutput'
    jresult%jtarget => object
  end function

  recursive function BasicProfileActionScriptOutput_jnew_2(j_label, j_node) result(this)
    character(len=*), intent(in) :: j_label
    class(Node), target, optional :: j_node
    class(BasicProfileActionScriptOutput), pointer :: this
    allocate(this)
    this%jclass = 'BasicProfileActionScriptOutput'
        continue ! super()
  end function

  recursive function BasicProfileActionScriptOutput_jnew_1(j_label) result(this)
    character(len=*), intent(in) :: j_label
    class(BasicProfileActionScriptOutput), pointer :: this
    allocate(this)
    this%jclass = 'BasicProfileActionScriptOutput'
        continue ! super()
  end function

  recursive function BasicProfileActionScriptOutput_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicProfileActionScriptOutput), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => j_document%jm_createElement_1(GenericProfileActionScriptOutputData_jstatic_NAME())
        jresult => j_node
        return
  end function
end module BasicProfileActionScriptOutput_m

function BasicProfileActionScriptOutput_jnew_1_jext(p1) result(this)
  use BasicProfileActionScriptOutput_m, only: JObject, BasicProfileActionScriptOutput_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => BasicProfileActionScriptOutput_jnew_1(p1)
end function

