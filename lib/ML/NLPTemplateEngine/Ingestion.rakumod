unit module ML::NLPTemplateEngine::Ingestion;

use Data::TypeSystem;
use ML::NLPTemplateEngine::Utilities;

our proto ConvertJSONData(|) is export {*}

multi sub ConvertJSONData($fileName where *.IO.f) {
    my %specs = from-json(slurp($fileName));
    return ConvertJSONData(%specs);
}

multi sub ConvertJSONData(%specs) {}
