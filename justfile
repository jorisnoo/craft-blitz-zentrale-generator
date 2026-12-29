# List available recipes
default:
    @just --list

# Install dependencies
install:
    composer install

# Update dependencies
update:
    composer update

# Run tests
test:
    composer test

# Run the checks GitHub runs, with the installed dependencies
verify:
    composer validate --strict --no-check-lock --no-plugins
    composer audit
    composer test
