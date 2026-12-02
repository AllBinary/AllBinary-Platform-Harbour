#!/usr/bin/env bash

# Checks the Harbour files the Harbour converter generated with Harbour 3.0 (harbour.exe and hbrun.exe of the bin folder
# given as the compiler). HarbourCheck.java (written below):
# 1. compiles every file of the hand written runtime, the dependencies (META-INF/harbour/src of their jars) and this
#    project with harbour -n -w2 -gh to .hrb (Harbour p-code). A compile error, or a W0001 warning (an undeclared
#    variable or a method a class does not declare), fails; a dependency file with a problem is left out and only
#    counted (an optional dependency of a dependency is not transitive, like Java). A project class replaces a runtime or
#    dependency file with the same class name like the Java class path.
# 2. runs jcheck.prg with hbrun: every .hrb is loaded into one Harbour VM (lazy binding), then every project and
#    dependency .hrb is loaded again with full binding, which fails on a function no loaded file defines (Harbour only
#    finds those at link or load time); then every project class is created and initialized (Foo() and Foo_jcls(), the
#    Java static initialization) inside BEGIN SEQUENCE. An error or a Java exception a static initializer leaves is
#    reported ("Harbour static initializer Foo left exception ...", every one printed to the log) and reset, and the check
#    goes on (as Java without a device); the run ends with "Harbour static initializers run: N (K left an exception)" and
#    the check fails when that line is missing.
# 3. a strict text check of this project's files: a method called on Self, ::, a super class (::Bar:m()), a statics
#    object (Foo_jcls():m()) or a new object (Foo():jinit_Foo_N()) must be declared by that class chain, every other
#    method call and field (f_name, jouter) by some class; a class may be defined once; JR_Todo (Java the converter did
#    not convert) fails.
# This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -w "$6")"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No Harbour sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$output_dir/modules/$artifact" "$object_dir"
cp -R "$source_dir/." "$output_dir/src/"
# The sources again under modules/<artifactId>: all dependency jars are unpacked into one folder, so a class two modules
# have (a platform variant such as the TsUtil of J2MEOnly and the smaller one of TempBase, or a No*/Null*/None* stub) is
# only told apart there (Tier 3, as the Goose route languages)
cp -R "$source_dir/." "$output_dir/modules/$artifact/"

echo "Harbour sources: $(find "$source_dir" -name '*.prg' | wc -l)"

