vec3 linearize(vec3 color)
{
    return pow(clamp(color, 0.0, 1.0), vec3(2.15));
}

void MAIN()
{
    vec3 srgb = clamp(texture(albedo, UV0).rgb, 0.0, 1.0);
    float luminance = dot(srgb, vec3(0.2126, 0.7152, 0.0722));
    srgb = mix(vec3(luminance), srgb, colorSaturation);
    srgb = (srgb - vec3(0.5)) * colorContrast + vec3(0.5) + brightnessLift;
    srgb = clamp(srgb, 0.0, 1.0);
    vec3 graded = linearize(srgb) * grade;

    // MMD "+" materials draw transparent highlight strokes over the base
    // material. Fold them into the albedo so the mesh is still drawn once.
    float detailAlpha = 0.0;
    if (detailStrength > 0.0001) {
        vec4 detail = texture(detailMap, UV0);
        detailAlpha = clamp(detail.a * detailStrength, 0.0, 1.0);
        graded = mix(graded, linearize(detail.rgb) * grade * detailGrade, detailAlpha);
    }

    // PMX sphere maps are view-space matcaps. Multiply maps shape the base
    // shade, additive maps carry the glossy reflection of hair and metal.
    vec3 sphereGlow = vec3(0.0);
    if (sphereStrength > 0.0001) {
        vec3 viewNormal = normalize((VIEW_MATRIX * vec4(normalize(NORMAL), 0.0)).xyz);
        vec2 sphereUv = clamp(vec2(viewNormal.x, -viewNormal.y) * 0.5 + 0.5, 0.002, 0.998);
        vec3 sphereColor = texture(sphereMap, sphereUv).rgb;
        float mask = detailStrength > 0.0001 ? detailAlpha : 1.0;
        float strength = sphereStrength * mask;
        if (sphereMode < 1.5) {
            graded *= mix(vec3(1.0), linearize(sphereColor), strength);
        } else {
            sphereGlow = linearize(sphereColor) * strength;
        }
    }

    BASE_COLOR = vec4(graded, 1.0);
    float facing = clamp(dot(normalize(NORMAL), VIEW_VECTOR), 0.0, 1.0);
    float rim = pow(1.0 - facing, rimPower) * rimAmount;
    EMISSIVE_COLOR = graded * (vec3(emissiveFloor) + rim * rimColor) + sphereGlow;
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
