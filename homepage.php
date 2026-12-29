<?php
$name = \Drupal::config('system.site')->get('name');
$page = \Drupal\node\Entity\Node::create([
  'type' => 'page',
  'title' => "Welcome to $name",
  'uid' => 1,
  'status' => 1,
]);
$page->save();
\Drupal::configFactory()->getEditable('system.site')->set('page.front', '/node/' . $page->id())->save();
