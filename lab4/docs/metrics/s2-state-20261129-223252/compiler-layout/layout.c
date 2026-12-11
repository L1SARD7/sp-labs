#include "tasks.c"
#include "recorder.h"
#include <stddef.h>
const unsigned lr4_state_layout[]={sizeof(TCB_t),offsetof(TCB_t,pxTopOfStack),offsetof(TCB_t,xStateListItem),offsetof(TCB_t,xEventListItem),offsetof(TCB_t,uxPriority),offsetof(TCB_t,pxStack),offsetof(TCB_t,pcTaskName),offsetof(TCB_t,ulRunTimeCounter),offsetof(TCB_t,ulNotifiedValue),offsetof(TCB_t,ucNotifyState),sizeof(List_t),offsetof(List_t,uxNumberOfItems),offsetof(List_t,pxIndex),offsetof(List_t,xListEnd),sizeof(ListItem_t),offsetof(ListItem_t,xItemValue),offsetof(ListItem_t,pxNext),offsetof(ListItem_t,pxPrevious),offsetof(ListItem_t,pvOwner),offsetof(ListItem_t,pxContainer),sizeof(Recorder),offsetof(Recorder,stats),sizeof(PerfStat),offsetof(PerfStat,count),offsetof(Recorder,phase_start),offsetof(Recorder,phase_end)};
