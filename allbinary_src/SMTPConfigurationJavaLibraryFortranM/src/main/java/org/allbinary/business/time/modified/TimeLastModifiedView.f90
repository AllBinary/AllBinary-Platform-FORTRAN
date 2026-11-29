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
! package org.allbinary.business.time.modified
module TimeLastModifiedView_m
  use JR_m
  use EntryData_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use TimeLastModified_m
  implicit none

  type, extends(DomNodeInterface) :: TimeLastModifiedView
    class(TimeLastModified), pointer :: f_timeLastModified => null()
  contains
    procedure :: jm_toXmlNode_1 => TimeLastModifiedView_jm_toXmlNode_1
    procedure :: jm_getTimeLastModified_0 => TimeLastModifiedView_jm_getTimeLastModified_0
    procedure :: jm_setTimeLastModified_1 => TimeLastModifiedView_jm_setTimeLastModified_1
  end type


contains

  function TimeLastModifiedView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeLastModifiedView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeLastModifiedView)
      jresult => object
    end select
  end function

  recursive function TimeLastModifiedView_jnew_1(j_timeLastModified) result(this)
    class(TimeLastModified), target, optional :: j_timeLastModified
    class(TimeLastModifiedView), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TimeLastModifiedView'
    
        call this%jm_setTimeLastModified_1(j_timeLastModified)
  end function

  recursive function TimeLastModifiedView_jnew_1b(j_node) result(this)
    class(Node), target, optional :: j_node
    class(TimeLastModifiedView), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TimeLastModifiedView'
    
        call this%jm_setTimeLastModified_1(TimeLastModified_jnew_1(DomNodeHelper_jm_getTextNodeValue_1(j_node)))
  end function

  recursive function TimeLastModifiedView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TimeLastModifiedView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(EntryData), pointer :: jtemp1
    class(TimeLastModified), pointer :: jtemp2
        jtemp1 => EntryData_jm_getInstance_0()
        jtemp2 => this%jm_getTimeLastModified_0()
        jresult => ModDomHelper_jm_createTextNode_3(j_document, jtemp1%f_TIMECREATED, jtemp2%jm_toString_0())
        return
  end function

  recursive function TimeLastModifiedView_jm_getTimeLastModified_0(this) result(jresult)
    class(TimeLastModifiedView), target :: this
    class(TimeLastModified), pointer :: jresult
        jresult => this%f_timeLastModified
        return
  end function

  recursive subroutine TimeLastModifiedView_jm_setTimeLastModified_1(this, j_timeLastModified)
    class(TimeLastModifiedView), target :: this
    class(TimeLastModified), target, optional :: j_timeLastModified
        this%f_timeLastModified => j_timeLastModified
  end subroutine
end module TimeLastModifiedView_m

