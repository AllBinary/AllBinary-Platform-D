#!/usr/bin/env bash

# Checks the D files the D converter generated with LDC (ldc2 -o-: parse and semantic analysis, no object files).
# The hand written runtime, the D sources of the dependencies (META-INF/d/src of their jars) and this project are copied
# to one short temporary tree. Every converted file is a module named by its Java qualified name (org_x_Foo) that imports
# the module jall, so this script writes jall.d that publicly imports every module, and all the files are given to one
# ldc2 run (the module names do not follow the folders, so imports are not found by path).
# A module that a file imports and no file defines (a class of a dependency's optional dependency, not transitive like
# Java, or a java.* class the runtime does not have) is a stub module with a stub class so the check goes on.
# Only an error in this project's files, the runtime or jall fails the build.
# This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No D sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$object_dir"
cp -R "$source_dir/." "$output_dir/src/"

# A deep project folder plus a deep package can pass the Windows 260 character path limit, so the check runs in a short
# temporary tree: runtime/, dependencies/, project/ and stubs/
short_tree="$(mktemp -d /tmp/dcheckXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
mkdir -p "$short_tree/runtime" "$short_tree/dependencies" "$short_tree/project" "$short_tree/stubs"
cp -R "$runtime_dir/." "$short_tree/runtime/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$short_tree/dependencies/"
fi
cp -R "$source_dir/." "$short_tree/project/"
# Only the D files
find "$short_tree" -type f ! -name '*.d' -delete
# A dependency file that this project also has (the same package path) is this project's
(cd "$short_tree/project" && find . -type f -name '*.d') | while IFS= read -r file; do
    rm -f "$short_tree/dependencies/$file"
done
# The runtime the dependencies were built with is the runtime here
rm -rf "$short_tree/dependencies/java" "$short_tree/dependencies/allbinary_java.d"
cd "$short_tree" || exit 1
own_count="$(find project -type f -name '*.d' | wc -l)"
echo "D files: $own_count"
if [ "$own_count" = "0" ]; then
    echo "D checked: $artifact"
    exit 0
fi

# The modules the files define (a module defined twice keeps the first file: the project, then the runtime) and the
# imports (static import module; and the class scope alias Symbol = module.Symbol;) of modules no file defines
perl -e '
    use strict;
    my (%defined, %symbols, @files);
    for my $file (@ARGV) {
        open(my $in, "<", $file) or next;
        my $module;
        my @imports;
        while (my $line = <$in>) {
            if (!defined($module) && $line =~ /^module\s+([A-Za-z0-9_]+)\s*;/) { $module = $1; }
            elsif ($line =~ /^static import\s+([A-Za-z0-9_]+)\s*;/) { push @imports, [$1, ""]; }
            elsif ($line =~ /^\s*alias\s+([A-Za-z0-9_]+)\s*=\s*([A-Za-z0-9_]+)\.([A-Za-z0-9_]+)\s*;/) { push @imports, [$2, $3]; }
        }
        # An alias of a module the file imports (not alias name = Base.name of the methods of a super class)
        my %static = map { $_->[0] => 1 } grep { $_->[1] eq "" } @imports;
        @imports = grep { $static{$_->[0]} } @imports;
        close($in);
        next unless defined $module;
        if ($defined{$module}) { print STDERR "D duplicate module $module: $file (kept $defined{$module})\n"; next; }
        $defined{$module} = $file;
        push @files, $file;
        for my $import (@imports) { $symbols{$import->[0]}{$import->[1]} = 1; }
    }
    open(my $list, ">", "files.rsp") or die;
    open(my $all, ">", "jall.d") or die;
    print $all "// Every module of this program: each converted file imports it\nmodule jall;\n\n";
    for my $module (sort keys %defined) { print $all "public import $module;\n"; }
    for my $file (@files) { print $list "$file\n"; }
    for my $module (sort keys %symbols) {
        next if $defined{$module};
        open(my $stub, ">", "stubs/$module.d") or die;
        print $stub "// A module no file defines (an optional dependency of a dependency, or a java class the runtime does not have)\nmodule $module;\n\nimport jall;\n";
        for my $symbol (sort keys %{$symbols{$module}}) {
            next if $symbol eq "";
            print $stub "\nclass $symbol : JObjectBase\n{\n    this(A...)(A arguments) { }\n}\n";
        }
        close($stub);
        print $all "public import $module;\n";
        print $list "stubs/$module.d\n";
        print "D stub: $module\n";
    }
    print $list "jall.d\n";
    close($list);
    close($all);
' $(find project -type f -name '*.d' | sort) runtime/allbinary_java.d $(find runtime -type f -name '*.d' ! -name allbinary_java.d | sort) $(find dependencies -type f -name '*.d' | sort)

compiler_windows="$compiler"
output="$("$compiler_windows" -o- -verrors=0 "${compiler_flags[@]}" @files.rsp 2>&1)"
status=$?
cp files.rsp jall.d "$object_dir/" 2>/dev/null
cp -R stubs "$object_dir/" 2>/dev/null

errors="$(echo "$output" | tr '\\' '/' | grep -E '\): Error: ' )"
own_errors="$(echo "$errors" | grep -E '^(project|runtime)/|^jall\.d' )"
dependency_errors="$(echo "$errors" | grep -v -E '^(project|runtime)/|^jall\.d' | grep -c . )"
if [ "$status" = "0" ]; then
    echo "D checked: $artifact"
    exit 0
fi
if [ -z "$own_errors" ]; then
    echo "$errors" | head -20
    echo "D errors only in dependency files ($dependency_errors): not this project's"
    echo "D checked: $artifact"
    exit 0
fi
echo "$output" | tr '\\' '/' | grep -E '^(project|runtime)/|^jall\.d' | grep -E 'Error' | head -60
echo "D own errors: $(echo "$own_errors" | grep -c .) dependency errors: $dependency_errors"
echo "D build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
