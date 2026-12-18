use rebis_lang::{orchestrate, parse, Oracle, Record};

struct Fixture;

impl Oracle for Fixture {
    fn fire(&self, prompt: &str) -> Option<String> {
        assert_eq!(prompt, "Which test failed?");
        Some("parser_roundtrip".into())
    }
}

fn main() {
    let program = parse(r#""Which test failed?""#).unwrap();
    let mut record = Record::from_texts::<&str>(&[]);
    let run = orchestrate(&program, &mut record, &Fixture);
    assert!(run.diagnostics.is_empty());
    assert_eq!(run.output.as_deref(), Some("parser_roundtrip"));
    println!("{}", run.output.unwrap());
}
