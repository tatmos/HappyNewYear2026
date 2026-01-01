// HappyNewYear2026 文字乱舞シェーダー
// ShaderToy用フラグメントシェーダー（5x5ピクセルボックス表現）

// 5x5ピクセルボックスで文字を描画
float drawChar5x5(int charIdx, vec2 uv) {
    // uvを5x5グリッド座標に変換（0.0-1.0の範囲を5x5グリッドにマッピング）
    ivec2 grid = ivec2(floor(uv * vec2(5.0, 5.0)));
    
    // グリッド範囲をチェック
    if (grid.x < 0 || grid.x >= 5 || grid.y < 0 || grid.y >= 5) return 0.0;
    
    int x = grid.x; // 0-4
    int y = 4 - grid.y; // Y軸を反転（0が下、4が上になるように）
    float pixel = 0.0;
    
    // 各文字の5x5パターンを定義
    // グリッドレイアウト:
    // y=0 (上)
    // y=1
    // y=2 (中央)
    // y=3
    // y=4 (下)
    // x=0(左) x=1 x=2(中央) x=3 x=4(右)
    
    if (charIdx == 0) { // H
        // #   #  行0
        // #   #  行1
        // #####  行2
        // #   #  行3
        // #   #  行4
        pixel = (x == 0 || x == 4) ? 1.0 : (y == 2 ? 1.0 : 0.0);
    } else if (charIdx == 1 || charIdx == 10) { // A
        //  ###   行0
        // #   #  行1
        // #####  行2
        // #   #  行3
        // #   #  行4
        if (y == 0) pixel = (x >= 1 && x <= 3) ? 1.0 : 0.0;
        else if (y == 2) pixel = 1.0;
        else pixel = (x == 0 || x == 4) ? 1.0 : 0.0;
    } else if (charIdx == 2 || charIdx == 3) { // P
        // ####  行0
        // #   #  行1
        // ####  行2
        // #     行3
        // #     行4
        if (y == 0 || y == 2) pixel = (x <= 3) ? 1.0 : 0.0;
        else if (y == 1) pixel = (x == 0 || x == 4) ? 1.0 : 0.0;
        else pixel = (x == 0) ? 1.0 : 0.0;
    } else if (charIdx == 4) { // Y
        // #   #  行0
        //  # #   行1
        //   #    行2
        //   #    行3
        //   #    行4
        if (y == 0) pixel = (x == 0 || x == 4) ? 1.0 : 0.0;
        else if (y == 1) pixel = (x == 1 || x == 3) ? 1.0 : 0.0;
        else pixel = (x == 2) ? 1.0 : 0.0;
    } else if (charIdx == 5) { // N
        // #   #  行0
        // ##  #  行1
        // # # #  行2
        // #  ##  行3
        // #   #  行4
        if (y == 0 || y == 4) pixel = (x == 0 || x == 4) ? 1.0 : 0.0;
        else if (y == 1) pixel = (x <= 1 || x == 4) ? 1.0 : 0.0;
        else if (y == 2) pixel = (x == 0 || x == 2 || x == 4) ? 1.0 : 0.0;
        else pixel = (x == 0 || x >= 3) ? 1.0 : 0.0;
    } else if (charIdx == 6 || charIdx == 9) { // E
        // #####  行0
        // #     行1
        // ####  行2
        // #     行3
        // #####  行4
        if (y == 0 || y == 4) pixel = 1.0;
        else if (y == 2) pixel = (x <= 3) ? 1.0 : 0.0;
        else pixel = (x == 0) ? 1.0 : 0.0;
    } else if (charIdx == 7) { // W
        // #   #  行0
        // #   #  行1
        // #   #  行2
        // # # #  行3
        //  # #   行4
        if (y <= 2) pixel = (x == 0 || x == 4) ? 1.0 : 0.0;
        else if (y == 3) pixel = (x == 0 || x == 2 || x == 4) ? 1.0 : 0.0;
        else pixel = (x == 1 || x == 3) ? 1.0 : 0.0;
    } else if (charIdx == 8) { // Y
        // #   #  行0
        //  # #   行1
        //   #    行2
        //   #    行3
        //   #    行4
        if (y == 0) pixel = (x == 0 || x == 4) ? 1.0 : 0.0;
        else if (y == 1) pixel = (x == 1 || x == 3) ? 1.0 : 0.0;
        else pixel = (x == 2) ? 1.0 : 0.0;
    } else if (charIdx == 11) { // R
        // ####  行0
        // #   #  行1
        // ####  行2
        // #  #  行3
        // #   #  行4
        if (y == 0 || y == 2) pixel = (x <= 3) ? 1.0 : 0.0;
        else if (y == 1 || y == 4) pixel = (x == 0 || x == 4) ? 1.0 : 0.0;
        else pixel = (x == 0 || (x >= 2 && x <= 3)) ? 1.0 : 0.0;
    } else if (charIdx == 12 || charIdx == 14) { // 2
        //  ###   行0
        //     #  行1
        //  ###   行2
        // #      行3
        // #####  行4
        if (y == 0) pixel = (x >= 1 && x <= 3) ? 1.0 : 0.0;
        else if (y == 4) pixel = 1.0;
        else if (y == 1) pixel = (x == 4) ? 1.0 : 0.0;
        else if (y == 2) pixel = (x >= 1 && x <= 3) ? 1.0 : 0.0;
        else pixel = (x == 0) ? 1.0 : 0.0;
    } else if (charIdx == 13) { // 0
        //  ###   行0
        // #   #  行1
        // #   #  行2
        // #   #  行3
        //  ###   行4
        if (y == 0 || y == 4) pixel = (x >= 1 && x <= 3) ? 1.0 : 0.0;
        else pixel = (x == 0 || x == 4) ? 1.0 : 0.0;
    } else if (charIdx == 15) { // 6
        //  ###   行0
        // #      行1
        // ####  行2
        // #   #  行3
        //  ###   行4
        if (y == 0 || y == 4) pixel = (x >= 1 && x <= 3) ? 1.0 : 0.0;
        else if (y == 1) pixel = (x == 0) ? 1.0 : 0.0;
        else if (y == 2) pixel = (x <= 3) ? 1.0 : 0.0;
        else pixel = (x == 0 || x == 4) ? 1.0 : 0.0;
    }
    
    return pixel;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    vec3 col = vec3(0.0);
    
    // 文字列 "HAPPYNEWYEAR2026" (16文字)
    int numChars = 16;
    float baseCharSize = 0.15;
    float baseSpacing = 0.20;
    
    // 背景
    vec3 bg = vec3(0.01, 0.01, 0.05);
    float bgPattern = sin(uv.x * 2.0 + iTime * 0.5) * sin(uv.y * 2.0 + iTime * 0.3) * 0.015;
    bg += bgPattern;
    col = bg;
    
    // アニメーションモードの切り替え（各モード10秒、切り替わり2秒、5モード）
    float modeDuration = 10.0;
    float transitionDuration = 2.0;
    float segmentDuration = modeDuration + transitionDuration;
    float fullCycle = segmentDuration * 5.0; // 全周期（5モード分）
    float cycleTime = mod(iTime, fullCycle);
    
    // モード判定（0: 乱舞, 1: スライド, 2: トンネル, 3: タイプライター, 4: Ray Marching Repetition）
    int currentMode = 0;
    float modeProgress = 0.0; // 現在のモード内での進行度（0.0-1.0）
    float transitionProgress = 1.0; // 切り替わり補間（0.0-1.0）
    
    if (cycleTime < modeDuration) {
        // モード0: 乱舞（0 - modeDuration）
        currentMode = 0;
        modeProgress = cycleTime / modeDuration;
        transitionProgress = 1.0; // 乱舞100%
    } else if (cycleTime < segmentDuration) {
        // 切り替わり0→1: 乱舞→スライド
        currentMode = 1;
        float t = (cycleTime - modeDuration) / transitionDuration;
        transitionProgress = 1.0 - smoothstep(0.0, 1.0, t); // 1.0→0.0（乱舞→スライド）
        modeProgress = 0.0;
    } else if (cycleTime < segmentDuration + modeDuration) {
        // モード1: スライド
        currentMode = 1;
        modeProgress = (cycleTime - segmentDuration) / modeDuration;
        transitionProgress = 0.0; // スライド100%
    } else if (cycleTime < segmentDuration * 2.0) {
        // 切り替わり1→2: スライド→トンネル
        currentMode = 2;
        float t = (cycleTime - (segmentDuration + modeDuration)) / transitionDuration;
        transitionProgress = 1.0 - smoothstep(0.0, 1.0, t); // 1.0→0.0（スライド→トンネル）
        modeProgress = 0.0;
    } else if (cycleTime < segmentDuration * 2.0 + modeDuration) {
        // モード2: トンネル
        currentMode = 2;
        modeProgress = (cycleTime - segmentDuration * 2.0) / modeDuration;
        transitionProgress = 0.0; // トンネル100%
    } else if (cycleTime < segmentDuration * 3.0) {
        // 切り替わり2→3: トンネル→タイプライター
        currentMode = 3;
        float t = (cycleTime - (segmentDuration * 2.0 + modeDuration)) / transitionDuration;
        transitionProgress = 1.0 - smoothstep(0.0, 1.0, t); // 1.0→0.0（トンネル→タイプライター）
        modeProgress = 0.0;
    } else if (cycleTime < segmentDuration * 3.0 + modeDuration) {
        // モード3: タイプライター
        currentMode = 3;
        modeProgress = (cycleTime - segmentDuration * 3.0) / modeDuration;
        transitionProgress = 0.0;
    } else {
        // 切り替わり3→0: タイプライター→乱舞
        currentMode = 0;
        float t = (cycleTime - (segmentDuration * 3.0 + modeDuration)) / transitionDuration;
        transitionProgress = 1.0 - smoothstep(0.0, 1.0, t); // 1.0→0.0（タイプライター→乱舞）
        modeProgress = 1.0;
    }
    
    float slideModeTime = (currentMode == 1) ? modeProgress * modeDuration : 0.0;
    float tunnelModeTime = (currentMode == 2) ? modeProgress * modeDuration : 0.0;
    float typewriterModeTime = (currentMode == 3) ? modeProgress * modeDuration : 0.0;
    
    // 各文字を描画
    for (int i = 0; i < 16; i++) {
        if (i >= numChars) break;
        
        float idx = float(i);
        float t = iTime;
        
        // モード1: 乱舞アニメーション
        vec2 chaosPos = vec2(0.0);
        float chaosRotation = 0.0;
        float chaosScale = 1.0;
        {
            float chaosT = t * 0.7;
            float phase = idx * 0.5;
            
            float offsetX = sin(chaosT * 0.9 + phase) * 1.5 + 
                           cos(chaosT * 1.3 + phase * 1.4) * 0.8 +
                           sin(chaosT * 2.1 + phase * 0.7) * 0.3;
            float offsetY = cos(chaosT * 1.0 + phase * 0.9) * 1.2 + 
                           sin(chaosT * 1.5 + phase * 1.2) * 0.7 +
                           cos(chaosT * 2.3 + phase * 0.6) * 0.4;
            
            float baseX = (idx - float(numChars - 1) * 0.5) * baseSpacing * 0.4;
            chaosPos = vec2(baseX + offsetX, offsetY);
            chaosRotation = sin(chaosT * 0.8 + phase) * 1.5 + 
                           cos(chaosT * 1.2 + phase * 1.1) * 0.5;
            chaosScale = 1.0 + sin(chaosT * 1.1 + phase) * 0.5 + 
                        cos(chaosT * 1.4 + phase * 1.3) * 0.3;
            chaosScale = max(0.5, chaosScale);
        }
        
        // モード2: 右から左へサイン波で揺れながらフレームイン・アウト
        vec2 slidePos = vec2(0.0);
        float slideRotation = 0.0;
        float slideScale = 1.0;
        float slideAlpha = 1.0;
        {
            if (slideModeTime < 0.0 || slideModeTime > modeDuration) {
                slideAlpha = 0.0;
            } else {
                // 各文字の遅延（0.12秒間隔で順番に）
                float charDelay = idx * 0.12;
                float localTime = slideModeTime - charDelay;
                
                // フレームイン・アウトのタイミング
                float inDuration = 1.5;
                float holdDuration = modeDuration - 3.0;
                float outDuration = 1.5;
                
                // フェードイン・アウト
                if (localTime < 0.0) {
                    slideAlpha = 0.0;
                } else if (localTime < inDuration) {
                    slideAlpha = smoothstep(0.0, inDuration, localTime);
                } else if (localTime < inDuration + holdDuration) {
                    slideAlpha = 1.0;
                } else if (localTime < inDuration + holdDuration + outDuration) {
                    slideAlpha = smoothstep(inDuration + holdDuration + outDuration, 
                                           inDuration + holdDuration, localTime);
                } else {
                    slideAlpha = 0.0;
                }
                
                // 右から左への移動
                float progress = clamp((localTime - inDuration * 0.3) / 
                                      (holdDuration + outDuration * 0.7), 0.0, 1.0);
                float slideX = mix(2.2, -2.5, progress);
                
                // 縦方向のサイン波による揺れ
                float waveY = sin(iTime * 2.5 + idx * 0.6) * 0.5;
                
                // 垂直方向の配置（中央揃え、縦一列に）
                float baseY = (idx - float(numChars - 1) * 0.5) * baseSpacing * 1.3;
                
                slidePos = vec2(slideX, baseY + waveY);
                slideRotation = sin(iTime * 1.8 + idx * 0.4) * 0.15;
                slideScale = 0.95 + sin(iTime * 3.5 + idx) * 0.05;
            }
        }
        
        // モード3: トンネル効果（奥から手前へ順に出現）
        vec2 tunnelPos = vec2(0.0);
        float tunnelRotation = 0.0;
        float tunnelScale = 0.5;
        float tunnelAlpha = 1.0;
        {
            if (tunnelModeTime <= 0.0 || tunnelModeTime > modeDuration) {
                tunnelAlpha = 0.0;
            } else {
                // 各文字の遅延（0.15秒間隔で順番に）
                float charDelay = idx * 0.15;
                float localTime = tunnelModeTime - charDelay;
                
                // フレームイン・アウトのタイミング
                float inDuration = 1.0;
                float holdDuration = modeDuration - 2.0;
                float outDuration = 1.0;
                
                // フェードイン・アウト
                if (localTime < 0.0) {
                    tunnelAlpha = 0.0;
                } else if (localTime < inDuration) {
                    tunnelAlpha = smoothstep(0.0, inDuration, localTime);
                } else if (localTime < inDuration + holdDuration) {
                    tunnelAlpha = 1.0;
                } else if (localTime < inDuration + holdDuration + outDuration) {
                    tunnelAlpha = smoothstep(inDuration + holdDuration + outDuration, 
                                           inDuration + holdDuration, localTime);
                } else {
                    tunnelAlpha = 0.0;
                }
                
                // 奥から手前への進行度（0.0=奥、1.0=手前）
                float zProgress = clamp((localTime - inDuration * 0.3) / 
                                       (holdDuration + outDuration * 0.7), 0.0, 1.0);
                
                // 3D的な奥行き効果（スケールで表現：小さい=奥、大きい=手前）
                float zScale = mix(0.2, 1.5, zProgress);
                tunnelScale = zScale;
                
                // 中心から外側へ放射状に移動（奥から手前へ）
                float angle = (idx / float(numChars)) * 6.28318; // 360度を16等分
                float radius = mix(0.0, 1.2, zProgress); // 奥から手前へ広がる
                tunnelPos = vec2(cos(angle), sin(angle)) * radius;
                
                // 回転効果（奥から手前へ回転が増加）
                tunnelRotation = zProgress * 6.28318 * 0.01 + iTime * 0.5;
                
                // 少しの揺れを追加
                tunnelPos += vec2(sin(iTime * 2.0 + idx) * 0.1, 
                                 cos(iTime * 2.3 + idx * 0.7) * 0.1) * zProgress;
            }
        }
        
        // モード3: タイプライター風（左上から順に並べる）
        vec2 typewriterPos = vec2(0.0);
        float typewriterRotation = 0.0;
        float typewriterScale = 1.0;
        float typewriterAlpha = 1.0;
        {
            if (typewriterModeTime <= 0.0 || typewriterModeTime > modeDuration) {
                typewriterAlpha = 0.0;
            } else {
                // 各文字が順番に表示されるタイミング
                float charDelay = idx * 0.15; // 0.15秒間隔
                float charAppearTime = charDelay + 0.3; // 表示開始時刻
                
                // フェードイン効果
                if (typewriterModeTime < charAppearTime) {
                    typewriterAlpha = 0.0;
                } else if (typewriterModeTime < charAppearTime + 0.2) {
                    typewriterAlpha = smoothstep(charAppearTime, charAppearTime + 0.2, typewriterModeTime);
                } else if (typewriterModeTime < modeDuration - 1.0) {
                    typewriterAlpha = 1.0;
                } else {
                    // フェードアウト
                    typewriterAlpha = smoothstep(modeDuration, modeDuration - 1.0, typewriterModeTime);
                }
                
                // タイプライター風の配置（左上から右へ、改行あり）
                float charsPerLine = 8.0; // 1行あたりの文字数
                float lineIdx = floor(idx / charsPerLine); // 行インデックス（0から）
                float colIdx = mod(idx, charsPerLine); // 列インデックス（0から7）
                
                // 左上を基準とした位置（左から右、上から下）
                float startX = -0.7; // 左端
                float startY = 0.3;  // 上端
                float charWidth = 0.20;  // 文字幅
                float lineHeight = -0.32; // 行の高さ（下方向）
                
                float targetX = startX + colIdx * charWidth;
                float targetY = startY + lineIdx * lineHeight;
                
                // タイプライター風の出現アニメーション（左から右へ）
                float appearProgress = clamp((typewriterModeTime - charAppearTime) / 0.3, 0.0, 1.0);
                float slideX = mix(startX - 0.3, targetX, appearProgress);
                typewriterPos = vec2(slideX, targetY);
                
                // 軽い回転効果
                typewriterRotation = sin(typewriterModeTime * 2.0 + idx) * 0.05;
                typewriterScale = 1.0;
            }
        }
        
        // モード4: Ray Marching Repetition（3D空間に格子状に配置）
        vec2 rayMarchPos = vec2(0.0);
        float rayMarchRotation = 0.0;
        float rayMarchScale = 1.0;
        float rayMarchAlpha = 1.0;
        {
            if (rayMarchModeTime <= 0.0 || rayMarchModeTime > modeDuration) {
                rayMarchAlpha = 0.0;
            } else {
                // 3D空間の格子サイズ
                float cellSize = 0.4;
                
                // カメラ設定（回転する視点）
                float cameraAngle = rayMarchModeTime * 0.3;
                vec3 cameraPos = vec3(cos(cameraAngle) * 2.0, sin(cameraAngle * 0.7) * 1.5, sin(cameraAngle) * 2.0 + 2.0);
                vec3 lookAt = vec3(0.0, 0.0, 0.0);
                
                // レイの方向（簡易的な投影）
                vec3 forward = normalize(lookAt - cameraPos);
                vec3 right = normalize(cross(forward, vec3(0.0, 1.0, 0.0)));
                vec3 up = cross(right, forward);
                
                // 画面座標から3Dレイの方向を計算
                vec3 rayDir = normalize(forward + uv.x * right * 1.5 + uv.y * up * 1.5);
                vec3 rayPos = cameraPos;
                
                // Ray marching（最大50ステップ）
                float minDist = 1000.0;
                vec3 closestCell = vec3(0.0);
                float closestCharIdx = 0.0;
                
                for (int step = 0; step < 50; step++) {
                    // 現在位置を格子空間にマッピング（repetition）
                    vec3 cellCoord = floor(rayPos / cellSize);
                    vec3 localPos = mod(rayPos, cellSize) - cellSize * 0.5;
                    
                    // このセル内の文字インデックスを決定
                    int cellX = int(mod(cellCoord.x + 10.0, 4.0));
                    int cellY = int(mod(cellCoord.y + 10.0, 4.0));
                    int cellZ = int(mod(cellCoord.z + 10.0, 4.0));
                    int cellCharIdx = int(mod(float(cellX + cellY * 4 + cellZ * 16), 16.0));
                    
                    // 文字の中心までの距離（SDF的なアプローチ）
                    float distToChar = length(localPos);
                    float charRadius = 0.15;
                    
                    if (distToChar < charRadius && distToChar < minDist) {
                        minDist = distToChar;
                        closestCell = cellCoord;
                        closestCharIdx = float(cellCharIdx);
                    }
                    
                    // 次のステップへ進む
                    rayPos += rayDir * 0.05;
                }
                
                // 最も近い文字が現在の文字インデックスと一致するか確認
                if (minDist < 0.15 && abs(closestCharIdx - idx) < 0.5) {
                    // 3D位置を2Dに投影
                    vec3 worldPos = closestCell * cellSize;
                    vec3 toChar = worldPos - cameraPos;
                    float depth = dot(toChar, forward);
                    
                    if (depth > 0.1) {
                        // 投影
                        vec2 projPos = vec2(dot(toChar, right), dot(toChar, up)) / depth * 0.5;
                        
                        // スケール（距離に応じて）
                        float distScale = 1.0 / (1.0 + depth * 0.3);
                        rayMarchScale = distScale * 0.8;
                        
                        rayMarchPos = projPos;
                        
                        // 回転（3D空間での向き）
                        rayMarchRotation = atan(worldPos.x, worldPos.z) + rayMarchModeTime * 0.2;
                        
                        // 透明度（距離に応じて）
                        rayMarchAlpha = smoothstep(3.0, 0.5, depth) * smoothstep(0.1, 0.3, minDist);
                    } else {
                        rayMarchAlpha = 0.0;
                    }
                } else {
                    rayMarchAlpha = 0.0;
                }
            }
        }
        
        // 5つのモードを滑らかに補間
        // transitionProgress: 1.0=前のモード100%, 0.0=現在のモード100%
        vec2 charPos;
        float rotation;
        float scale;
        float modeAlpha;
        
        if (currentMode == 0 && transitionProgress < 1.0) {
            // Ray Marching→乱舞への切り替え（transitionProgress: 1.0→0.0）
            float t = 1.0 - transitionProgress; // 0.0→1.0（Ray Marching→乱舞）
            charPos = mix(rayMarchPos, chaosPos, t);
            rotation = mix(rayMarchRotation, chaosRotation, t);
            scale = mix(rayMarchScale, chaosScale, t);
            modeAlpha = mix(rayMarchAlpha, 1.0, t);
        } else if (currentMode == 0) {
            // 乱舞モード（純粋）
            charPos = chaosPos;
            rotation = chaosRotation;
            scale = chaosScale;
            modeAlpha = 1.0;
        } else if (currentMode == 1 && transitionProgress > 0.0) {
            // 乱舞→スライドへの切り替え（transitionProgress: 1.0→0.0）
            float t = 1.0 - transitionProgress; // 0.0→1.0（乱舞→スライド）
            charPos = mix(chaosPos, slidePos, t);
            rotation = mix(chaosRotation, slideRotation, t);
            scale = mix(chaosScale, slideScale, t);
            modeAlpha = mix(1.0, slideAlpha, t);
        } else if (currentMode == 1) {
            // スライドモード（純粋）
            charPos = slidePos;
            rotation = slideRotation;
            scale = slideScale;
            modeAlpha = slideAlpha;
        } else if (currentMode == 2 && transitionProgress > 0.0) {
            // スライド→トンネルへの切り替え（transitionProgress: 1.0→0.0）
            float t = 1.0 - transitionProgress; // 0.0→1.0（スライド→トンネル）
            charPos = mix(slidePos, tunnelPos, t);
            rotation = mix(slideRotation, tunnelRotation, t);
            scale = mix(slideScale, tunnelScale, t);
            modeAlpha = mix(slideAlpha, tunnelAlpha, t);
        } else if (currentMode == 2 && transitionProgress > 0.0) {
            // スライド→トンネルへの切り替え（transitionProgress: 1.0→0.0）
            float t = 1.0 - transitionProgress; // 0.0→1.0（スライド→トンネル）
            charPos = mix(slidePos, tunnelPos, t);
            rotation = mix(slideRotation, tunnelRotation, t);
            scale = mix(slideScale, tunnelScale, t);
            modeAlpha = mix(slideAlpha, tunnelAlpha, t);
        } else if (currentMode == 2) {
            // トンネルモード（純粋）
            charPos = tunnelPos;
            rotation = tunnelRotation;
            scale = tunnelScale;
            modeAlpha = tunnelAlpha;
        } else if (currentMode == 3 && transitionProgress > 0.0) {
            // トンネル→タイプライターへの切り替え（transitionProgress: 1.0→0.0）
            float t = 1.0 - transitionProgress; // 0.0→1.0（トンネル→タイプライター）
            charPos = mix(tunnelPos, typewriterPos, t);
            rotation = mix(tunnelRotation, typewriterRotation, t);
            scale = mix(tunnelScale, typewriterScale, t);
            modeAlpha = mix(tunnelAlpha, typewriterAlpha, t);
        } else if (currentMode == 3 && transitionProgress > 0.0) {
            // タイプライター→Ray Marchingへの切り替え（transitionProgress: 1.0→0.0）
            float t = 1.0 - transitionProgress; // 0.0→1.0（タイプライター→Ray Marching）
            charPos = mix(typewriterPos, rayMarchPos, t);
            rotation = mix(typewriterRotation, rayMarchRotation, t);
            scale = mix(typewriterScale, rayMarchScale, t);
            modeAlpha = mix(typewriterAlpha, rayMarchAlpha, t);
        } else if (currentMode == 3) {
            // タイプライターモード（純粋）
            charPos = typewriterPos;
            rotation = typewriterRotation;
            scale = typewriterScale;
            modeAlpha = typewriterAlpha;
        } else if (currentMode == 4 && transitionProgress > 0.0) {
            // タイプライター→Ray Marchingへの切り替え（transitionProgress: 1.0→0.0）
            float t = 1.0 - transitionProgress; // 0.0→1.0（タイプライター→Ray Marching）
            charPos = mix(typewriterPos, rayMarchPos, t);
            rotation = mix(typewriterRotation, rayMarchRotation, t);
            scale = mix(typewriterScale, rayMarchScale, t);
            modeAlpha = mix(typewriterAlpha, rayMarchAlpha, t);
        } else if (currentMode == 4) {
            // Ray Marchingモード（純粋）
            charPos = rayMarchPos;
            rotation = rayMarchRotation;
            scale = rayMarchScale;
            modeAlpha = rayMarchAlpha;
        } else {
            // フォールバック
            charPos = chaosPos;
            rotation = chaosRotation;
            scale = chaosScale;
            modeAlpha = 1.0;
        }
        
        // ローカル座標変換
        vec2 localUV = uv - charPos;
        float c = cos(rotation);
        float s = sin(rotation);
        localUV = mat2(c, -s, s, c) * localUV;
        
        // 5x5グリッドに変換（中央揃え）
        vec2 charUV = localUV / (baseCharSize * scale);
        charUV += vec2(0.5, 0.5);
        
        // 5x5ピクセルボックスで文字を描画
        float charAlpha = drawChar5x5(i, charUV);
        
        // ピクセルのエッジを滑らかに（アンチエイリアシング）
        vec2 pixelUV = fract(charUV * vec2(5.0, 5.0));
        float edge = min(min(pixelUV.x, 1.0 - pixelUV.x), min(pixelUV.y, 1.0 - pixelUV.y));
        charAlpha *= smoothstep(0.0, 0.3, edge);
        
        // モードに応じた透明度を適用
        charAlpha *= modeAlpha;
        
        // 文字の色（虹色効果）
        vec3 charCol = vec3(
            0.7 + 0.3 * sin(idx * 0.6 + iTime * 1.5),
            0.7 + 0.3 * sin(idx * 0.6 + iTime * 1.5 + 2.09),
            0.7 + 0.3 * sin(idx * 0.6 + iTime * 1.5 + 4.18)
        );
        
        // グロー効果
        float glow = charAlpha * 0.5;
        
        // ブレンディング
        col = mix(col, charCol, charAlpha * 0.95);
        col += charCol * glow;
    }
    
    // トーンマッピング
    col = pow(col, vec3(0.95));
    col = col / (1.0 + col * 0.8);
    
    fragColor = vec4(col, 1.0);
}
