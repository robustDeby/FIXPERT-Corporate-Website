<?php
/* Front page template */
get_header(); ?>
<main>
  <div class="wrap">
    <section class="hero">
      <h1><?php bloginfo('name'); ?></h1>
      <p><?php bloginfo('description'); ?></p>
    </section>
    <section class="content">
      <?php if ( have_posts() ) : while ( have_posts() ) : the_post(); ?>
        <?php the_content(); ?>
      <?php endwhile; endif; ?>
    </section>
  </div>
</main>
<?php get_footer(); ?>
