#!/bin/bash
mkdir drupal && cd drupal
ddev config --project-type=drupal12 --docroot=web
ddev start
ddev composer create-project drupal/recommended-project:^12
ddev composer config minimum-stability dev
ddev composer require drush/drush:^14@dev
ddev drush site:install --account-name=admin --account-pass=admin -y
ddev launch $(ddev drush uli)
