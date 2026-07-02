package com.example.mobilenativeskeleton

import com.example.mobilenativeskeleton.domain.model.Item
import com.example.mobilenativeskeleton.domain.repository.ItemRepository
import com.example.mobilenativeskeleton.domain.usecase.GetItemsUseCase
import kotlinx.coroutines.test.runTest
import org.junit.Assert.assertEquals
import org.junit.Test

class GetItemsUseCaseTest {

    @Test
    fun `invoke returns items from repository`() = runTest {
        val expected = listOf(
            Item(id = "1", title = "A", subtitle = "a"),
            Item(id = "2", title = "B", subtitle = "b")
        )
        val useCase = GetItemsUseCase(FakeItemRepository(expected))
        val result = useCase()
        assertEquals(expected, result)
    }

    private class FakeItemRepository(private val items: List<Item>) : ItemRepository {
        override suspend fun getItems(): List<Item> = items
    }
}
