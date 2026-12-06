model StateGraph_BMS
  Modelica.StateGraph.InitialStep STANDBY(nOut = 1, nIn = 3)  annotation(
    Placement(transformation(origin = {-212, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_start(condition = hv_enable and not fault_flag and (soc_est > 0.10))  annotation(
    Placement(transformation(origin = {-188, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_pre_done(condition = V_bus >= 0.95*V_meas and I_pre <= 0.05 and not fault_flag)  annotation(
    Placement(transformation(origin = {-138, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_derate(condition = soc_est <= 0.15 or T_meas >= 323.15)  annotation(
    Placement(transformation(origin = {-78, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_recover(condition = soc_est > 0.16 and T_meas < 321.15)  annotation(
    Placement(transformation(origin = {-16, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_stop_run(condition = not hv_enable or soc_est <= 0.10)  annotation(
    Placement(transformation(origin = {30, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_stop_derate(condition = not hv_enable or soc_est <= 0.10)  annotation(
    Placement(transformation(origin = {66, 24}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_fault_pre_run_derate(condition = or_pre_fault.y)  annotation(
    Placement(transformation(origin = {-56, -30}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_reset(condition = fault_reset and not hv_enable and not fault_flag)  annotation(
    Placement(transformation(origin = {18, -30}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.BooleanInput hv_enable annotation(
    Placement(transformation(origin = {-305, 75}, extent = {{-11, -11}, {11, 11}}), iconTransformation(origin = {-88, 88}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.BooleanInput fault_flag annotation(
    Placement(transformation(origin = {-305, 49}, extent = {{-13, -13}, {13, 13}}), iconTransformation(origin = {-88, 60}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.BooleanInput fault_reset annotation(
    Placement(transformation(origin = {-304, 24}, extent = {{-12, -12}, {12, 12}}), iconTransformation(origin = {-89, 33}, extent = {{-9, -9}, {9, 9}})));
  Modelica.Blocks.Interfaces.RealInput soc_est annotation(
    Placement(transformation(origin = {-304, 0}, extent = {{-14, -14}, {14, 14}}), iconTransformation(origin = {-53, -87}, extent = {{-11, -11}, {11, 11}}, rotation = 90)));
  Modelica.Blocks.Interfaces.RealInput V_meas annotation(
    Placement(transformation(origin = {-305, -25}, extent = {{-15, -15}, {15, 15}}), iconTransformation(origin = {-85, -87}, extent = {{-11, -11}, {11, 11}}, rotation = 90)));
  Modelica.Blocks.Interfaces.RealInput V_bus annotation(
    Placement(transformation(origin = {-305, -51}, extent = {{-15, -15}, {15, 15}}), iconTransformation(origin = {-23, -87}, extent = {{-11, -11}, {11, 11}}, rotation = 90)));
  Modelica.Blocks.Interfaces.RealInput I_pre annotation(
    Placement(transformation(origin = {-302, -76}, extent = {{-14, -14}, {14, 14}}), iconTransformation(origin = {5, -87}, extent = {{-11, -11}, {11, 11}}, rotation = 90)));
  Modelica.Blocks.Interfaces.RealInput T_meas annotation(
    Placement(transformation(origin = {-303, -111}, extent = {{-15, -15}, {15, 15}}), iconTransformation(origin = {33, -87}, extent = {{-11, -11}, {11, 11}}, rotation = 90)));
  Modelica.Blocks.Interfaces.BooleanOutput K_neg_close annotation(
    Placement(transformation(origin = {-124, -54}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {86, 82}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.BooleanOutput K_pre_close annotation(
    Placement(transformation(origin = {144, 42}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {86, 52}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.BooleanOutput K_pos_close annotation(
    Placement(transformation(origin = {146, 14}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {88, 22}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.BooleanOutput derate_active annotation(
    Placement(transformation(origin = {142, -4}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {88, -6}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal PRECHARGE(nIn = 1, nOut = 3)  annotation(
    Placement(transformation(origin = {-166, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal DISCHARGE_RUN(nIn = 2, nOut = 3)  annotation(
    Placement(transformation(origin = {-108, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal LOW_SOC_DERATE(nIn = 1, nOut = 3)  annotation(
    Placement(transformation(origin = {-48, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Logical.Or or_pos annotation(
    Placement(transformation(origin = {-192, 4}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Logical.Or or_neg annotation(
    Placement(transformation(origin = {-184, -36}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal FAULT_LATCHED(nOut = 1, nIn = 4)  annotation(
    Placement(transformation(origin = {-18, -30}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_fault_run(condition = fault_flag)  annotation(
    Placement(transformation(origin = {-119, -11}, extent = {{-5, -5}, {5, 5}})));
  Modelica.StateGraph.Transition T_fault_derate(condition = fault_flag)  annotation(
    Placement(transformation(origin = {-121, 11}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Interfaces.BooleanOutput fault_latched annotation(
    Placement(transformation(origin = {138, -28}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {88, -34}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_pre_timeout(condition = or_pre_fault.y)  annotation(
    Placement(transformation(origin = {-84, -52}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.MathBoolean.OnDelay onDelay(delayTime = 2)  annotation(
    Placement(transformation(origin = {-156, -80}, extent = {{-10, -10}, {10, 10}})));
  inner Modelica.StateGraph.StateGraphRoot stateGraphRoot annotation(
    Placement(transformation(origin = {310, -172}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Logical.Or or_pre_fault annotation(
    Placement(transformation(origin = {-106, -106}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(STANDBY.outPort[1], T_start.inPort) annotation(
    Line(points = {{-202, 54}, {-192, 54}}));
  connect(STANDBY.inPort[1], T_stop_run.outPort) annotation(
    Line(points = {{-222, 54}, {-238, 54}, {-238, 90}, {46, 90}, {46, 54}, {32, 54}}));
  connect(T_stop_derate.outPort, STANDBY.inPort[2]) annotation(
    Line(points = {{68, 24}, {84, 24}, {84, 96}, {-254, 96}, {-254, 54}, {-222, 54}}));
  connect(T_reset.outPort, STANDBY.inPort[3]) annotation(
    Line(points = {{20, -30}, {46, -30}, {46, -72}, {-248, -72}, {-248, 54}, {-222, 54}}));
  connect(T_start.outPort, PRECHARGE.inPort[1]) annotation(
    Line(points = {{-186, 54}, {-176, 54}}));
  connect(PRECHARGE.outPort[1], T_pre_done.inPort) annotation(
    Line(points = {{-156, 54}, {-142, 54}}));
  connect(T_pre_done.outPort, DISCHARGE_RUN.inPort[1]) annotation(
    Line(points = {{-136, 54}, {-118, 54}}));
  connect(DISCHARGE_RUN.outPort[1], T_derate.inPort) annotation(
    Line(points = {{-98, 54}, {-82, 54}}));
  connect(T_derate.outPort, LOW_SOC_DERATE.inPort[1]) annotation(
    Line(points = {{-76, 54}, {-58, 54}}));
  connect(LOW_SOC_DERATE.outPort[1], T_recover.inPort) annotation(
    Line(points = {{-38, 54}, {-20, 54}}));
  connect(FAULT_LATCHED.outPort[1], T_reset.inPort) annotation(
    Line(points = {{-8, -30}, {14, -30}}));
  connect(T_fault_pre_run_derate.outPort, FAULT_LATCHED.inPort[1]) annotation(
    Line(points = {{-54.5, -30}, {-28, -30}}));
  connect(T_recover.outPort, DISCHARGE_RUN.inPort[2]) annotation(
    Line(points = {{-14, 54}, {2, 54}, {2, 80}, {-128, 80}, {-128, 54}, {-118, 54}}));
  connect(DISCHARGE_RUN.outPort[2], T_stop_run.inPort) annotation(
    Line(points = {{-98, 54}, {-92, 54}, {-92, 24}, {14, 24}, {14, 54}, {26, 54}}));
  connect(LOW_SOC_DERATE.outPort[2], T_stop_derate.inPort) annotation(
    Line(points = {{-38, 54}, {-28, 54}, {-28, 24}, {62, 24}}));
  connect(PRECHARGE.outPort[2], T_fault_pre_run_derate.inPort) annotation(
    Line(points = {{-156, 54}, {-144, 54}, {-144, -30}, {-60, -30}}));
  connect(LOW_SOC_DERATE.active, derate_active) annotation(
    Line(points = {{-48, 44}, {-46, 44}, {-46, -4}, {142, -4}}, color = {255, 0, 255}));
  connect(PRECHARGE.active, K_pre_close) annotation(
    Line(points = {{-166, 44}, {-166, 2}, {102, 2}, {102, 42}, {144, 42}}, color = {255, 0, 255}));
  connect(DISCHARGE_RUN.active, or_pos.u1) annotation(
    Line(points = {{-108, 44}, {-108, 28}, {-230, 28}, {-230, 4}, {-204, 4}}, color = {255, 0, 255}));
  connect(LOW_SOC_DERATE.active, or_pos.u2) annotation(
    Line(points = {{-48, 44}, {-48, 22}, {-238, 22}, {-238, -4}, {-204, -4}}, color = {255, 0, 255}));
  connect(or_pos.y, K_pos_close) annotation(
    Line(points = {{-180, 4}, {118, 4}, {118, 14}, {146, 14}}, color = {255, 0, 255}));
  connect(PRECHARGE.active, or_neg.u1) annotation(
    Line(points = {{-166, 44}, {-166, -14}, {-224, -14}, {-224, -36}, {-196, -36}}, color = {255, 0, 255}));
  connect(or_pos.y, or_neg.u2) annotation(
    Line(points = {{-180, 4}, {-162, 4}, {-162, -18}, {-236, -18}, {-236, -44}, {-196, -44}}, color = {255, 0, 255}));
  connect(DISCHARGE_RUN.outPort[3], T_fault_run.inPort) annotation(
    Line(points = {{-98, 54}, {-86, 54}, {-86, 32}, {-138, 32}, {-138, -11}, {-121, -11}}));
  connect(T_fault_run.outPort, FAULT_LATCHED.inPort[2]) annotation(
    Line(points = {{-118, -10}, {-36, -10}, {-36, -30}, {-28, -30}}));
  connect(LOW_SOC_DERATE.outPort[3], T_fault_derate.inPort) annotation(
    Line(points = {{-38, 54}, {-28, 54}, {-28, 34}, {-142, 34}, {-142, 11}, {-124, 11}}));
  connect(T_fault_derate.outPort, FAULT_LATCHED.inPort[3]) annotation(
    Line(points = {{-120, 12}, {-36, 12}, {-36, -30}, {-28, -30}}));
  connect(or_neg.y, K_neg_close) annotation(
    Line(points = {{-172, -36}, {-164, -36}, {-164, -54}, {-124, -54}}, color = {255, 0, 255}));
  connect(FAULT_LATCHED.active, fault_latched) annotation(
    Line(points = {{-18, -40}, {-18, -64}, {78, -64}, {78, -28}, {138, -28}}, color = {255, 0, 255}));
  connect(PRECHARGE.outPort[3], T_pre_timeout.inPort) annotation(
    Line(points = {{-156, 54}, {-150, 54}, {-150, -66}, {-106, -66}, {-106, -52}, {-88, -52}}));
  connect(T_pre_timeout.outPort, FAULT_LATCHED.inPort[4]) annotation(
    Line(points = {{-82, -52}, {-42, -52}, {-42, -30}, {-28, -30}}));
  connect(PRECHARGE.active, onDelay.u) annotation(
    Line(points = {{-166, 44}, {-156, 44}, {-156, -56}, {-224, -56}, {-224, -80}, {-170, -80}}, color = {255, 0, 255}));
  connect(onDelay.y, or_pre_fault.u1) annotation(
    Line(points = {{-144, -80}, {-134, -80}, {-134, -106}, {-118, -106}}, color = {255, 0, 255}));
  connect(fault_flag, or_pre_fault.u2) annotation(
    Line(points = {{-304, 50}, {-270, 50}, {-270, -124}, {-190, -124}, {-190, -118}, {-136, -118}, {-136, -114}, {-118, -114}}, color = {255, 0, 255}));
  annotation(
    uses(Modelica(version = "4.0.0")));
end StateGraph_BMS;
