package com.example.ir_ac_timer.ir_ac_timer

import org.junit.Assert.assertEquals
import org.junit.Test

class DefaultLanguageTest {
    @Test
    fun turkishPhoneStartsInTurkish() {
        assertEquals("tr", AppConstants.defaultLanguage("tr"))
    }

    @Test
    fun everyOtherLanguageStartsInEnglish() {
        assertEquals("en", AppConstants.defaultLanguage("en"))
        assertEquals("en", AppConstants.defaultLanguage("de"))
    }
}
