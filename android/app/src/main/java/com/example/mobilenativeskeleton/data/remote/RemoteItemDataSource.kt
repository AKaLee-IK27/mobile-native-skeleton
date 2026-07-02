package com.example.mobilenativeskeleton.data.remote

import com.example.mobilenativeskeleton.domain.model.Item
import javax.inject.Inject

class RemoteItemDataSource @Inject constructor() {
    suspend fun fetchItems(): List<Item> {
        // Replace with real Retrofit/OkHttp call.
        return listOf(
            Item(id = "1", title = "First", subtitle = "From remote"),
            Item(id = "2", title = "Second", subtitle = "From remote")
        )
    }
}
