model Test_bench
  Bat bat annotation(
    Placement(transformation(origin = {-21, 11}, extent = {{-31, -31}, {31, 31}})));
  BMS_controller bMS_controller annotation(
    Placement(transformation(origin = {-19, -59}, extent = {{-33, -33}, {33, 33}})));
  Modelica.Blocks.Sources.Step step(height = -9998.9, offset = 1e4, startTime = 1.5)  annotation(
    Placement(transformation(origin = {-84, 86}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.BooleanToReal K_pos(realTrue = 1e-4, realFalse = 1e5)  annotation(
    Placement(transformation(origin = {-196, 76}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.BooleanToReal K_neg(realTrue = 1e-4, realFalse = 1e5)  annotation(
    Placement(transformation(origin = {-202, 36}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.BooleanToReal K_pre(realTrue = 1e-4, realFalse = 1e5)  annotation(
    Placement(transformation(origin = {-202, 8}, extent = {{-6, -6}, {6, 6}})));
  StateGraph_BMS stateGraph_BMS annotation(
    Placement(transformation(origin = {-253, 15}, extent = {{-25, -25}, {25, 25}})));
  Modelica.Blocks.Continuous.FirstOrder fo_pos(initType = Modelica.Blocks.Types.Init.SteadyState, k = 1, T = 0.005)  annotation(
    Placement(transformation(origin = {-168, 90}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Continuous.FirstOrder fo_neg(initType = Modelica.Blocks.Types.Init.SteadyState, k = 1, T = 0.005)  annotation(
    Placement(transformation(origin = {-178, 46}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Continuous.FirstOrder fo_pre(initType = Modelica.Blocks.Types.Init.SteadyState, k = 1, T = 0.005)  annotation(
    Placement(transformation(origin = {-166, 6}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Electrical.Analog.Basic.VariableResistor R_pos annotation(
    Placement(transformation(origin = {-138, 82}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.VariableResistor R_neg annotation(
    Placement(transformation(origin = {-148, 44}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.VariableResistor R_pre_sw annotation(
    Placement(transformation(origin = {-138, -16}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.Resistor R_pre(R = 60)  annotation(
    Placement(transformation(origin = {-6, 88}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Sensors.CurrentSensor I_pre_sens annotation(
    Placement(transformation(origin = {24, 62}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.Capacitor C_bus(C = 0.002)  annotation(
    Placement(transformation(origin = {54, 46}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor V_bus_sens annotation(
    Placement(transformation(origin = {66, 78}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.VariableResistor R_load annotation(
    Placement(transformation(origin = {120, 32}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.BooleanStep hv_enable(startTime = 0.2, startValue = false)  annotation(
    Placement(transformation(origin = {-260, -54}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Sources.BooleanConstant fault_reset(k = false)  annotation(
    Placement(transformation(origin = {-260, -90}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Electrical.Analog.Sources.StepCurrent stepCurrent(I = 0.1, offset = 0, startTime = 1.5)  annotation(
    Placement(transformation(origin = {-152, -86}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(K_pos.y, fo_pos.u) annotation(
    Line(points = {{-190, 76}, {-184, 76}, {-184, 90}, {-176, 90}}, color = {0, 0, 127}));
  connect(K_neg.y, fo_neg.u) annotation(
    Line(points = {{-196, 36}, {-194, 36}, {-194, 46}, {-186, 46}}, color = {0, 0, 127}));
  connect(K_pre.y, fo_pre.u) annotation(
    Line(points = {{-195, 8}, {-184.5, 8}, {-184.5, 6}, {-174, 6}}, color = {0, 0, 127}));
  connect(fo_pos.y, R_pos.R) annotation(
    Line(points = {{-162, 90}, {-154, 90}, {-154, 104}, {-138, 104}, {-138, 94}}, color = {0, 0, 127}));
  connect(fo_neg.y, R_neg.R) annotation(
    Line(points = {{-172, 46}, {-168, 46}, {-168, 64}, {-148, 64}, {-148, 56}}, color = {0, 0, 127}));
  connect(R_pos.n, C_bus.p) annotation(
    Line(points = {{-128, 82}, {-102, 82}, {-102, 46}, {44, 46}}, color = {0, 0, 255}));
  connect(R_pre_sw.n, R_pre.p) annotation(
    Line(points = {{-128, -16}, {-92, -16}, {-92, 64}, {-54, 64}, {-54, 88}, {-16, 88}}, color = {0, 0, 255}));
  connect(R_pre.n, I_pre_sens.p) annotation(
    Line(points = {{4, 88}, {14, 88}, {14, 62}}, color = {0, 0, 255}));
  connect(I_pre_sens.n, C_bus.p) annotation(
    Line(points = {{34, 62}, {44, 62}, {44, 46}}, color = {0, 0, 255}));
  connect(stateGraph_BMS.K_pos_close, K_pos.u) annotation(
    Line(points = {{-230, 20}, {-218, 20}, {-218, 76}, {-204, 76}}, color = {255, 0, 255}));
  connect(stateGraph_BMS.K_neg_close, K_neg.u) annotation(
    Line(points = {{-232, 36}, {-210, 36}}, color = {255, 0, 255}));
  connect(stateGraph_BMS.K_pre_close, K_pre.u) annotation(
    Line(points = {{-232, 28}, {-222, 28}, {-222, 8}, {-210, 8}}, color = {255, 0, 255}));
  connect(bat.pin_p, R_pre_sw.p) annotation(
    Line(points = {{6, 38}, {4, 38}, {4, 52}, {-80, 52}, {-80, -50}, {-148, -50}, {-148, -16}}, color = {0, 0, 255}));
  connect(bat.pin_p, R_pos.p) annotation(
    Line(points = {{6, 38}, {4, 38}, {4, 68}, {-148, 68}, {-148, 82}}, color = {0, 0, 255}));
  connect(C_bus.n, R_neg.p) annotation(
    Line(points = {{64, 46}, {66, 46}, {66, 56}, {34, 56}, {34, 54}, {-112, 54}, {-112, 24}, {-158, 24}, {-158, 44}}, color = {0, 0, 255}));
  connect(R_neg.n, bat.pin_n) annotation(
    Line(points = {{-138, 44}, {-128, 44}, {-128, 38}, {-48, 38}}, color = {0, 0, 255}));
  connect(V_bus_sens.p, C_bus.p) annotation(
    Line(points = {{56, 78}, {56, 70}, {44, 70}, {44, 46}}, color = {0, 0, 255}));
  connect(V_bus_sens.n, C_bus.n) annotation(
    Line(points = {{76, 78}, {84, 78}, {84, 46}, {64, 46}}, color = {0, 0, 255}));
  connect(fo_pre.y, R_pre_sw.R) annotation(
    Line(points = {{-160, 6}, {-138, 6}, {-138, -4}}, color = {0, 0, 127}));
  connect(step.y, R_load.R) annotation(
    Line(points = {{-72, 86}, {-58, 86}, {-58, 102}, {120, 102}, {120, 44}}, color = {0, 0, 127}));
  connect(R_load.p, C_bus.p) annotation(
    Line(points = {{110, 32}, {44, 32}, {44, 46}}, color = {0, 0, 255}));
  connect(R_load.n, C_bus.n) annotation(
    Line(points = {{130, 32}, {132, 32}, {132, 60}, {90, 60}, {90, 40}, {64, 40}, {64, 46}}, color = {0, 0, 255}));
  connect(bMS_controller.T_meas, bat.T_meas) annotation(
    Line(points = {{-40, -82}, {-74, -82}, {-74, 20}, {6, 20}}, color = {0, 0, 127}));
  connect(bMS_controller.I_meas, bat.I_meas) annotation(
    Line(points = {{-40, -58}, {-70, -58}, {-70, 8}, {6, 8}}, color = {0, 0, 127}));
  connect(bMS_controller.V_meas, bat.V_meas) annotation(
    Line(points = {{-42, -36}, {-64, -36}, {-64, -4}, {6, -4}}, color = {0, 0, 127}));
  connect(stateGraph_BMS.hv_enable, hv_enable.y) annotation(
    Line(points = {{-274, 38}, {-292, 38}, {-292, -54}, {-270, -54}}, color = {255, 0, 255}));
  connect(bMS_controller.contactor_trip, stateGraph_BMS.fault_flag) annotation(
    Line(points = {{8, -84}, {32, -84}, {32, -106}, {-286, -106}, {-286, 30}, {-275, 30}}, color = {255, 0, 255}));
  connect(fault_reset.y, stateGraph_BMS.fault_reset) annotation(
    Line(points = {{-260, -78}, {-260, -72}, {-290, -72}, {-290, 24}, {-276, 24}}, color = {255, 0, 255}));
  connect(bMS_controller.soc_est, stateGraph_BMS.soc_est) annotation(
    Line(points = {{8, -34}, {46, -34}, {46, -114}, {-224, -114}, {-224, -36}, {-266, -36}, {-266, -6}}, color = {0, 0, 127}));
  connect(bat.V_meas, stateGraph_BMS.V_meas) annotation(
    Line(points = {{6, -4}, {66, -4}, {66, -128}, {-218, -128}, {-218, -32}, {-274, -32}, {-274, -6}}, color = {0, 0, 127}));
  connect(stateGraph_BMS.V_bus, V_bus_sens.v) annotation(
    Line(points = {{-258, -6}, {-258, -28}, {-210, -28}, {-210, -136}, {80, -136}, {80, 60}, {66, 60}, {66, 68}}, color = {0, 0, 127}));
  connect(I_pre_sens.i, stateGraph_BMS.I_pre) annotation(
    Line(points = {{24, 52}, {24, 38}, {14, 38}, {14, 52}, {-118, 52}, {-118, 14}, {-154, 14}, {-154, -22}, {-252, -22}, {-252, -6}}, color = {0, 0, 127}));
  connect(stateGraph_BMS.T_meas, bat.T_meas) annotation(
    Line(points = {{-244, -6}, {-244, -18}, {-198, -18}, {-198, -42}, {-106, -42}, {-106, 20}, {6, 20}}, color = {0, 0, 127}));
  connect(stateGraph_BMS.K_pos_close, bMS_controller.hv_active) annotation(
    Line(points = {{-230, 20}, {-184, 20}, {-184, -52}, {-96, -52}, {-96, -44}, {-54, -44}}, color = {255, 0, 255}));
  connect(stepCurrent.n, bat.pin_p) annotation(
    Line(points = {{-142, -86}, {-80, -86}, {-80, -102}, {92, -102}, {92, 16}, {32, 16}, {32, 38}, {6, 38}}, color = {0, 0, 255}));
  connect(stepCurrent.p, bat.pin_n) annotation(
    Line(points = {{-162, -86}, {-166, -86}, {-166, -64}, {-104, -64}, {-104, 38}, {-48, 38}}, color = {0, 0, 255}));
  annotation(
    uses(Modelica(version = "4.0.0")),
  Diagram(coordinateSystem(extent = {{-300, 100}, {140, -140}})),
  version = "");
end Test_bench;
