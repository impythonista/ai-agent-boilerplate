
## Project Stack: Ruby (Ruby on Rails / Sinatra / Hanami)
- **Standards:** Follow idiomatic Ruby and RuboCop rules; keep methods concise.
- **Framework Conventions:** Keep Rails controllers skinny, move complex workflows to `app/services/`, and prevent N+1 queries (`includes`/`preload`).
- **Verification:** Run `bundle exec rubocop` and `bundle exec rspec` (or `rails test`) before completing any task.
