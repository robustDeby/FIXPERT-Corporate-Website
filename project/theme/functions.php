<?php
function fixpert_proto_setup(){
  add_theme_support('title-tag');
  add_theme_support('post-thumbnails');
}
add_action('after_setup_theme','fixpert_proto_setup');

function fixpert_proto_scripts(){
  wp_enqueue_style('fixpert-style',get_stylesheet_uri());
}
add_action('wp_enqueue_scripts','fixpert_proto_scripts');
