unit module ML::NLPTemplateEngine::Ingestion;

use Data::TypeSystem;
use ML::NLPTemplateEngine::Utilities;
use JSON::Fast;

our proto ConvertJSONData(|) is export {*}

multi sub ConvertJSONData($fileName where $fileName.defined && $fileName.IO.f) {
    my $specs = from-json(slurp($fileName));
    return ConvertJSONData($specs);
}

multi sub ConvertJSONData($specs = Whatever) {
    if $specs.isa(Whatever) {
        return ConvertJSONData(%?RESOURCES<qas-parameters.json>.open);
    }

    my @expectedKeys = <Defaults Parameters Shortcuts Templates>;
    die "The workflows speicifaction is expected to be a hashmap of hashmaps each with keys \"{@expectedKeys.join('", "')}\"."
    unless $specs ~~ Map:D && $specs.map({ $_.value.keys (&) @expectedKeys })».elems.min;

    return $specs
}
