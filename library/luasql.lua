---@meta

---LuaSQL is a simple interface from Lua to a number of database management systems.
---@class luasql
---@field _COPYRIGHT string
---@field _DESCRIPTION string
---@field _VERSION string The current loaded luasql version. "scm" when not build with luarocks.
local luasql = {}

---@class env
local env = {}

---@class conn
local conn = {}

---@class cursor
local cursor = {}

------------------------------

---@class env.duckdb : env
local env_duckdb = {}

---@class conn.duckdb : conn
local conn_duckdb = {}

---@class cursor.duckdb : cursor
local cursor_duckdb = {}

------------------------------
------------------------------

---@class env.firebird : env
local env_firebird = {}

---@class conn.firebird : conn
local conn_firebird = {}

---@class cursor.firebird : cursor
local cursor_firebird = {}

------------------------------
------------------------------

---@class env.mysql : env
local env_mysql = {}

---@class conn.mysql : conn
local conn_mysql = {}

---@class cursor.mysql : cursor
local cursor_mysql = {}

------------------------------
------------------------------

---@class env.oci8 : env
local env_oci8 = {}

---@class conn.oci8 : conn
local conn_oci8 = {}

---@class cursor.oci8 : cursor
local cursor_oci8 = {}

------------------------------
------------------------------

---@class env.odbc : env
local env_odbc = {}

---@class conn.odbc : conn
local conn_odbc = {}

---@class cursor.odbc : cursor
local cursor_odbc = {}

------------------------------
------------------------------

---@class env.postgres : env
local env_postgres = {}

---@class conn.postgres : conn
local conn_postgres = {}

---@class cursor.postgres : cursor
local cursor_postgres = {}

------------------------------
------------------------------

---@class env.sqlite : env
local env_sqlite = {}

---@class conn.sqlite : conn
local conn_sqlite = {}

---@class cursor.sqlite : cursor
local cursor_sqlite = {}

------------------------------
------------------------------

---@class env.sqlite3 : env
local env_sqlite3 = {}

---@class conn.sqlite3 : conn
local conn_sqlite3 = {}

---@class cursor.sqlite3 : cursor
local cursor_sqlite3 = {}

------------------------------
------------------------------
------------------------------

---Create an DuckDB environment object
---@return env.duckdb
function luasql.duckdb() end

---Create an Firebird environment object
---@return env.firebird
function luasql.firebird() end

---Create an MySQL environment object
---@return env.mysql
function luasql.mysql() end

---Create an oci8 environment object
---@return env.oci8
function luasql.oci8() end

---Create an ODBC environment object
---@return env.odbc
function luasql.odbc() end

---Create an PostgreSQL environment object
---@return env.postgres
function luasql.postgres() end

---Create an sqlite environment object
---@return env.sqlite
function luasql.sqlite() end

---Create an sqlite3 environment object
---@return env.sqlite3
function luasql.sqlite3() end

----------ENV:CONNECT()-----------------

---Connects to a data source specified in sourcename using username and password if they are supplied.
---@param sourcename string DSN or connection string
---@param username? string
---@param password? string
---@return conn|nil
---@return string? errmsg
function env:connect(sourcename, username, password) end

---Connects to a DuckDB data source specified in sourcename using username and password if they are supplied.
---@param sourcename string DSN or connection string
---@param username? string
---@param password? string
---@return conn.duckdb|nil
---@return string? errmsg
function env_duckdb:connect(sourcename, username, password) end

---Connects to a Firebird data source specified in sourcename using username and password if they are supplied.
---@param sourcename string DSN or connection string
---@param username? string
---@param password? string
---@return conn.firebird|nil
---@return string? errmsg
function env_firebird:connect(sourcename, username, password) end

---In the MySQL driver, this method adds two optional parameters that indicate the hostname and port to connect.
---It also accepts two optional parameters that indicate a unix socket and the client flag.
---@param sourcename string DSN or connection string
---@param username? string
---@param password? string
---@param hostname? string
---@param port? integer
---@param socket? string
---@param client_flag? integer
---@return conn.mysql|nil
---@return string? errmsg
function env_mysql:connect(sourcename, username, password, hostname, port, socket, client_flag) end

