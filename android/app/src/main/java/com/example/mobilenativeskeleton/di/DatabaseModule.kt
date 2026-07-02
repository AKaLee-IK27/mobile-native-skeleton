package com.example.mobilenativeskeleton.di

import android.content.Context
import androidx.room.Room
import com.example.mobilenativeskeleton.data.DefaultItemRepository
import com.example.mobilenativeskeleton.data.local.AppDatabase
import com.example.mobilenativeskeleton.data.local.ItemDao
import com.example.mobilenativeskeleton.domain.repository.ItemRepository
import dagger.Binds
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.android.qualifiers.ApplicationContext
import dagger.hilt.components.SingletonComponent
import javax.inject.Singleton

@Module
@InstallIn(SingletonComponent::class)
abstract class RepositoryModule {
    @Binds
    @Singleton
    abstract fun bindItemRepository(impl: DefaultItemRepository): ItemRepository
}

@Module
@InstallIn(SingletonComponent::class)
object DatabaseModule {
    @Provides
    @Singleton
    fun provideDatabase(@ApplicationContext context: Context): AppDatabase {
        return Room.databaseBuilder(
            context,
            AppDatabase::class.java,
            "mobile_native_skeleton.db"
        ).build()
    }

    @Provides
    @Singleton
    fun provideItemDao(database: AppDatabase): ItemDao = database.itemDao()
}
