unit module ML::NLPTemplateEngine::Utilities;


our proto sub to-number-maybe(Str $x) {*}

multi sub to-number-maybe(Str $x) {
    my $res = +$x;
    $res.defined ?? $res !! $x
}

#----------------------------------------------------------
our proto sub normalize-quotes($x) {*}

multi sub normalize-quotes(@x) {
    @x.map({ normalize-quotes($_) }).List;
}

multi sub normalize-quotes(Str $x) {
    if $x ~~ / ^ \" (.+) \" $/ {
        return $0.Str;
    }
    return $x;
}

#----------------------------------------------------------
our proto sub from-wl-spec-maybe($x) {*}

multi sub from-wl-spec-maybe($x where * !~~ Str) {
    $x
}

multi sub from-wl-spec-maybe(Str $x) {
    my regex wl-spec {
        ^ \{  $<words>=([\" \S+ \"]+ % [\h* ',' \h*]) \} $
    };
    if $x ~~ &wl-spec {
        return $x.substr(1, *- 1).split(/ \h* ',' \h*/, :skip-empty).&normalize-quotes.List;
    }
    return $x;
}

#----------------------------------------------------------
our proto sub to-nested-pairs($x) {*}

our multi sub to-nested-pairs(@x) {
    reduce({ Pair.new($^b, $^a) }, |@x.reverse)
}

#----------------------------------------------------------
our proto sub normalize-template($tmpl) {*}

our multi sub normalize-template(Str $tmpl) {

}
