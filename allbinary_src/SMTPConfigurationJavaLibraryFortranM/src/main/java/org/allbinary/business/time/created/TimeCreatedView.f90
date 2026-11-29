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
! package org.allbinary.business.time.created
module TimeCreatedView_m
  use JR_m
  use EntryData_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use TimeCreated_m
  implicit none

  type, extends(DomNodeInterface) :: TimeCreatedView
    class(TimeCreated), pointer :: f_timeCreated => null()
  contains
    procedure :: jm_toXmlNode_1 => TimeCreatedView_jm_toXmlNode_1
    procedure :: jm_getTimeCreated_0 => TimeCreatedView_jm_getTimeCreated_0
    procedure :: jm_setTimeCreated_1 => TimeCreatedView_jm_setTimeCreated_1
  end type


contains

  function TimeCreatedView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeCreatedView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeCreatedView)
      jresult => object
    end select
  end function

  recursive function TimeCreatedView_jnew_1(j_timeCreated) result(this)
    class(TimeCreated), target, optional :: j_timeCreated
    class(TimeCreatedView), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TimeCreatedView'
    
        call this%jm_setTimeCreated_1(j_timeCreated)
  end function

  recursive function TimeCreatedView_jnew_1b(j_node) result(this)
    class(Node), target, optional :: j_node
    class(TimeCreatedView), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TimeCreatedView'
    
        call this%jm_setTimeCreated_1(TimeCreated_jnew_1(DomNodeHelper_jm_getTextNodeValue_1(j_node)))
  end function

  recursive function TimeCreatedView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TimeCreatedView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(EntryData), pointer :: jtemp1
    class(TimeCreated), pointer :: jtemp2
        jtemp1 => EntryData_jm_getInstance_0()
        jtemp2 => this%jm_getTimeCreated_0()
        jresult => ModDomHelper_jm_createTextNode_3(j_document, jtemp1%f_TIMECREATED, jtemp2%jm_toString_0())
        return
  end function

  recursive function TimeCreatedView_jm_getTimeCreated_0(this) result(jresult)
    class(TimeCreatedView), target :: this
    class(TimeCreated), pointer :: jresult
        jresult => this%f_timeCreated
        return
  end function

  recursive subroutine TimeCreatedView_jm_setTimeCreated_1(this, j_timeCreated)
    class(TimeCreatedView), target :: this
    class(TimeCreated), target, optional :: j_timeCreated
        this%f_timeCreated => j_timeCreated
  end subroutine
end module TimeCreatedView_m

