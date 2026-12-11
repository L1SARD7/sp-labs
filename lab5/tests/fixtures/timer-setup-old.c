/* Regression fixture: exact src-1b3388997485 timer setup. */
void vPortSetupTimerInterrupt(void) {
    /* Retain the ARM_CM0 port's lowest priority, alongside PendSV. */
    HAL_NVIC_SetPriority(SysTick_IRQn,3,0);
    SysTick->LOAD=SystemCoreClock/1000-1;
    SysTick->CTRL=SysTick_CTRL_CLKSOURCE_Msk|SysTick_CTRL_TICKINT_Msk|SysTick_CTRL_ENABLE_Msk;
}