# A short temporary copy (the Windows 260 character path limit)
short_tree="$(mktemp -d /tmp/hbXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
mkdir -p "$short_tree/r" "$short_tree/d" "$short_tree/p" "$short_tree/o"
cp -R "$runtime_dir/." "$short_tree/r/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$short_tree/d/"
fi
# A file more dependency modules have: the one of a module that is not a No*/Null*/None* stub, else the one with more
# methods and functions (a superset satisfies code written against the smaller one), as for Goose and Ring
if [ -d "$dependency_dir/modules" ]; then
    perl -e '
        use strict;
        my ($modules, $target) = @ARGV;
        my %candidates;
        opendir(my $dir, $modules) or exit 0;
        my @names = sort grep { !/^\./ && -d "$modules/$_" } readdir($dir);
        closedir($dir);
        for my $module (@names) {
            my @stack = ("");
            while (@stack) {
                my $relative = shift @stack;
                my $path = $relative eq "" ? "$modules/$module" : "$modules/$module/$relative";
                if (-d $path) {
                    opendir(my $sub, $path) or next;
                    push @stack, map { $relative eq "" ? $_ : "$relative/$_" } grep { !/^\./ } readdir($sub);
                    closedir($sub);
                } elsif ($relative =~ /\.prg$/) {
                    push @{$candidates{$relative}}, $module;
                }
            }
        }
        sub stub { return $_[0] =~ /^(No|Null|None)[A-Z]/ ? 1 : 0; }
        sub members {
            my ($file) = @_;
            open(my $in, "<", $file) or return 0;
            my $count = 0;
            while (my $line = <$in>) { $count++ if $line =~ /^(METHOD|FUNCTION|PROCEDURE) /i; }
            close($in);
            return $count;
        }
        for my $relative (sort keys %candidates) {
            my @list = @{$candidates{$relative}};
            next if @list < 2;
            my $best = $list[0];
            for my $module (@list[1..$#list]) {
                my ($a, $b) = (stub($best), stub($module));
                if ($a != $b) {
                    $best = $module if $a;
                } elsif (members("$modules/$module/$relative") > members("$modules/$best/$relative")) {
                    $best = $module;
                }
            }
            print "Harbour duplicate file $relative: using $best (of @list)\n";
            system("cp", "$modules/$best/$relative", "$target/$relative");
        }
    ' "$dependency_dir/modules" "$short_tree/d"
fi
cp -R "$source_dir/." "$short_tree/p/"

cat > "$short_tree/HarbourCheck.java" <<'HBCHECK'
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.regex.*;

/** See build-cygwin.sh. Arguments: compilerBinDir runtimeDir dependencyDir projectDir workDir */
public class HarbourCheck {

    static class ClassInfo {
        String name; String base = ""; String file;
        Set<String> methods = new HashSet<>();
        Set<String> vars = new HashSet<>();
    }

    static final Pattern CREATE = Pattern.compile("^CREATE CLASS\\s+(\\w+)(?:\\s+INHERIT\\s+(\\w+))?", Pattern.CASE_INSENSITIVE);
    static final Pattern DECLARED_METHOD = Pattern.compile("^\\s+(?:METHOD|MESSAGE)\\s+(\\w+)", Pattern.CASE_INSENSITIVE);
    static final Pattern DECLARED_VAR = Pattern.compile("^\\s+VAR\\s+(\\w+)", Pattern.CASE_INSENSITIVE);
    static final Pattern IMPLEMENTATION = Pattern.compile("^METHOD\\s+\\w+\\s*\\([^)]*\\)\\s+CLASS\\s+(\\w+)", Pattern.CASE_INSENSITIVE);
    static final Pattern FUNCTION = Pattern.compile("^(?:STATIC\\s+)?(?:FUNCTION|PROCEDURE)\\s+(\\w+)", Pattern.CASE_INSENSITIVE);

    final Map<String, ClassInfo> classes = new HashMap<>();
    final Set<String> allMethods = new HashSet<>();
    final Set<String> allVars = new HashSet<>();
    final List<String> errors = Collections.synchronizedList(new ArrayList<>());

    static String key(String name) { return name.toLowerCase(Locale.ROOT); }

    static List<File> prgFiles(File directory) {
        List<File> files = new ArrayList<>();
        if (directory.isDirectory()) {
            try (java.util.stream.Stream<Path> stream = Files.walk(directory.toPath())) {
                stream.filter(p -> p.toString().endsWith(".prg")).sorted().forEach(p -> files.add(p.toFile()));
            } catch (IOException e) { throw new UncheckedIOException(e); }
        }
        return files;
    }

    static String read(File file) throws IOException { return new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8).replace("\r", ""); }

    static Set<String> classNames(String text) {
        Set<String> names = new LinkedHashSet<>();
        for (String line : text.split("\n")) {
            Matcher matcher = CREATE.matcher(line);
            if (matcher.find()) names.add(key(matcher.group(1)));
        }
        return names;
    }

    /** The text with the contents of strings ("..." and e"...") and // comments blanked (same length, same lines) */
    static String code(String text) {
        StringBuilder builder = new StringBuilder(text);
        int i = 0;
        while (i < builder.length()) {
            char c = builder.charAt(i);
            if (c == '/' && i + 1 < builder.length() && builder.charAt(i + 1) == '/') {
                while (i < builder.length() && builder.charAt(i) != '\n') { builder.setCharAt(i, ' '); i++; }
                continue;
            }
            if (c == '"' || c == '\'') {
                boolean escaped = c == '"' && i > 0 && (builder.charAt(i - 1) == 'e' || builder.charAt(i - 1) == 'E')
                    && (i < 2 || !(Character.isLetterOrDigit(builder.charAt(i - 2)) || builder.charAt(i - 2) == '_'));
                i++;
                while (i < builder.length() && builder.charAt(i) != c && builder.charAt(i) != '\n') {
                    if (escaped && builder.charAt(i) == '\\' && i + 1 < builder.length()) { builder.setCharAt(i, ' '); i++; }
                    builder.setCharAt(i, ' ');
                    i++;
                }
            }
            i++;
        }
        return builder.toString();
    }

    void model(File file, String text) {
        ClassInfo current = null;
        for (String line : code(text).split("\n", -1)) {
            Matcher create = CREATE.matcher(line);
            if (create.find()) {
                current = new ClassInfo(); current.name = create.group(1); current.file = file.getPath();
                current.base = create.group(2) == null ? "" : create.group(2);
                ClassInfo existing = classes.get(key(current.name));
                if (existing != null && !existing.file.equals(current.file)) {
                    errors.add("HBCHECK ERROR " + file.getPath() + ": class " + current.name + " is also defined by " + existing.file);
                }
                classes.put(key(current.name), current);
                continue;
            }
            if (current == null) continue;
            if (line.trim().equalsIgnoreCase("ENDCLASS")) { current = null; continue; }
            Matcher method = DECLARED_METHOD.matcher(line);
            Matcher var = DECLARED_VAR.matcher(line);
            if (method.find()) { current.methods.add(key(method.group(1))); allMethods.add(key(method.group(1))); }
            else if (var.find()) { current.vars.add(key(var.group(1))); allVars.add(key(var.group(1))); }
        }
    }

    ClassInfo chain(String className, String member, boolean isMethod) {
        ClassInfo info = classes.get(key(className));
        for (int guard = 0; info != null && guard < 60; guard++) {
            if (isMethod ? info.methods.contains(member) : info.vars.contains(member)) return info;
            info = info.base.isEmpty() ? null : classes.get(key(info.base));
        }
        return null;
    }

    boolean isAncestor(String className, String ancestor) {
        ClassInfo info = classes.get(key(className));
        for (int guard = 0; info != null && guard < 60; guard++) {
            if (key(info.name).equals(key(ancestor))) return true;
            info = info.base.isEmpty() ? null : classes.get(key(info.base));
        }
        return false;
    }

    // name( or name (a member use) after a receiver
    static final Pattern MEMBER = Pattern.compile("(::|Self:|\\w+_jcls\\(\\):|(\\w+)\\(\\):|[\\w)\\]]:)(\\w+)(\\s*\\()?", Pattern.CASE_INSENSITIVE);
    static final Set<String> HARBOUR_MESSAGES = new HashSet<>(Arrays.asList("classname", "classh", "isderivedfrom", "iskindof",
        "description", "operation", "args", "gencode", "subcode", "subsystem", "filename", "oscode", "severity", "cargo",
        "jidentity"));

    void strict(File file, String text) {
        String[] lines = code(text).split("\n", -1);
        String[] raw = text.split("\n", -1);
        String currentClass = null;
        for (int number = 0; number < lines.length; number++) {
            String line = lines[number];
            Matcher implementation = IMPLEMENTATION.matcher(line);
            if (implementation.find()) { currentClass = implementation.group(1); continue; }
            if (FUNCTION.matcher(line).find() || CREATE.matcher(line).find()) { currentClass = null; continue; }
            if (raw[number].contains("JR_Todo(")) error(file, number, "not converted: " + raw[number].trim());
            Matcher use = MEMBER.matcher(line);
            int from = 0;
            while (from < line.length() && use.find(from)) {
                String receiver = use.group(1);
                String member = key(use.group(3));
                boolean isCall = use.group(4) != null;
                from = use.end(3);
                if (HARBOUR_MESSAGES.contains(member)) continue;
                String chainClass = null;
                String receiverKey = key(receiver);
                if (receiverKey.equals("::") || receiverKey.equals("self:")) {
                    chainClass = currentClass;
                    // ::Bar:m() calls the method of the super class Bar; ::jouter:x is a field then a member
                    if (!isCall && from < line.length() && line.charAt(from) == ':' && currentClass != null && isAncestor(currentClass, use.group(3))) {
                        Matcher next = Pattern.compile("^:(\\w+)").matcher(line.substring(from));
                        if (next.find()) {
                            String superMember = key(next.group(1));
                            if (chain(use.group(3), superMember, true) == null) error(file, number, "method " + next.group(1) + " is not declared by " + use.group(3) + " or its base classes");
                            from += next.end();
                        }
                        continue;
                    }
                } else if (receiverKey.endsWith("_jcls():")) {
                    chainClass = receiver.substring(0, receiver.length() - "_jcls():".length()) + "_jstatics";
                    if (!classes.containsKey(key(chainClass))) { error(file, number, "no class " + chainClass); continue; }
                } else if (use.group(2) != null) {
                    chainClass = use.group(2);
                    if (!classes.containsKey(key(chainClass))) chainClass = null;
                }
                if (isCall) {
                    if (chainClass != null) {
                        if (chain(chainClass, member, true) == null) error(file, number, "method " + use.group(3) + " is not declared by " + chainClass + " or its base classes");
                    } else if (!allMethods.contains(member)) {
                        error(file, number, "method " + use.group(3) + " is not declared by any class");
                    }
                } else if (member.startsWith("f_") || member.equals("jouter")) {
                    if (chainClass != null) {
                        if (chain(chainClass, member, false) == null) error(file, number, "field " + use.group(3) + " is not declared by " + chainClass + " or its base classes");
                    } else if (!allVars.contains(member)) {
                        error(file, number, "field " + use.group(3) + " is not declared by any class");
                    }
                }
            }
        }
    }

    static final Pattern CALL = Pattern.compile("(?<![:\\w.])([A-Za-z_]\\w*)\\s*\\(");
    static final Set<String> NOT_FUNCTIONS = new HashSet<>(Arrays.asList("if", "elseif", "while", "iif", "case", "for", "each",
        "return", "local", "static", "method", "function", "procedure", "class", "message", "var", "in", "to", "step"));

    /** The names called as functions in the files (not as methods), each with its first file and line */
    Map<String, String> functionCalls(List<File> files) throws IOException {
        Map<String, String> calls = new TreeMap<>();
        for (File file : files) {
            String[] lines = code(read(file)).split("\n", -1);
            for (int number = 0; number < lines.length; number++) {
                String line = lines[number];
                String trimmed = line.trim().toUpperCase(Locale.ROOT);
                if (trimmed.startsWith("METHOD ") || trimmed.startsWith("FUNCTION ") || trimmed.startsWith("MESSAGE ") || trimmed.startsWith("PROCEDURE ")) continue;
                Matcher call = CALL.matcher(line);
                while (call.find()) {
                    String name = key(call.group(1));
                    if (NOT_FUNCTIONS.contains(name)) continue;
                    calls.putIfAbsent(name, file.getPath() + " (" + (number + 1) + ")");
                }
            }
        }
        return calls;
    }

    static final Pattern STRING_NAME = Pattern.compile("\"([A-Za-z_]\\w*)\"");

    /** The names a file uses: called names (Foo(), Foo_jcls(), functions), INHERIT bases and names in strings (class literals) */
    static Set<String> references(File file) throws IOException {
        Set<String> names = new HashSet<>();
        String text = read(file);
        for (String line : code(text).split("\n")) {
            Matcher call = CALL.matcher(line);
            while (call.find()) names.add(key(call.group(1)));
            Matcher create = CREATE.matcher(line);
            if (create.find() && create.group(2) != null) names.add(key(create.group(2)));
        }
        Matcher string = STRING_NAME.matcher(text);
        while (string.find()) names.add(key(string.group(1)));
        return names;
    }

    /** The dependency files the project and runtime files reach through the classes and functions they use (in order) */
    static List<File> reachable(List<File> dependencies, List<File> projectFiles, List<File> runtimeFiles) throws IOException {
        Map<String, File> definer = new HashMap<>();
        for (File file : dependencies) {
            for (String line : code(read(file)).split("\n")) {
                Matcher create = CREATE.matcher(line);
                if (create.find()) {
                    String name = key(create.group(1));
                    definer.putIfAbsent(name, file);
                    definer.putIfAbsent(name + "_jcls", file);
                    continue;
                }
                Matcher function = FUNCTION.matcher(line);
                if (function.find()) definer.putIfAbsent(key(function.group(1)), file);
            }
        }
        Set<File> reached = new HashSet<>();
        Deque<File> queue = new ArrayDeque<>(projectFiles);
        queue.addAll(runtimeFiles);
        Set<File> seen = new HashSet<>(queue);
        while (!queue.isEmpty()) {
            File file = queue.poll();
            for (String name : references(file)) {
                File target = definer.get(name);
                if (target != null && seen.add(target)) { reached.add(target); queue.add(target); }
            }
        }
        List<File> ordered = new ArrayList<>();
        for (File file : dependencies) if (reached.contains(file)) ordered.add(file);
        return ordered;
    }

    /** A file with a class or function (an annotation file has none: its empty .hrb does not load) */
    static boolean hasCode(File file) throws IOException {
        for (String line : code(read(file)).split("\n")) if (CREATE.matcher(line).find() || FUNCTION.matcher(line).find()) return true;
        return false;
    }

    void error(File file, int line, String message) {
        errors.add("HBCHECK ERROR " + file.getPath() + " (" + (line + 1) + "): " + message);
    }

    static String run(List<String> command, File directory, int seconds) throws Exception {
        ProcessBuilder builder = new ProcessBuilder(command);
        builder.directory(directory);
        builder.redirectErrorStream(true);
        Process process = builder.start();
        process.getOutputStream().close();
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        Thread reader = new Thread(() -> { try { process.getInputStream().transferTo(output); } catch (IOException e) { } });
        reader.start();
        if (!process.waitFor(seconds, TimeUnit.SECONDS)) { process.destroyForcibly(); reader.join(5000); return output.toString(StandardCharsets.UTF_8) + "\nHBCHECK TIMEOUT"; }
        reader.join();
        return output.toString(StandardCharsets.UTF_8).replace("\r", "");
    }

    /** Compiles a file to an .hrb in its own folder of out; returns the problems (errors and W0001), empty when it compiled */
    // Files that compiled without a problem, by a hash of the compiler folder, the flags and the file's bytes (the runtime
    // and most dependency files are the same in every module; only the problems of step 1 are used, the .hrb is not)
    static final String COMPILE_FLAGS = "-n -w2 -es0 -gh -q0";
    static File okMarker(String bin, File file) throws Exception {
        java.security.MessageDigest digest = java.security.MessageDigest.getInstance("SHA-256");
        digest.update((bin + "|" + COMPILE_FLAGS + "|").getBytes(StandardCharsets.UTF_8));
        digest.update(Files.readAllBytes(file.toPath()));
        StringBuilder hex = new StringBuilder();
        for (byte b : digest.digest()) hex.append(String.format("%02x", b));
        File folder = new File(System.getProperty("java.io.tmpdir"), "allbinary_harbour_compiled_ok");
        return new File(new File(folder, hex.substring(0, 2)), hex.toString());
    }

    static String compile(String bin, File file, File out) throws Exception {
        File marker = okMarker(bin, file);
        if (marker.isFile()) return "";
        String problemsText = compileUncached(bin, file, out);
        if (problemsText.isEmpty()) {
            try {
                marker.getParentFile().mkdirs();
                File temporary = new File(marker.getParentFile(), marker.getName() + "." + java.util.UUID.randomUUID() + ".tmp");
                Files.write(temporary.toPath(), new byte[0]);
                Files.move(temporary.toPath(), marker.toPath(), StandardCopyOption.REPLACE_EXISTING);
            } catch (IOException e) { }
        }
        return problemsText;
    }

    static String compileUncached(String bin, File file, File out) throws Exception {
        out.mkdirs();
        String include = new File(new File(bin).getParentFile(), "include").getPath();
        String output = run(Arrays.asList(new File(bin, "harbour.exe").getPath(), file.getPath(), "-n", "-w2", "-es0", "-gh", "-q0",
            "-I" + include, "-o" + out.getPath() + File.separator), file.getParentFile(), 120);
        StringBuilder problems = new StringBuilder();
        for (String line : output.split("\n")) {
            if (line.contains(" Error E") || line.contains("Warning W0001") || line.contains("HBCHECK TIMEOUT")) problems.append(line.trim()).append('\n');
        }
        File hrb = new File(out, file.getName().replaceAll("\\.prg$", ".hrb"));
        if (problems.length() == 0 && !hrb.isFile()) problems.append("no .hrb written: ").append(output.trim()).append('\n');
        return problems.toString();
    }

    static final String DRIVER = String.join("\n",
        "PROCEDURE Main( cList, cHrb )",
        "   LOCAL aLines, cLine, h, e, cName, nRun, nLeft",
        "   ErrorBlock( {| e | OutStd( 'HBCHECK ERROR runtime error ' + hb_ValToStr( e:description ) + ' ' + hb_ValToStr( e:operation ) + ' ' + ProcName( 2 ) + '(' + hb_ntos( ProcLine( 2 ) ) + ')' + Chr( 10 ) ), ErrorLevel( 3 ), __Quit() } )",
        "   aLines := hb_ATokens( MemoRead( cList ), Chr( 10 ) )",
        "   BEGIN SEQUENCE WITH {| e | Break( e ) }",
        "      h := hb_hrbLoad( 4, cHrb )",
        "   RECOVER USING e",
        "      OutStd( 'HBCHECK ERROR load ' + cHrb + ': ' + JC_Text( e ) + Chr( 10 ) )",
        "      RETURN",
        "   END SEQUENCE",
        "   FOR EACH cLine IN aLines",
        "      IF Left( cLine, 2 ) == 'F ' .AND. ! __DynsIsFun( SubStr( cLine, 3 ) )",
        "         OutStd( 'HBCHECK UNDEFINED ' + SubStr( cLine, 3 ) + Chr( 10 ) )",
        "      ENDIF",
        "   NEXT",
        "   Eval( hb_macroBlock( 'JR_Setup()' ) )",
        "   nRun := 0",
        "   nLeft := 0",
        "   FOR EACH cLine IN aLines",
        "      IF Left( cLine, 2 ) == 'C '",
        "         cName := SubStr( cLine, 3 )",
        "         nRun++",
        "         BEGIN SEQUENCE WITH {| e | JC_Where( e ), Break( e ) }",
        "            Eval( hb_macroBlock( cName + '()' ) )",
        "            Eval( hb_macroBlock( cName + '_jcls()' ) )",
        "         RECOVER USING e",
        "            nLeft++",
        "            OutStd( 'Harbour static initializer ' + cName + ' left exception (reported and reset, the check goes on): ' + JC_Text( e ) + Chr( 10 ) )",
        "         END SEQUENCE",
        "      ENDIF",
        "   NEXT",
        "   OutStd( 'Harbour static initializers run: ' + hb_ntos( nRun ) + ' (' + hb_ntos( nLeft ) + ' left an exception)' + Chr( 10 ) )",
        "   OutStd( 'HBCHECK DONE ' + ValType( h ) + Chr( 10 ) )",
        "   RETURN",
        "",
        "STATIC FUNCTION JC_Where( e )",
        "   LOCAL cWhere := '', i",
        "   FOR i := 2 TO 6",
        "      IF ! Empty( ProcName( i ) )",
        "         cWhere += ProcName( i ) + '(' + hb_ntos( ProcLine( i ) ) + ') '",
        "      ENDIF",
        "   NEXT",
        "   e:cargo := cWhere",
        "   RETURN NIL",
        "",
        "STATIC FUNCTION JC_Text( e )",
        "   LOCAL cText := ''",
        "   BEGIN SEQUENCE WITH {| x | Break( x ) }",
        "      IF ValType( e ) == 'O' .AND. __objHasData( e, 'DESCRIPTION' )",
        "         cText := hb_ValToStr( e:description ) + ' ' + hb_ValToStr( e:operation ) + ' ' + hb_ValToExp( e:args ) + IIF( ValType( e:cargo ) == 'C', ' at ' + e:cargo, '' )",
        "      ELSEIF ValType( e ) == 'O'",
        "         cText := e:toString_0()",
        "      ELSE",
        "         cText := hb_ValToStr( e )",
        "      ENDIF",
        "   RECOVER",
        "      cText := 'an error ' + ValType( e )",
        "   END SEQUENCE",
        "   RETURN cText",
        "");

    static final Pattern COMPILE_PROBLEM = Pattern.compile("^(.*?\\.prg)\\((\\d+)\\)\\s+(Error E\\d+|Warning W0001)\\s*(.*)$");

    public static void main(String[] args) throws Exception {
        String bin = args[0];
        File runtime = new File(args[1]), dependencies = new File(args[2]), project = new File(args[3]), work = new File(args[4]);
        HarbourCheck check = new HarbourCheck();
        List<File> projectFiles = prgFiles(project);
        Set<String> taken = new HashSet<>();
        for (File file : projectFiles) taken.addAll(classNames(read(file)));
        List<File> runtimeFiles = new ArrayList<>();
        for (File file : prgFiles(runtime)) {
            Set<String> names = classNames(read(file));
            if (!names.isEmpty() && !Collections.disjoint(names, taken)) continue;
            taken.addAll(names); runtimeFiles.add(file);
        }
        List<File> dependencyFiles = new ArrayList<>();
        int replaced = 0;
        for (File file : prgFiles(dependencies)) {
            Set<String> names = classNames(read(file));
            if (!Collections.disjoint(names, taken)) { replaced++; continue; }
            taken.addAll(names); dependencyFiles.add(file);
        }

        // 1. compile each file (to its own folder: two files may have one name)
        File out = new File(work, "o");
        Map<File, String> problems = new ConcurrentHashMap<>();
        List<File> all = new ArrayList<>(runtimeFiles); all.addAll(dependencyFiles); all.addAll(projectFiles);
        ExecutorService pool = Executors.newFixedThreadPool(Math.max(2, Math.min(8, Runtime.getRuntime().availableProcessors() / 2)));
        List<Future<?>> futures = new ArrayList<>();
        for (int index = 0; index < all.size(); index++) {
            final File file = all.get(index); final File folder = new File(out, Integer.toString(index));
            futures.add(pool.submit(() -> {
                String problem = compile(bin, file, folder);
                if (!problem.isEmpty()) problems.put(file, problem);
                return null;
            }));
        }
        for (Future<?> future : futures) future.get();
        pool.shutdown();
        int leftOut = 0;
        List<File> loadedDependencies = new ArrayList<>();
        for (File file : all) {
            String problem = problems.get(file);
            if (problem == null) {
                if (dependencyFiles.contains(file) && hasCode(file)) loadedDependencies.add(file);
                continue;
            }
            if (dependencyFiles.contains(file)) {
                leftOut++;
                System.out.println("HBCHECK DEPENDENCY " + file.getPath() + ": " + problem.split("\n")[0]);
            } else {
                for (String line : problem.split("\n")) check.errors.add("HBCHECK ERROR " + file.getPath() + ": " + line);
            }
        }

        // 2. one compilation unit of every file (Harbour 3.0 does not bind calls between lazily loaded .hrb modules
        //    reliably), loaded by jcheck.prg with hbrun: undefined functions, then the class initialization
        File driver = new File(work, "jcheck.prg");
        Files.write(driver.toPath(), DRIVER.getBytes(StandardCharsets.UTF_8));
        String driverProblem = compileUncached(bin, driver, new File(work, "jc"));
        if (!driverProblem.isEmpty()) check.errors.add("HBCHECK ERROR jcheck.prg: " + driverProblem);
        for (int attempt = 0; attempt < 100 && check.errors.isEmpty(); attempt++) {
            // Only the dependency files the project reaches (Harbour 3.0 compiles one big unit in time that grows faster
            // than its size: a module with 600 dependency files took minutes); the strict check still models all of them
            List<File> unitDependencies = reachable(loadedDependencies, projectFiles, runtimeFiles);
            List<File> included = new ArrayList<>();
            for (File file : runtimeFiles) if (hasCode(file)) included.add(file);
            included.addAll(unitDependencies);
            for (File file : projectFiles) if (hasCode(file)) included.add(file);
            StringBuilder unit = new StringBuilder();
            for (File file : included) unit.append("#include \"").append(file.getPath()).append("\"\n");
            File jall = new File(work, "jall.prg");
            Files.write(jall.toPath(), unit.toString().getBytes(StandardCharsets.UTF_8));
            File jallOut = new File(work, "ja");
            String include = new File(new File(bin).getParentFile(), "include").getPath();
            jallOut.mkdirs();
            String compileOutput = run(Arrays.asList(new File(bin, "harbour.exe").getPath(), jall.getPath(), "-n", "-w2", "-es0", "-gh", "-q0",
                "-I" + include, "-o" + jallOut.getPath() + File.separator), work, 1200);
            Set<File> badDependencies = new LinkedHashSet<>();
            for (String line : compileOutput.split("\n")) {
                Matcher matcher = COMPILE_PROBLEM.matcher(line.trim());
                if (!matcher.find()) continue;
                File source = new File(matcher.group(1));
                if (loadedDependencies.contains(source)) { badDependencies.add(source); System.out.println("HBCHECK DEPENDENCY " + line.trim()); }
                else check.errors.add("HBCHECK ERROR " + line.trim());
            }
            if (!check.errors.isEmpty()) break;
            if (!badDependencies.isEmpty()) { loadedDependencies.removeAll(badDependencies); leftOut += badDependencies.size(); continue; }
            File hrb = new File(jallOut, "jall.hrb");
            if (!hrb.isFile()) { check.errors.add("HBCHECK ERROR jall.prg: no .hrb written: " + compileOutput.trim()); break; }

            Map<String, String> projectCalls = check.functionCalls(projectFiles);
            Map<String, List<File>> dependencyCalls = new HashMap<>();
            for (File file : unitDependencies) {
                for (String name : check.functionCalls(Collections.singletonList(file)).keySet()) dependencyCalls.computeIfAbsent(name, k -> new ArrayList<>()).add(file);
            }
            Set<String> names = new TreeSet<>(projectCalls.keySet()); names.addAll(dependencyCalls.keySet());
            StringBuilder list = new StringBuilder();
            for (String name : names) list.append("F ").append(name).append('\n');
            for (File file : projectFiles) for (String name : classNames(read(file))) if (!name.endsWith("_jstatics")) list.append("C ").append(name).append('\n');
            File listFile = new File(work, "jcheck.txt");
            Files.write(listFile.toPath(), list.toString().getBytes(StandardCharsets.UTF_8));
            String output = run(Arrays.asList(new File(bin, "hbrun.exe").getPath(), new File(new File(work, "jc"), "jcheck.hrb").getPath(), listFile.getPath(), hrb.getPath()), work, 1200);
            boolean done = false;
            boolean counted = false;
            List<String> initReports = new ArrayList<>();
            for (String line : output.split("\n")) {
                if (line.startsWith("HBCHECK DONE")) { done = true; continue; }
                if (line.startsWith("Harbour static initializers run: ")) { counted = true; initReports.add(line); continue; }
                if (line.startsWith("Harbour static initializer ")) { initReports.add(line); continue; }
                if (line.startsWith("HBCHECK ERROR")) { check.errors.add(line); continue; }
                if (line.startsWith("HBCHECK UNDEFINED ")) {
                    String name = key(line.substring(18).trim());
                    if (projectCalls.containsKey(name)) check.errors.add("HBCHECK ERROR " + projectCalls.get(name) + ": undefined function " + name);
                    List<File> users = dependencyCalls.get(name);
                    if (users != null) for (File user : users) { if (badDependencies.add(user)) System.out.println("HBCHECK DEPENDENCY " + user.getPath() + ": undefined function " + name); }
                    continue;
                }
                if (line.startsWith("HBCHECK TIMEOUT")) check.errors.add("HBCHECK ERROR hbrun timed out");
            }
            if (!check.errors.isEmpty()) break;
            if (!badDependencies.isEmpty()) { loadedDependencies.removeAll(badDependencies); leftOut += badDependencies.size(); continue; }
            // every static initializer report reaches the log (an exception one leaves is reported, not a failure, like
            // Java without a device); the count line must be there
            for (String report : initReports) System.out.println(report);
            if (!done && check.errors.isEmpty()) check.errors.add("HBCHECK ERROR hbrun did not finish: " + output.trim());
            if (done && !counted) check.errors.add("HBCHECK ERROR hbrun printed no Harbour static initializers run: line");
            break;
        }

        // 3. strict text check
        if (check.errors.isEmpty()) {
            for (File f : runtimeFiles) check.model(f, read(f));
            for (File f : loadedDependencies) check.model(f, read(f));
            for (File f : projectFiles) check.model(f, read(f));
            for (File f : projectFiles) check.strict(f, read(f));
        }
        for (String error : check.errors) System.out.println(error);
        System.out.println("Harbour check: " + projectFiles.size() + " project files, " + runtimeFiles.size() + " runtime files, "
            + dependencyFiles.size() + " dependency files (" + replaced + " replaced by this project, " + leftOut + " left out), "
            + check.errors.size() + " errors");
        System.exit(check.errors.isEmpty() ? 0 : 1);
    }
}
HBCHECK

