model Bat
  Modelica.Electrical.Analog.Sources.SignalVoltage v_ocv_src annotation(
    Placement(transformation(origin = {-30, 42}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Electrical.Analog.Basic.Resistor R0(R = 0.115, T_ref(displayUnit = "K"), useHeatPort = true)  annotation(
    Placement(transformation(origin = {6, 62}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.Resistor R1(R = 0.045, useHeatPort = true)  annotation(
    Placement(transformation(origin = {34, 82}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.Capacitor C1(C = 2200)  annotation(
    Placement(transformation(origin = {34, 48}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Electrical.Analog.Basic.Ground ground annotation(
    Placement(transformation(origin = {-30, 4}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Interfaces.PositivePin pin_p annotation(
    Placement(transformation(origin = {86, 64}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, 86}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Sensors.CurrentSensor currentSensor annotation(
    Placement(transformation(origin = {60, 64}, extent = {{-10, 10}, {10, -10}}, rotation = -90)));
  Modelica.Electrical.Analog.Interfaces.NegativePin pin_n annotation(
    Placement(transformation(origin = {-64, 16}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-86, 86}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor voltageSensor annotation(
    Placement(transformation(origin = {68, 14}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Interfaces.RealOutput I_meas annotation(
    Placement(transformation(origin = {84, -12}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, -12}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealOutput V_meas annotation(
    Placement(transformation(origin = {84, -40}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {86, -50}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor heatCapacitor(C = 185000)  annotation(
    Placement(transformation(origin = {-84, -14}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor thermalConductor(G = 42)  annotation(
    Placement(transformation(origin = {-84, -54}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temperatureSensor annotation(
    Placement(transformation(origin = {-26, -66}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.FixedTemperature fixedTemperature(T(displayUnit = "K") = 308.15)  annotation(
    Placement(transformation(origin = {-84, -82}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Blocks.Interfaces.RealOutput T_meas annotation(
    Placement(transformation(origin = {16, -66}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, 32}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Continuous.Integrator integrator(k = -1/(82.1*3600), y_start = 0.95, initType = Modelica.Blocks.Types.Init.InitialState)  annotation(
    Placement(transformation(origin = {-54, 80}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Tables.CombiTable1Ds ocv_table(table = {{0.00, 324.0}, {0.10, 367.2}, {0.15, 378.0}, {0.20, 383.4}, {0.40, 394.2}, {0.60, 405.0}, {0.80, 421.2}, {0.95, 442.8}, {1.00, 453.6}}, smoothness = Modelica.Blocks.Types.Smoothness.ContinuousDerivative, columns = {2})  annotation(
    Placement(transformation(origin = {-70, 44}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealOutput SOC annotation(
    Placement(transformation(origin = {84, -64}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, -84}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain(k = 100)  annotation(
    Placement(transformation(origin = {56, -84}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(R0.n, R1.p) annotation(
    Line(points = {{16, 62}, {18, 62}, {18, 82}, {24, 82}}, color = {0, 0, 255}));
  connect(R0.n, C1.p) annotation(
    Line(points = {{16, 62}, {20, 62}, {20, 48}, {44, 48}}, color = {0, 0, 255}));
  connect(v_ocv_src.n, ground.p) annotation(
    Line(points = {{-30, 32}, {-30, 14}}, color = {0, 0, 255}));
  connect(v_ocv_src.p, R0.p) annotation(
    Line(points = {{-30, 52}, {-30, 62}, {-4, 62}}, color = {0, 0, 255}));
  connect(ground.p, pin_n) annotation(
    Line(points = {{-30, 14}, {-50, 14}, {-50, 16}, {-64, 16}}, color = {0, 0, 255}));
  connect(R1.n, C1.p) annotation(
    Line(points = {{44, 82}, {44, 48}}, color = {0, 0, 255}));
  connect(currentSensor.p, R1.n) annotation(
    Line(points = {{60, 74}, {60, 82}, {44, 82}}, color = {0, 0, 255}));
  connect(currentSensor.n, pin_p) annotation(
    Line(points = {{60, 54}, {86, 54}, {86, 64}}, color = {0, 0, 255}));
  connect(pin_p, voltageSensor.p) annotation(
    Line(points = {{86, 64}, {86, 32}, {68, 32}, {68, 24}}, color = {0, 0, 255}));
  connect(pin_n, voltageSensor.n) annotation(
    Line(points = {{-64, 16}, {-64, -30}, {68, -30}, {68, 4}}, color = {0, 0, 255}));
  connect(currentSensor.i, I_meas) annotation(
    Line(points = {{72, 64}, {76, 64}, {76, 30}, {36, 30}, {36, -12}, {84, -12}}, color = {0, 0, 127}));
  connect(voltageSensor.v, V_meas) annotation(
    Line(points = {{58, 14}, {16, 14}, {16, -40}, {84, -40}}, color = {0, 0, 127}));
  connect(R0.heatPort, heatCapacitor.port) annotation(
    Line(points = {{6, 52}, {6, -32}, {-84, -32}, {-84, -24}}, color = {191, 0, 0}));
  connect(R1.heatPort, heatCapacitor.port) annotation(
    Line(points = {{34, 72}, {34, 64}, {28, 64}, {28, 20}, {-8, 20}, {-8, -38}, {-84, -38}, {-84, -24}}, color = {191, 0, 0}));
  connect(heatCapacitor.port, thermalConductor.port_a) annotation(
    Line(points = {{-84, -24}, {-94, -24}, {-94, -42}, {-84, -42}, {-84, -44}}, color = {191, 0, 0}));
  connect(thermalConductor.port_b, fixedTemperature.port) annotation(
    Line(points = {{-84, -64}, {-84, -72}}, color = {191, 0, 0}));
  connect(heatCapacitor.port, temperatureSensor.port) annotation(
    Line(points = {{-84, -24}, {-66, -24}, {-66, -66}, {-36, -66}}, color = {191, 0, 0}));
  connect(temperatureSensor.T, T_meas) annotation(
    Line(points = {{-14, -66}, {16, -66}}, color = {0, 0, 127}));
  connect(integrator.y, ocv_table.u) annotation(
    Line(points = {{-42, 80}, {-34, 80}, {-34, 60}, {-96, 60}, {-96, 44}, {-82, 44}}, color = {0, 0, 127}));
  connect(integrator.u, I_meas) annotation(
    Line(points = {{-66, 80}, {-96, 80}, {-96, 94}, {96, 94}, {96, -12}, {84, -12}}, color = {0, 0, 127}));
  connect(ocv_table.y[1], v_ocv_src.v) annotation(
    Line(points = {{-58, 44}, {-46, 44}, {-46, -8}, {-4, -8}, {-4, 42}, {-18, 42}}, color = {0, 0, 127}));
  connect(integrator.y, gain.u) annotation(
    Line(points = {{-42, 80}, {-10, 80}, {-10, -84}, {44, -84}}, color = {0, 0, 127}));
  connect(gain.y, SOC) annotation(
    Line(points = {{68, -84}, {68, -64}, {84, -64}}, color = {0, 0, 127}));
  annotation(
    uses(Modelica(version = "4.0.0")));
end Bat;
