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
    for k = 1:length(time)-20
        if all(within_threshold(k:min(k+20, length(time))))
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
        steady_state = reference(end);
        if max_response > steady_state
            overshoot = (max_response - steady_state) / abs(steady_state) * 100;
        else
            overshoot = 0;
        end
    else
        overshoot = 0;
    end
end