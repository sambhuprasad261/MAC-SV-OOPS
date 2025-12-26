
//////////////////////////////////////////////////////////////
// STARTER CODE
// mac_pkg.sv - package of MAC verification classes
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Aggregates all transaction, driver, monitor, env, and test files
//////////////////////////////////////////////////////////////
package mac_pkg;
  `include "ece_transcation.sv"
  `include "ece593_driver.sv"      // but strip out interface includes inside mac_driver.sv
  `include "ece593_monitor.sv"     // likewise for mac_monitor.sv
  `include "ece593_scoreboard.sv"
  `include "ece593_generator.sv"
  `include "ece593_env.sv"
  `include "ece593_test.sv"
endpackage