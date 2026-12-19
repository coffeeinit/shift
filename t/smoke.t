use v5.36;
use strict;
use warnings;
use Test::More;
use FindBin qw($Bin);

my $root = "$Bin/..";

for my $bin (qw(shiftc shift-mgr shift-aux)) {
    my $taint = $bin eq 'shiftc' ? '' : '-T';
    my $out = `perl $taint -c $root/bin/$bin 2>&1`;
    like($out, qr/syntax OK/, "$bin compiles");
}

my $help = `$root/bin/shiftc -h 2>/dev/null`;
like($help, qr/^Usage: shiftc/m, 'shiftc help shows usage');
like($help, qr/--wait/, 'shiftc help lists wait option');

my $esc = `$root/bin/shift-aux escape 'a b'`;
is($esc, 'a%20b', 'shift-aux escape works');

my $unesc = `$root/bin/shift-aux unescape 'a%20b'`;
chomp $unesc;
is($unesc, 'a b', 'shift-aux unescape works');

ok(-f "$root/etc/shiftrc.example", 'config sample exists');
ok(-f "$root/LICENSE", 'license exists');

done_testing();
