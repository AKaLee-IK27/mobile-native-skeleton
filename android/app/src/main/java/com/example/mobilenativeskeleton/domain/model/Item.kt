package com.example.mobilenativeskeleton.domain.model

import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity(tableName = "items")
data class Item(
    @PrimaryKey val id: String,
    val title: String,
    val subtitle: String
)
