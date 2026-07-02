package com.example.mobilenativeskeleton.domain.usecase

import com.example.mobilenativeskeleton.domain.model.Item
import com.example.mobilenativeskeleton.domain.repository.ItemRepository
import javax.inject.Inject

class GetItemsUseCase @Inject constructor(
    private val repository: ItemRepository
) {
    suspend operator fun invoke(): List<Item> = repository.getItems()
}