java_command="java"
if [ -n "${JAVA_HOME:-}" ] && [ -x "$(cygpath -u "$JAVA_HOME")/bin/java" ]; then java_command="$(cygpath -u "$JAVA_HOME")/bin/java"; fi

output="$("$java_command" "$(cygpath -w "$short_tree/HarbourCheck.java")" "$compiler" \
    "$(cygpath -w "$short_tree/r")" "$(cygpath -w "$short_tree/d")" "$(cygpath -w "$short_tree/p")" "$(cygpath -w "$short_tree")" < /dev/null 2>&1 | tr -d '\r')"
status=$?
short_windows="$(cygpath -w "$short_tree")"
strip() { HB_TREE="$short_windows" awk '{ t = ENVIRON["HB_TREE"]; while ((i = index($0, t)) > 0) $0 = substr($0, 1, i - 1) substr($0, i + length(t)); print }'; }
echo "$output" | grep -v '^HBCHECK DEPENDENCY' | grep -v '^HBCHECK ERROR' | strip
dependency_problems="$(echo "$output" | grep -c '^HBCHECK DEPENDENCY')"
if [ "$dependency_problems" != "0" ]; then
    echo "Harbour dependency problems (files left out, optional dependencies): $dependency_problems"
    echo "$output" | grep '^HBCHECK DEPENDENCY' | head -5 | strip
fi
problems="$(echo "$output" | grep '^HBCHECK ERROR')"
if [ -z "$problems" ] && [ "$status" = "0" ] && echo "$output" | grep -q '^Harbour check: ' \
    && echo "$output" | grep -q '^Harbour static initializers run: '; then
    echo "Harbour loaded: $artifact"
    exit 0
fi
echo "$problems" | head -${HBCHECK_SHOW:-60} | strip
echo "Harbour build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
