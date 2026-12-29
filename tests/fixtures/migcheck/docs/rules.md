# Rules of migcheck

- **No database connection.** migcheck reads files only. Teams run it in CI, where the production database can't be
  reached, and security teams accept it for that reason.
- **Unknown statements are an error.** The parser stops at a statement that it doesn't know. It never skips one.
- **What breaks a query:** a dropped or renamed column or table that the query uses.
- An operation has the fields `kind`, `table`, `column` and `new_name`. Nothing else of the statement is kept.
