void MAIN()
{
    vec3 srgb = clamp(texture(albedo, UV0).rgb, 0.0, 1.0);
    float luminance = dot(srgb, vec3(0.2126, 0.7152, 0.0722));
    srgb = mix(vec3(luminance), srgb, colorSaturation);
    srgb = (srgb - vec3(0.5)) * colorContrast + vec3(0.5) + brightnessLift;
    srgb = clamp(srgb, 0.0, 1.0);
    BASE_COLOR = vec4(pow(srgb, vec3(2.15)) * grade, 1.0);
    float facing = clamp(dot(normalize(NORMAL), VIEW_VECTOR), 0.0, 1.0);
    float rim = pow(1.0 - facing, rimPower) * rimAmount;
    EMISSIVE_COLOR = BASE_COLOR.rgb * (vec3(emissiveFloor) + rim * rimColor);
    METALNESS = 0.0;
    ROUGHNESS = roughnessValue;
}

void DIRECTIONAL_LIGHT()
{
    float normalLight = dot(normalize(NORMAL), TO_LIGHT_DIR);
    float toon = smoothstep(0.05, 0.55, normalLight);
    vec3 ramp = texture(toonRamp, vec2(0.5, clamp(1.0 - toon, 0.03, 0.97))).rgb;
    vec3 linearRamp = pow(ramp, vec3(2.15));
    DIFFUSE += BASE_COLOR.rgb * linearRamp * mix(shadowFloor, 0.95, toon)
        * LIGHT_COLOR * SHADOW_CONTRIB;
}

void SPECULAR_LIGHT()
{
    float highlight = pow(max(dot(normalize(NORMAL),
                                  normalize(VIEW_VECTOR + TO_LIGHT_DIR)), 0.0), specularPower);
    SPECULAR += highlight * specularAmount * specularColor * LIGHT_COLOR * SHADOW_CONTRIB;
}