---Connects to a php oci8 data source specified in sourcename using username and password if they are supplied.
---@param sourcename string DSN or connection string
---@param username? string
---@param password? string
---@return conn.oci8|nil
---@return string? errmsg
function env_oci8:connect(sourcename, username, password) end

---Connects to a generic ODBC data source specified in sourcename using username and password if they are supplied.
---@param sourcename string DSN or connection string
---@param username? string
---@param password? string
---@return conn.odbc|nil
---@return string? errmsg
function env_odbc:connect(sourcename, username, password) end

---In the PostgreSQL driver, this method adds two optional parameters that indicate the hostname and port to connect.
---Also, the first parameter can contain all connection information, as stated in the documentation for PQconnectdb function in the PostgreSQL manual
---@param sourcename string DSN or connection string
---@param username? string
---@param password? string
---@param hostname? string
---@param port? integer
---@return conn.postgres|nil
---@return string? errmsg
function env_postgres:connect(sourcename, username, password, hostname, port) end

---Connects to a sqlite data source specified in sourcename using username and password if they are supplied.
---@param sourcename string DSN or connection string
---@param username? string
---@param password? string
---@return conn.sqlite|nil
---@return string? errmsg
function env_sqlite:connect(sourcename, username, password) end

---In the SQLite3 driver, this method adds an optional parameter that indicate the amount of milliseconds
---to wait for a write lock if one cannot be obtained immediately. To connect in `readOnlyMode`, set `readOnlyMode` to true.
---@param sourcename string DSN or connection string
---@param locktimeout? integer This is the number of seconds that a check-in lock will be held on the server before the lock expires. The default is a 60-seconds.
---@param readOnlyMode? boolean
---@return conn.sqlite3|nil
---@return string? errmsg
function env_sqlite3:connect(sourcename, locktimeout, readOnlyMode) end

----------CONN:EXECUTE() METHODS--------------- (for discriminated union/pattern matching purposes)

---Executes the given SQL statement.
---Returns: a `cursor` object if there are results, or the number of rows affected by the command otherwise.
---@param statement string
---@return cursor.duckdb|nil
function conn_duckdb:execute(statement) end

---Executes the given SQL statement.
---Returns: a `cursor` object if there are results, or the number of rows affected by the command otherwise.
---@param statement string
---@return cursor.firebird|nil
function conn_firebird:execute(statement) end

---Executes the given SQL statement.
---Returns: a `cursor` object if there are results, or the number of rows affected by the command otherwise.
---@param statement string
---@return cursor.mysql|nil
function conn_mysql:execute(statement) end

---Executes the given SQL statement.
---Returns: a `cursor` object if there are results, or the number of rows affected by the command otherwise.
---@param statement string
---@return cursor.oci8|nil
function conn_oci8:execute(statement) end

---Executes the given SQL statement.
---Returns: a `cursor` object if there are results, or the number of rows affected by the command otherwise.
---@param statement string
---@return cursor.odbc|nil
function conn_odbc:execute(statement) end

---Executes the given SQL statement.
---Returns: a `cursor` object if there are results, or the number of rows affected by the command otherwise.
---@param statement string
---@return cursor.postgres|nil
function conn_postgres:execute(statement) end

---Executes the given SQL statement.
---Returns: a `cursor` object if there are results, or the number of rows affected by the command otherwise.
---@param statement string
---@return cursor.sqlite|nil
function conn_sqlite:execute(statement) end

---Executes the given SQL statement.
---Returns: a `cursor` object if there are results, or the number of rows affected by the command otherwise.
---@param statement string
---@return cursor.sqlite3|nil
function conn_sqlite3:execute(statement) end

-----------------Generic functions------------------------------

---Closes the environment env. Only successful if all connections pertaining to it were closed first.
---Returns: `true` in case of success and in case of failure it returns `false` with a string message stating the failure reason.
---@return boolean success
---@return string? errmsg
function env:close() end

---Closes the connection conn. Only successful if all cursors pertaining to it have been closed and the connection is still open.
---Returns: `true` in case of success and in case of failure it returns `false` with a string message stating the failure reason.
---@return boolean success
---@return string? errmsg
function conn:close() end

---Commits the current transaction. This feature might not work on database systems that do not implement transactions.
---Returns: `true` in case of success and `false` when the operation could not be performed or when it is not implemented.
---@return boolean success
function conn:commit() end

