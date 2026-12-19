requires 'perl', '5.036';

# Non-core modules. Core modules need no entry.
requires 'Compress::BGZF';
requires 'Data::MessagePack';
requires 'Date::Parse';
requires 'File::NFSLock';
requires 'Mail::Sendmail';
requires 'Net::SFTP::Foreign';
requires 'Text::FormatTable';
requires 'Tie::DB_FileLock';

on 'test' => sub {
    requires 'Test::More';
};
