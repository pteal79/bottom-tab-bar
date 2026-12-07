<?php

use Native\Mobile\Edge\Layouts\Builders\Tab;
use Native\Mobile\Edge\Layouts\Builders\TabBar;
use PTeal79\BottomTabBar\BottomTabBar;

it('selects the bottom tab bar with its colours', function () {
    $props = BottomTabBar::apply(
        TabBar::make()->add(Tab::link('Home', '/home', ios: 'house')),
        activeColor: '#F47920',
        inactiveColor: '#52525B',
    )->toRootProps();

    expect($props['tabPresentationId'])->toBe('pteal79.bottom-tab-bar')
        ->and(json_decode($props['tabPresentationConfiguration'], true))
        ->toBe(['active_color' => '#F47920', 'inactive_color' => '#52525B']);
});

it('leaves out colours that are not given', function () {
    $props = BottomTabBar::apply(TabBar::make())->toRootProps();

    expect($props['tabPresentationConfiguration'])->toBe('{}');
});
