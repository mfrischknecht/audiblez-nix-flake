{ pkgs, languages }:

let optionalLanguage = 
  name: models: if builtins.elem name languages then models else [];

in 
with pkgs.python3Packages.spacy-models;

[
  xx_ent_wiki_sm
  xx_sent_ud_sm
]

++ (optionalLanguage "ca" [
  ca_core_news_lg
  ca_core_news_md
  ca_core_news_sm
  ca_core_news_trf
])

++ (optionalLanguage "da" [
  da_core_news_lg
  da_core_news_md
  da_core_news_sm
  da_core_news_trf
])

++ (optionalLanguage "de" [
  de_core_news_lg
  de_core_news_md
  de_core_news_sm
  de_dep_news_trf
])

++ (optionalLanguage "el" [
  el_core_news_lg
  el_core_news_md
  el_core_news_sm
])

++ (optionalLanguage "en" [
  en_core_web_lg
  en_core_web_md
  en_core_web_sm
  # en_core_web_trf # Currently broken
])

++ (optionalLanguage "es" [
  es_core_news_lg
  es_core_news_md
  es_core_news_sm
  es_dep_news_trf
])

++ (optionalLanguage "fi" [
  fi_core_news_lg
  fi_core_news_md
  fi_core_news_sm
])

++ (optionalLanguage "fr" [
  fr_core_news_lg
  fr_core_news_md
  fr_core_news_sm
  fr_dep_news_trf
])

++ (optionalLanguage "hr" [
  hr_core_news_lg
  hr_core_news_md
  hr_core_news_sm
])

++ (optionalLanguage "it" [
  it_core_news_lg
  it_core_news_md
  it_core_news_sm
])

++ (optionalLanguage "ja" [
  ja_core_news_lg
  ja_core_news_md
  ja_core_news_sm
  ja_core_news_trf
])

++ (optionalLanguage "ko" [
  ko_core_news_lg
  ko_core_news_md
  ko_core_news_sm
])

++ (optionalLanguage "lt" [
  lt_core_news_lg
  lt_core_news_md
  lt_core_news_sm
])

++ (optionalLanguage "mk" [
  mk_core_news_lg
  mk_core_news_md
  mk_core_news_sm
])

++ (optionalLanguage "nb" [
  nb_core_news_lg
  nb_core_news_md
  nb_core_news_sm
])

++ (optionalLanguage "nl" [
  nl_core_news_lg
  nl_core_news_md
  nl_core_news_sm
])

++ (optionalLanguage "pl" [
  pl_core_news_lg
  pl_core_news_md
  pl_core_news_sm
])

++ (optionalLanguage "pt" [
  pt_core_news_lg
  pt_core_news_md
  pt_core_news_sm
])

++ (optionalLanguage "ro" [
  ro_core_news_lg
  ro_core_news_md
  ro_core_news_sm
])

++ (optionalLanguage "ru" [
  ru_core_news_lg
  ru_core_news_md
  ru_core_news_sm
])

++ (optionalLanguage "sl" [
  sl_core_news_lg
  sl_core_news_md
  sl_core_news_sm
  sl_core_news_trf
])

++ (optionalLanguage "sv" [
  sv_core_news_lg
  sv_core_news_md
  sv_core_news_sm
])

++ (optionalLanguage "uk" [
  uk_core_news_lg
  uk_core_news_md
  uk_core_news_sm
  uk_core_news_trf
])

++ (optionalLanguage "zh" [
  zh_core_web_lg
  zh_core_web_md
  zh_core_web_sm
  zh_core_web_trf
])
