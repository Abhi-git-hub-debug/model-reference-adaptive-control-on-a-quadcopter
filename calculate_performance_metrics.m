function metrics = calculate_performance_metrics(time, phi, ref, torque, error)
    % Calculate comprehensive performance metrics for PID controller
    
    metrics = struct();
    
    % Timing metrics
    metrics.rise_time = calculate_rise_time(time, phi, ref);
    metrics.settling_time = calculate_settling_time(time, phi, ref);
    metrics.peak_time = calculate_peak_time(time, phi, ref);
    
    % Error metrics
    metrics.overshoot = calculate_overshoot(phi, ref);
    metrics.steady_state_error = mean(error(end-min(100,length(error)-1):end));
    metrics.max_error = max(abs(error));
    metrics.rmse = sqrt(mean(error.^2));
    metrics.iae = trapz(time, abs(error));  % Integral Absolute Error
    metrics.ise = trapz(time, error.^2);    % Integral Squared Error
    metrics.itae = trapz(time, time .* abs(error)); % ITAE
    
    % Control effort metrics
    metrics.max_torque = max(abs(torque));
    metrics.control_effort = trapz(time, torque.^2);
    metrics.control_variation = sum(abs(diff(torque)));
    
    % Note: Removed stability margin functions as they require frequency domain data
    % metrics.phase_margin = estimate_phase_margin(time, torque, error);
    % metrics.gain_margin = estimate_gain_margin(time, torque, error);
end




function rise_time = calculate_rise_time(time, response, reference)

    % Calculate 10-90% rise time
    steady_state = reference(end);
    
    if steady_state == 0
        rise_time = NaN;
        return;
    end
    
    ten_percent = 0.1 * steady_state;
    ninety_percent = 0.9 * steady_state;
    
    idx_10 = find(response >= ten_percent, 1, 'first');
    idx_90 = find(response >= ninety_percent, 1, 'first');
    
    if isempty(idx_10) || isempty(idx_90)
        rise_time = NaN;
    else
        rise_time = time(idx_90) - time(idx_10);
    end
end


function settling_time = calculate_settling_time(time, response, reference)
    % Calculate 2% settling time
    error = reference - response;
    settling_threshold = 0.02 * max(abs(reference));
    
    % Find when error enters and stays within threshold
    within_threshold = abs(error) <= settling_threshold;
    settle_index = [];
    for k = 1:length(time)-150
        if all(within_threshold(k:min(k+150, length(time))))
            settle_index = k;
            break;
        end
    end
    
    if isempty(settle_index)
        settling_time = NaN;
    else
        settling_time = time(settle_index);
    end
end


function peak_time = calculate_peak_time(time, response, reference)
    % Calculate time to first peak
    if isempty(response)
        peak_time = NaN;
        return;
    end
    
    [~, peak_idx] = max(abs(response));
    peak_time = time(peak_idx);
end

function overshoot = calculate_overshoot(response, reference)
    % Calculate percentage overshoot
    if max(reference) > 0
        max_response = max(response);
        steady_state = max(reference);
        if max_response > steady_state
            overshoot = ((max_response - steady_state) / abs(steady_state)) * 100;
        else
            overshoot = 0;
        end
    else
        overshoot = 0;
    end
end



