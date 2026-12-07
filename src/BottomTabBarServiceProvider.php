<?php

namespace PTeal79\BottomTabBar;

use Illuminate\Support\ServiceProvider;

/**
 * The tab bar is registered natively at app start by this package's
 * `nativephp.json` `ios.init_function`, so there is nothing to bind here.
 * The provider exists so Laravel package discovery loads the package (and
 * so it can be listed in the app's NativeServiceProvider::plugins()).
 */
class BottomTabBarServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        //
    }

    public function boot(): void
    {
        //
    }
}
