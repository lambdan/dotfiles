// JavaScript must be written in ECMAScript 5.1.

var APP1 = "com.google.chrome";
var APP2 = "com.DanPristupov.Fork";
var APP3 = "com.googlecode.iterm2";
var APP4 = "com.microsoft.VSCode";
var APP5 = "com.anthropic.claudefordesktop";
var APP6 = "com.electron.dockerdesktop";

var MODIFIER = "left_control";

function main() {
  return {
    description: 'Open apps with MODIFIER+1/2/3/4',
    description_notes: ['yada yada'],
    manipulators: [
      openApplication('1', APP1),
      openApplication('2', APP2),
      openApplication('3', APP3),
      openApplication('4', APP4),
      openApplication('5', APP5),
      openApplication('6', APP6)
    ],
  }
}

function openApplication(from, bundleIdentifier) {
  // Output a debug message
  console.log(from + ' -> ' + bundleIdentifier)

  return {
    type: 'basic',
    from: {
      key_code: from,
      modifiers: {
        mandatory: [MODIFIER],
      },
    },
    to: [
      {
        software_function: {
          open_application: { bundle_identifier: bundleIdentifier },
        },
      },
    ],
  }
}

main()
