// Run both language suites. Only --record writes files.
const fs = require("node:fs");
const path = require("node:path");
const assert = require("node:assert/strict");
const sml = require("@sosml/interpreter");
const SWIPL = require("swipl-wasm");
const read = file => fs.readFileSync(path.join(__dirname, file), "utf8");
const runTime = new Date().toISOString();
const versions = require("./package.json").devDependencies;

function evaluate(code, state) {
  const result = sml.interpret(code, state);
  if (result.evaluationErrored) {
    throw new Error(code + "\n" + result.error);
  }
  return result;
}

function runSML() {
  const initial = sml.getFirstState();
  const defs = evaluate(read("SML/functions.sml"), initial).state;
  const log = ["CS 361 | Standard ML", "SOSML " + versions["@sosml/interpreter"], runTime,
    "", "Functions and inferred types", defs.toString({stopId: initial.id + 1}).trim(),
    "", "Examples from the slides"];
  // Each example and assertion is a complete, one-line SML phrase.
  // Run it in the same environment as its peers so 'it' cannot leak between tests.
  let testState = defs;
  let passed = 0;
  for (const file of ["examples.sml", "tests.sml"]) {
    for (const item of read("SML/" + file).split(/\r?\n/)) {
      const line = item.trim();
      if (!line) continue;
      if (line.startsWith("(*") && line.endsWith("*)")) {
        log.push("", line.slice(2, -2).trim());
      } else if (file === "examples.sml") {
        const result = evaluate(line, defs);
        log.push("- " + line, result.state.toString({stopId: defs.id + 1}).trim());
        for (const w of result.warnings) log.push("Warning: " + w.message.trim());
      } else if (line.startsWith("fun ")) {
        testState = evaluate(line, testState).state;
      } else {
        assert.match(line, /^check \(.*\);$/);
        evaluate(line, testState);
        log.push("PASS  " + line.slice(7, -2));
        passed++;
      }
    }
  }

  log.push("", "Expected type errors | Each expression is compiled separately");
  let rejected = 0;
  for (const phrase of read("SML/type-errors.txt").trim().split(/\r?\n/)) {
    assert.throws(() => sml.interpret(phrase, defs), error => {
      if (error.name !== "Elaboration failed" || !error.message.includes("Type clash")) return false;
      log.push("PASS  Rejected " + phrase, "      " + error.message);
      return true;
    }, "Expected a type error in " + phrase);
    rejected++;
  }
  assert(passed > 0 && rejected > 0);
  log.push("", passed + " SML assertions passed. " + rejected + " expected type errors confirmed.");
  return log;
}

async function runProlog() {
  const output = [], diagnostics = [];
  const sw = await SWIPL({
    arguments: ["-q"],
    print: line => output.push(line),
    printErr: line => diagnostics.push(line)
  });
  sw.FS.mkdir("/Prolog");
  for (const name of fs.readdirSync(path.join(__dirname, "Prolog"))) {
    if (name.endsWith(".pl")) sw.FS.writeFile("/Prolog/" + name, read("Prolog/" + name));
  }
  function ask(goal) {
    const reply = sw.prolog.query(goal).once();
    assert(reply && reply.success, "Query failed: " + goal);
    return reply;
  }

  try {
    const {A, B, C} = ask("current_prolog_flag(version_data, swi(A,B,C,_)).");
    const heading = ["CS 361 | Prolog", "SWI-Prolog " + [A,B,C].join(".") +
      " (swipl-wasm " + versions["swipl-wasm"] + ")", runTime, "",
      "Read each line as   answer template <- query => all solutions.",
      "[] means no proof. [true] means the goal succeeded once.", ""];
    ask("consult('/Prolog/tests.pl').");
    ask("run_checks.");
    assert.equal(diagnostics.length, 0, diagnostics.join("\n"));
    const total = output.filter(line => line.startsWith("PASS  ")).length;
    assert(total > 0 && output.includes(total + " Prolog checks passed."));
    ask("run_traces.");
    assert(diagnostics.some(line => line.includes("Exit: examples:factorial(4, 24)")));
    assert(diagnostics.some(line => line.includes("Exit: slide_lists:bsort([5, 2, 3, 1], [1, 2, 3, 5])")));
    return [...heading, ...output, "", "SWI-Prolog traces | Prolog1 pp. 35 and 42", ...diagnostics];
  } catch (error) {
    console.error(...output.slice(-3), diagnostics.join("\n"));
    throw error;
  }
}

async function main() {
  const results = {SML: runSML(), Prolog: await runProlog()};
  for (const [language, lines] of Object.entries(results)) {
    const report = lines.join("\n") + "\n";
    process.stdout.write(report);
    if (process.argv.includes("--record")) {
      fs.writeFileSync(path.join(__dirname, language, "results.txt"), report);
    }
  }
}

main().catch(error => {
  console.error(error.toString());
  process.exitCode = 1;
});
