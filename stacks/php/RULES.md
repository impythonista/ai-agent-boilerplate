
## Project Stack: PHP (Laravel / Symfony / WordPress / CodeIgniter)
- **Standards:** Follow PSR-12 coding standards and strict typing (`declare(strict_types=1);`) in all new PHP files.
- **Framework Conventions:** Keep controllers thin; move business logic to Actions/Services, validate inputs properly, and prevent N+1 queries.
- **Verification:** Run `./vendor/bin/pint` (or `phpcs`), static analysis (`phpstan`), and `./vendor/bin/phpunit` or `./vendor/bin/pest` before completing tasks.
