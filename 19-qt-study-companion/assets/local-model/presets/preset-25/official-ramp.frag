void MAIN()
{
    vec3 srgb = texture(albedo, UV0).rgb;
    float warmPigment = smoothstep(0.025, 0.085, srgb.r - max(srgb.g, srgb.b))
        * smoothstep(0.53, 0.76, dot(srgb, vec3(0.299, 0.587, 0.114)));
    vec3 skinGrade = vec3(1.08, 1.0, 0.94);
    srgb = mix(srgb, srgb * skinGrade, warmth * warmPigment);
    BASE_COLOR = vec4(pow(srgb, vec3(2.15)) * grade, 1.0);
    float facing = clamp(dot(normalize(NORMAL), VIEW_VECTOR), 0.0, 1.0);
    EMISSIVE_COLOR = BASE_COLOR.rgb
        * (vec3(0.07) + pow(1.0 - facing, 3.0) * rimAmount * vec3(0.55, 0.8, 1.0));
    METALNESS = 0.0;
    ROUGHNESS = 0.65;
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
                                  normalize(VIEW_VECTOR + TO_LIGHT_DIR)), 0.0), 27.0);
    SPECULAR += highlight * specularAmount * LIGHT_COLOR * SHADOW_CONTRIB;
}
