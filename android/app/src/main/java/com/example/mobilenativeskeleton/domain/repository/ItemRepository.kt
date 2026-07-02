package com.example.mobilenativeskeleton.domain.repository

import com.example.mobilenativeskeleton.domain.model.Item

interface ItemRepository {
    suspend fun getItems(): List<Item>
}
