function plot_performance_with_metrics(time, phi, ref, torque, error, metrics)
    % Plot performance results with metrics annotations
    
    figure('Position', [100, 100, 1200, 800]);
    
    % Plot 1: System Response
    subplot(2, 2, 1);
    plot(time, ref, 'k--', 'LineWidth', 2, 'DisplayName', 'Reference');
    hold on;
    plot(time, phi, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Actual');
    title('System Response');
    xlabel('Time [s]');
    ylabel('Roll Angle [rad]');
    legend('show', 'Location', 'best');
    grid on;
    
    % Add performance annotations
    text(0.02, 0.95, sprintf('Rise Time: %.3f s', metrics.rise_time), ...
         'Units', 'normalized', 'BackgroundColor', 'white', 'FontSize', 10);
    text(0.02, 0.85, sprintf('Settling Time: %.3f s', metrics.settling_time), ...
         'Units', 'normalized', 'BackgroundColor', 'white', 'FontSize', 10);
    text(0.02, 0.75, sprintf('Overshoot: %.2f%%', metrics.overshoot), ...
         'Units', 'normalized', 'BackgroundColor', 'white', 'FontSize', 10);
    
    % Plot 2: Tracking Error
    subplot(2, 2, 2);
    plot(time, error, 'r-', 'LineWidth', 1.5);
    title('Tracking Error');
    xlabel('Time [s]');
    ylabel('Error [rad]');
    grid on;
    
    % Add error metrics
    text(0.02, 0.95, sprintf('Max Error: %.4f rad', metrics.max_error), ...
         'Units', 'normalized', 'BackgroundColor', 'white', 'FontSize', 10);
    text(0.02, 0.85, sprintf('RMSE: %.4f rad', metrics.rmse), ...
         'Units', 'normalized', 'BackgroundColor', 'white', 'FontSize', 10);
    text(0.02, 0.75, sprintf('Steady-state: %.4f rad', metrics.steady_state_error), ...
         'Units', 'normalized', 'BackgroundColor', 'white', 'FontSize', 10);
    
    % Plot 3: Control Torque
    subplot(2, 2, 3);
    plot(time, torque, 'g-', 'LineWidth', 1.5);
    title('Control Torque');
    xlabel('Time [s]');
    ylabel('Torque [N·m]');
    grid on;
    
    % Add control metrics
    text(0.02, 0.95, sprintf('Max Torque: %.3f N·m', metrics.max_torque), ...
         'Units', 'normalized', 'BackgroundColor', 'white', 'FontSize', 10);
    text(0.02, 0.85, sprintf('Control Effort: %.3f', metrics.control_effort), ...
         'Units', 'normalized', 'BackgroundColor', 'white', 'FontSize', 10);
    
    % Plot 4: Performance Summary
    subplot(2, 2, 4);
    metric_names = {'IAE', 'ISE', 'ITAE'};
    metric_values = [metrics.iae, metrics.ise, metrics.itae];
    
    bar(metric_values);
    set(gca, 'XTickLabel', metric_names);
    ylabel('Metric Value');
    title('Integral Performance Indices');
    grid on;
    
    % Add value labels
    for i = 1:length(metric_values)
        text(i, metric_values(i), sprintf('%.3f', metric_values(i)), ...
             'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom');
    end
    
    sgtitle('PID Controller Performance Analysis', 'FontSize', 14, 'FontWeight', 'bold');
end