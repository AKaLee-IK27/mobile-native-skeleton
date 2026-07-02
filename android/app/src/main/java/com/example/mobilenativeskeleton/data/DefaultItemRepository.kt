package com.example.mobilenativeskeleton.data

import com.example.mobilenativeskeleton.data.local.LocalItemDataSource
import com.example.mobilenativeskeleton.data.remote.RemoteItemDataSource
import com.example.mobilenativeskeleton.domain.model.Item
import com.example.mobilenativeskeleton.domain.repository.ItemRepository
import javax.inject.Inject

class DefaultItemRepository @Inject constructor(
    private val local: LocalItemDataSource,
    private val remote: RemoteItemDataSource
) : ItemRepository {
    override suspend fun getItems(): List<Item> {
        return try {
            val remoteItems = remote.fetchItems()
            local.saveItems(remoteItems)
            remoteItems
        } catch (e: Exception) {
            // Offline-first: fall back to local cache
            local.getItems()
        }
    }
}
