package com.example.mobilenativeskeleton

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.example.mobilenativeskeleton.ui.screens.ItemsScreen
import com.example.mobilenativeskeleton.ui.theme.MobileNativeSkeletonTheme
import com.example.mobilenativeskeleton.ui.viewmodel.ContentViewModel
import dagger.hilt.android.AndroidEntryPoint

@AndroidEntryPoint
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            MobileNativeSkeletonTheme {
                val viewModel: ContentViewModel = androidx.lifecycle.viewmodel.compose.viewModel()
                ItemsScreen(viewModel = viewModel)
            }
        }
    }
}