---Executes the given SQL statement.
---Returns: a `cursor` object if there are results, or the number of rows affected by the command otherwise.
---@param statement string
---@return cursor|nil
function conn:execute(statement) end

---Rolls back the current transaction. This feature might not work on database systems that do not implement transactions.
---Returns: `true` in case of success and `false` when the operation could not be performed or when it is not implemented.
---@return boolean success
function conn:rollback() end

---Turns on or off the "auto commit" mode. This feature might not work on database systems that do not
---implement transactions. On database systems that do not have the concept of "auto commit mode", but
---do implement transactions, this mechanism is implemented by the driver.
---Returns: `true` in case of success and `false` when the operation could not be performed or when it is not implemented.
---@param enabled boolean
---@return boolean success
function conn:setautocommit(enabled) end

---Closes this cursor.
---Returns: `true` in case of success and in case of failure it returns `false` with a string message stating the failure reason.
---@return boolean success
---@return string? errmsg
function cursor:close() end

---Retrieves the next row of results.
---If fetch is called without parameters, the results will be returned directly to the caller.
---If fetch is called with a table, the results will be copied into the table and the changed table will be returned.
---The numerical indices are the positions of the fields in the SELECT statement; the alphanumerical indices are the names of the fields.
---A call to fetch after the last row has already being returned will close the corresponding cursor. 
---Returns: data, as above, or nil if there are no more rows. Note that this method could return nil as a valid result.
---@overload fun(self: cursor, table?: table, modestring?: "n"): any[]|nil
---@overload fun(self: cursor, table?: table, modestring: "a"): table<string, any>|nil
---@param table table A table that should be used to store the next row. This allows the use of a unique table for many fetches, which can improve the overall performance.
---@param modestring? "n"|"a" n: the resulting table will have numerical indices (default); a: the resulting table will have alphanumerical indices
---@return table<string|integer, any>|nil row mode "n" returns in form `row[i]` where "a" returns in form `row.col`
function cursor:fetch(table, modestring) end

---Returns: a list (table) of column names.
---@return string[]
function cursor:getcolnames() end

---Returns: a list (table) of column types.
---@return string[]
function cursor:getcoltypes() end

-----------PostgreSQL Extensions-----------------

---Escape special characters in the given string according to the connection's character set.
---@param str string
---@return string
function conn_postgres:escape(str) end

---The number of rows in the query result.
---@return integer
function cursor_postgres:numrows() end

-----------MySQL Extensions---------------------

---Escape special characters in the given string according to the connection's character set.
---@param str string
---@return string
function conn_mysql:escape(str) end

---Obtains the value generated for an AUTO_INCREMENT column by the previous INSERT or UPDATE statement.
---@return integer
function conn_mysql:getlastautoid() end

---Check whether the connection is closed (returns `false`) or opened (returns `true`). It will return `nil` followed by an error message in case of error.
---@return boolean|nil
---@return string? errmsg
function conn_mysql:ping() end

---The number of rows in the query result.
---@return integer
function cursor_mysql:numrows() end

---Seeks to an arbitrary row in a query result set. The number of the first row is 1.
---@param row_number integer
function cursor_mysql:seek(row_number) end

---Retrieves the next result set, if another result is available (e.g. multiple statements)
---Returns: `true`, if next result was selected. `false` and `-1` if no other result is available.
---`false`, `errno` and `error message`, if an error occurred.
---To use it you need to pass the `CLIENT_MULTI_STATEMENTS = 1<<16` flag on connection.
---Be aware that you need to iterate over all results otherwise you will receive an "out of sync" error. 
---@return boolean success
---@return integer? errno
---@return string? errmsg
function cursor_mysql:nextresult() end

---Checks if next result is available.
---To use it you need to pass the CLIENT_MULTI_STATEMENTS = 1<<16 flag on connection.
---Be aware that you need to iterate over all results otherwise you will receive an "out of sync" error. 
---@return boolean success
function cursor_mysql:hasnextresult() end

-----------SQLite3 Extensions--------------------

---Escape special characters in the given string according to the connection's character set.
---@param str string
---@return string
function conn_sqlite3:escape(str) end

-----------DuckDB Extensions---------------------

---The number of rows in the query result.
---@return integer
function cursor_duckdb:numrows() end

return luasql
