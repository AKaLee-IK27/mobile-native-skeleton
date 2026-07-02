package com.example.mobilenativeskeleton.data.local

import com.example.mobilenativeskeleton.domain.model.Item
import kotlinx.coroutines.flow.first
import javax.inject.Inject

class LocalItemDataSource @Inject constructor(
    private val itemDao: ItemDao
) {
    suspend fun getItems(): List<Item> = itemDao.getAll().first()

    suspend fun saveItems(items: List<Item>) {
        itemDao.deleteAll()
        itemDao.insertAll(items)
    }
}
