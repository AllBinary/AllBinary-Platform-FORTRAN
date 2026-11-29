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
! package org.allbinary.logic.communication.java.vm.stats
module JvmStatisticsView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use JvmStatisticsMapping_m
  use JvmStatisticsData_m
  implicit none

  type, extends(JvmStatisticsMapping) :: JvmStatisticsView
  contains
    procedure :: jm_toXmlNode_1 => JvmStatisticsView_jm_toXmlNode_1
  end type

  ! JvmStatisticsView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: JvmStatisticsView_jas_DomNodeInterface
    class(JvmStatisticsView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => JvmStatisticsView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function JvmStatisticsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JvmStatisticsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JvmStatisticsView)
      jresult => object
    class is (JvmStatisticsView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function JvmStatisticsView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(JvmStatisticsView), target :: object
    class(JvmStatisticsView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'JvmStatisticsView'
    jresult%jtarget => object
  end function

  recursive function JvmStatisticsView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(JvmStatisticsView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function JvmStatisticsView_jnew_0() result(this)
    class(JvmStatisticsView), pointer :: this
    allocate(this)
    this%jclass = 'JvmStatisticsView'
        continue ! super()
  end function

  recursive function JvmStatisticsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(JvmStatisticsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
        j_hashMap => this%jm_toHashMap_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, JvmStatisticsData_jstatic_NAME(), j_hashMap)
        jresult => j_node
        return
  end function
end module JvmStatisticsView_m

function JvmStatisticsView_jnew_0_jext() result(this)
  use JvmStatisticsView_m, only: JObject, JvmStatisticsView_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => JvmStatisticsView_jnew_0()
end function

