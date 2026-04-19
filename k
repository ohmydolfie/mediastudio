<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>meme factory</title>
    <!-- Firebase Libraries -->
    <script src="https://www.gstatic.com/firebasejs/11.6.1/firebase-app-compat.js"></script>
    <script src="https://www.gstatic.com/firebasejs/11.6.1/firebase-auth-compat.js"></script>
    <script src="https://www.gstatic.com/firebasejs/11.6.1/firebase-firestore-compat.js"></script>
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Anton&family=Bangers&family=Black+Han+Sans&family=Do+Hyeon&family=Gamja+Flower&family=Gothic+A1:wght@900&family=Hi+Melody&family=Jua&family=Lobster&family=Nanum+Brush+Script&family=Nanum+Pen+Script&family=Noto+Sans+KR:wght@900&family=Oswald:wght@700&family=Pacifico&family=Permanent+Marker&family=Press+Start+2P&family=Righteous&family=Roboto+Condensed:wght@700&family=Song+Myung&family=Yeon+Sung&family=Nanum+Gothic:wght@800&family=Nanum+Myeongjo:wght@800&family=Poor+Story&family=Single+Day&family=Sunflower:wght@700&family=Gaegu&display=swap" rel="stylesheet">
    <style>
        :root {
            --white: #FFFFFF;
            --black: #000000;
        }
        * { 
            box-sizing: border-box; 
            margin: 0; 
            padding: 0; 
            font-family: "Arial Narrow", Arial, sans-serif;
            -webkit-tap-highlight-color: transparent;
        }
        body, html {
            width: 100%; height: 100vh;
            color: var(--black); overflow: hidden;
            background: #fff; -webkit-font-smoothing: antialiased;
            text-transform: lowercase;
        }

        /* Scenes */
        .scene { display: none; width: 100vw; height: 100vh; }
        .scene.active { display: flex; }

        /* Panes */
        .pane {
            flex: 1; height: 100vh; overflow-y: auto;
            position: relative; scrollbar-width: none;
            transition: background-color 0.4s ease-out, width 0.3s ease;
        }
        .pane::-webkit-scrollbar { display: none; }

        /* TOP BAR UI */
        .top-bar-area {
            display: flex; align-items: center; gap: 8px;
            padding: 12px 15px; position: sticky; top: 0; z-index: 100;
        }
        .nav-pill-wrapper { position: relative; flex: 1; }
        .white-pill {
            background: var(--white); border-radius: 50px; height: 42px;
            padding: 0 18px; display: flex; justify-content: space-between;
            align-items: center; font-size: 1.1rem;
            cursor: pointer; width: 100%; border: none;
            appearance: none; -webkit-appearance: none;
        }
        .dropdown-menu {
            display: none; position: absolute; top: 46px; left: 0; width: 100%;
            background: var(--white); border-radius: 15px; overflow: hidden;
            box-shadow: 0 8px 16px rgba(0,0,0,0.1); z-index: 200;
        }
        .dropdown-menu.show { display: block; }
        .dropdown-item {
            padding: 12px 18px; font-size: 1.1rem;
            cursor: pointer; border-bottom: 1px solid #f0f0f0;
        }
        .dropdown-item:hover { background: #f9f9f9; }

        .control-btns { display: flex; gap: 6px; }
        .circle-btn {
            background: rgba(255,255,255,0.7); border: none;
            width: 38px; height: 38px; border-radius: 50%;
            display: flex; justify-content: center; align-items: center;
            font-size: 1.2rem; cursor: pointer; color: var(--black);
            backdrop-filter: blur(4px);
        }

        /* Content Areas */
        .content-body { padding: 40px 20px; }
        .big-title { 
            font-size: 4.2rem; 
            line-height: 0.95; 
            letter-spacing: -2px; 
            margin-bottom: 30px; 
            font-weight: normal;
        }
        .body-text { font-size: 1.8rem; line-height: 1.2; margin-bottom: 20px; }

        .btn-large {
            display: inline-block; padding: 15px 40px; border-radius: 50px;
            background: var(--white); border: none; font-size: 1.4rem;
            cursor: pointer; margin-top: 20px; font-family: inherit;
            color: var(--black);
            width: auto;
        }
        
        .btn-publish {
            align-self: center;
            text-align: center;
            white-space: normal;
            line-height: 1.2;
            padding: 12px 30px;
        }

        /* Archive Grid Styles */
        .archive-grid {
            display: grid; gap: 12px; padding: 0 20px 40px 20px;
        }
        .grid-cols-2 { grid-template-columns: 1fr 1fr; }
        .grid-cols-4 { grid-template-columns: repeat(4, 1fr); }
        .grid-cols-5 { grid-template-columns: repeat(5, 1fr); }
        
        .nick-card {
            background: transparent; 
            font-size: 1.1rem; 
            line-height: 1.2;
            padding: 8px 18px;
            cursor: pointer; 
            white-space: nowrap; 
            overflow: hidden; 
            text-overflow: ellipsis;
            text-align: left;
        }
        .nick-card:hover { text-decoration: underline; opacity: 0.7; }

        .meme-icon-card {
            aspect-ratio: 1/1; background: #eee; border-radius: 0px; 
            overflow: hidden; cursor: pointer;
            border: none; position: relative;
        }
        .meme-icon-card img { width: 100%; height: 100%; object-fit: cover; border-radius: 0; }

        /* Editor / Detail */
        .editor-box { display: flex; flex-direction: column; gap: 16px; padding: 0 20px 60px 20px; align-items: center; }
        .input-pill {
            width: 100%; max-width: 400px; padding: 12px 20px; border-radius: 50px;
            border: none; font-size: 1.1rem; outline: none; background: #fff;
            font-family: inherit;
        }
        .style-group {
            width: 100%; max-width: 400px; 
            padding: 0; display: flex; flex-direction: column; gap: 14px;
        }
        .style-row { display: flex; gap: 12px; align-items: center; justify-content: space-between; }
        .style-label { font-size: 1rem; opacity: 0.8; min-width: 40px; }
        
        .color-picker-item {
            display: flex;
            align-items: center;
            gap: 2px;
        }
        .color-input-hidden {
            width: 32px; height: 32px; border: none; padding: 0; background: none; cursor: pointer; border-radius: 0px;
            outline: none;
        }
        .color-input-hidden::-webkit-color-swatch-wrapper { padding: 0; }
        .color-input-hidden::-webkit-color-swatch { border: none; border-radius: 0px; }

        /* Custom Font Select Wrapper */
        .font-select-wrapper {
            position: relative;
            width: 100%;
        }
        .font-select {
            background: white; border: none; border-radius: 50px; padding: 10px 40px 10px 20px; 
            font-size: 1rem; width: 100%; text-transform: none; outline: none;
            appearance: none; -webkit-appearance: none; cursor: pointer;
            height: 42px;
        }
        .font-select-arrow {
            position: absolute; right: 18px; top: 50%; transform: translateY(-50%);
            pointer-events: none; font-size: 1.1rem;
        }

        .canvas-container {
            width: 100%; max-width: 400px; 
            aspect-ratio: 1/1; 
            background: #000; position: relative; overflow: hidden; 
            flex-shrink: 0; border: none; 
        }
        .canvas-container img { width: 100%; height: 100%; object-fit: cover; border-radius: 0; }
        .meme-text {
            position: absolute; width: 100%; text-align: center; color: white;
            font-family: "Arial Narrow", Arial, sans-serif; font-weight: 900; font-size: 2rem;
            text-transform: uppercase; padding: 10px;
            pointer-events: none;
            -webkit-text-stroke: 1.5px black;
            paint-order: stroke fill;
            line-height: 1.1;
            word-wrap: break-word;
        }
        .t-top { top: 5px; }
        .t-bottom { bottom: 5px; }

        .slider-input {
            flex: 1; accent-color: #000; cursor: pointer;
        }

        .view-mode-tabs {
            display: flex; gap: 5px; padding: 0 20px 20px 20px;
        }
        .tab-btn {
            background: rgba(255,255,255,0.3); border: none; padding: 6px 15px;
            border-radius: 20px; cursor: pointer; font-size: 1.1rem;
        }
        .tab-btn.active { background: white; }

        .hidden { display: none !important; }
    </style>
</head>
<body>

    <!-- SCENE: HOME -->
    <div id="scene-home" class="scene active">
        <div class="pane" id="pane-home">
            <div class="top-bar-area">
                <div class="nav-pill-wrapper">
                    <div class="white-pill" onclick="toggleDrop('drop-home')"><span>home</span><span>↓</span></div>
                    <div id="drop-home" class="dropdown-menu">
                        <div class="dropdown-item" onclick="go('scene-home')">home</div>
                        <div class="dropdown-item" onclick="go('scene-create')">create</div>
                        <div class="dropdown-item" onclick="go('scene-archive')">archive</div>
                        <div class="dropdown-item" onclick="go('scene-about')">about</div>
                    </div>
                </div>
                <div class="control-btns"></div>
            </div>
            <div class="content-body">
                <h1 class="big-title">welcome to the meme factory. its an interactive playground.</h1>
                <button class="btn-large" onclick="go('scene-create')">let's start</button>
            </div>
        </div>
    </div>

    <!-- SCENE: ABOUT -->
    <div id="scene-about" class="scene">
        <div class="pane" id="pane-about">
            <div class="top-bar-area">
                <div class="nav-pill-wrapper">
                    <div class="white-pill" onclick="toggleDrop('drop-about')"><span>about</span><span>↓</span></div>
                    <div id="drop-about" class="dropdown-menu">
                        <div class="dropdown-item" onclick="go('scene-home')">home</div>
                        <div class="dropdown-item" onclick="go('scene-create')">create</div>
                        <div class="dropdown-item" onclick="go('scene-archive')">archive</div>
                    </div>
                </div>
                <div class="control-btns">
                    <button class="circle-btn" onclick="historyBack()">←</button>
                    <button class="circle-btn" onclick="go('scene-home')">×</button>
                </div>
            </div>
            <div class="content-body">
                <h1 class="big-title">we think we are different but we all living the same life with same experiences and we are all influenced by each other.</h1>
                <div class="body-text">
                    meme factory is a digital experiment exploring collective consciousness through shared humor.
                </div>
                <div class="body-text" style="margin-top: 40px; font-weight: bold; opacity: 0.9;">
                    authors: [collective consciousness contributors]
                </div>
                <div class="body-text" style="font-size: 1.4rem;">
                    this project explores how digital artifacts circulate, evolve, and reflect our shared human experiences in the age of rapid information.
                </div>
            </div>
        </div>
    </div>

    <!-- SCENE: CREATE -->
    <div id="scene-create" class="scene">
        <div class="pane" id="create-left" style="width: 50%;">
            <div class="top-bar-area">
                <div class="nav-pill-wrapper">
                    <div class="white-pill" onclick="toggleDrop('drop-create')"><span>create</span><span>↓</span></div>
                    <div id="drop-create" class="dropdown-menu">
                        <div class="dropdown-item" onclick="go('scene-home')">home</div>
                        <div class="dropdown-item" onclick="go('scene-archive')">archive</div>
                        <div class="dropdown-item" onclick="go('scene-about')">about</div>
                    </div>
                </div>
            </div>
            <div class="content-body">
                <h1 class="big-title">choose a picture and make your own meme.</h1>
            </div>
        </div>
        <div class="pane" id="create-right" style="width: 50%;">
            <div id="create-grid-view" class="archive-grid grid-cols-4" style="padding-top:20px;"></div>
            
            <div id="create-editor-view" class="hidden">
                <div class="top-bar-area">
                    <div class="nav-pill-wrapper"></div>
                    <div class="control-btns">
                        <button class="circle-btn" onclick="hideEditor()">←</button>
                    </div>
                </div>
                <div class="editor-box">
                    <div class="canvas-container" id="editor-canvas-wrap">
                        <img id="edit-img" src="">
                        <div id="p-top" class="meme-text t-top"></div>
                        <div id="p-bottom" class="meme-text t-bottom"></div>
                    </div>

                    <input type="text" id="in-nick" class="input-pill" placeholder="your nickname">
                    
                    <div class="style-group">
                        <input type="text" id="in-top" class="input-pill" placeholder="top text (optional)" oninput="sync('p-top', this.value)" style="max-width:100%">
                        <input type="text" id="in-bottom" class="input-pill" placeholder="bottom text (optional)" oninput="sync('p-bottom', this.value)" style="max-width:100%">
                        
                        <div class="style-row">
                            <div class="font-select-wrapper">
                                <select class="font-select" onchange="updateStyle('font', this.value)">
                                    <optgroup label="english">
                                        <option value="'Arial Narrow', Arial, sans-serif">Arial Narrow</option>
                                        <option value="Impact">Impact</option>
                                        <option value="Anton">Anton</option>
                                        <option value="Bangers">Bangers</option>
                                        <option value="Lobster">Lobster</option>
                                        <option value="Pacifico">Pacifico</option>
                                        <option value="Permanent Marker">Permanent Marker</option>
                                        <option value="'Press Start 2P'">Press Start 2P</option>
                                        <option value="Righteous">Righteous</option>
                                        <option value="Oswald">Oswald</option>
                                    </optgroup>
                                    <optgroup label="korean">
                                        <option value="'Black Han Sans', sans-serif">Black Han Sans</option>
                                        <option value="'Do Hyeon', sans-serif">Do Hyeon</option>
                                        <option value="'Jua', sans-serif">Jua</option>
                                        <option value="'Yeon Sung', serif">Yeon Sung</option>
                                        <option value="'Nanum Pen Script', cursive">Nanum Pen Script</option>
                                        <option value="'Poor Story', cursive">Poor Story</option>
                                        <option value="'Single Day', cursive">Single Day</option>
                                        <option value="'Sunflower', sans-serif">Sunflower</option>
                                        <option value="'Gaegu', cursive">Gaegu</option>
                                        <option value="'Song Myung', serif">Song Myung</option>
                                    </optgroup>
                                </select>
                                <span class="font-select-arrow">↓</span>
                            </div>
                        </div>

                        <div class="style-row">
                            <div class="color-picker-item">
                                <span class="style-label">fill</span>
                                <input type="color" value="#ffffff" oninput="updateStyle('color', this.value)" class="color-input-hidden">
                            </div>
                            <div class="color-picker-item">
                                <span class="style-label">stroke</span>
                                <input type="color" value="#000000" oninput="updateStyle('strokeColor', this.value)" class="color-input-hidden">
                            </div>
                        </div>

                        <div class="style-row">
                            <span class="style-label">text size</span>
                            <input type="range" class="slider-input" min="1" max="4" step="0.1" value="2" oninput="updateStyle('fontSize', this.value + 'rem')">
                        </div>

                        <div class="style-row">
                            <span class="style-label">stroke size</span>
                            <input type="range" class="slider-input" min="0" max="6" step="0.5" value="1.5" oninput="updateStyle('strokeWidth', this.value + 'px')">
                        </div>
                    </div>

                    <button class="btn-large btn-publish" onclick="saveMeme()">publish meme</button>
                </div>
            </div>
        </div>
    </div>

    <!-- SCENE: ARCHIVE -->
    <div id="scene-archive" class="scene">
        <div class="pane" id="archive-left" style="width: 100%;">
            <div class="top-bar-area">
                <div class="nav-pill-wrapper">
                    <div class="white-pill" onclick="toggleDrop('drop-arch')"><span>archive</span><span>↓</span></div>
                    <div id="drop-arch" class="dropdown-menu">
                        <div class="dropdown-item" onclick="go('scene-home')">home</div>
                        <div class="dropdown-item" onclick="go('scene-create')">create</div>
                        <div class="dropdown-item" onclick="go('scene-about')">about</div>
                    </div>
                </div>
                <div class="control-btns">
                    <button class="circle-btn" onclick="historyBack()">←</button>
                    <button class="circle-btn" id="expand-btn" onclick="expandDetail()">×</button>
                </div>
            </div>
            
            <div class="content-body" id="archive-intro">
                <h1 class="big-title">we think we are different but we all living the same life with same experiences and we are all influenced by each other.</h1>
            </div>

            <div class="view-mode-tabs" id="archive-tabs">
                <button class="tab-btn active" id="tab-nicks" onclick="setMode('nicks')">nicknames</button>
                <button class="tab-btn" id="tab-icons" onclick="setMode('icons')">memes</button>
            </div>

            <div id="archive-list" class="archive-grid grid-cols-2"></div>
        </div>

        <div class="pane hidden" id="archive-right" style="width: 50%;">
            <div class="top-bar-area">
                <div class="nav-pill-wrapper">
                    <div class="white-pill"><span id="det-author-name">details</span></div>
                </div>
                <div class="control-btns">
                    <button class="circle-btn" onclick="closeDetail()">×</button>
                </div>
            </div>
            <div class="editor-box">
                <div class="canvas-container" style="max-width: 400px; margin-top: 40px;">
                    <img id="det-img" src="">
                    <div id="det-top" class="meme-text t-top"></div>
                    <div id="det-bottom" class="meme-text t-bottom"></div>
                </div>
                <div id="det-meta" style="margin-top: 20px; font-size: 1.2rem; text-align: center; width: 100%; max-width: 400px;"></div>
            </div>
        </div>
    </div>

    <script>
        const firebaseConfig = JSON.parse(__firebase_config);
        firebase.initializeApp(firebaseConfig);
        const db = firebase.firestore();
        const appId = typeof __app_id !== 'undefined' ? __app_id : 'meme-factory-v2';
        const path = `artifacts/${appId}/public/data/memes`;

        const templates = [
            'https://images.unsplash.com/photo-1518020382113-a7e8fc38eac9?w=500', 
            'https://images.unsplash.com/photo-1533738363-b7f9aef128ce?w=500', 
            'https://images.unsplash.com/photo-1494253109108-2e30c049369b?w=500',
            'https://images.unsplash.com/photo-1513245538863-1744c4cd480a?w=500', 
            'https://images.unsplash.com/photo-1543852786-1cf6624b9987?w=500', 
            'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=500',
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500',
            'https://images.unsplash.com/photo-1504215642491-039752393041?w=500'
        ];

        const magicPalette = [
            '#D141C8', '#41D1A5', '#D17C41', '#416ED1', 
            '#D1C841', '#A541D1', '#7CD141', '#E5D3B3', 
            '#FF4B2B', '#FFD700', '#1E90FF', '#32CD32'
        ];
        
        let currentMode = 'nicks'; 
        let currentMemes = [];
        let activeTemplate = '';
        let sceneHistory = ['scene-home'];
        let isDetailOpen = false;

        let currentStyles = {
            color: '#ffffff',
            font: "'Arial Narrow', Arial, sans-serif",
            strokeWidth: '1.5px',
            strokeColor: '#000000',
            fontSize: '2rem'
        };

        function getRand(exc = null) {
            const filtered = magicPalette.filter(c => c !== exc);
            return filtered[Math.floor(Math.random() * filtered.length)];
        }

        function colorPanes(p1, p2 = null) {
            const c1 = getRand();
            document.getElementById(p1).style.backgroundColor = c1;
            if (p2) document.getElementById(p2).style.backgroundColor = getRand(c1);
        }

        async function init() {
            try {
                if (typeof __initial_auth_token !== 'undefined' && __initial_auth_token) {
                    await firebase.auth().signInWithCustomToken(__initial_auth_token);
                } else {
                    await firebase.auth().signInAnonymously();
                }
                colorPanes('pane-home');
                loadData();
                renderTemplates();
            } catch(e) { console.error(e); }
        }

        function renderTemplates() {
            const g = document.getElementById('create-grid-view');
            g.innerHTML = templates.map(t => `
                <div class="meme-icon-card" onclick="showEditor('${t}')">
                    <img src="${t}">
                </div>
            `).join('');
        }

        function loadData() {
            db.collection(path).onSnapshot(snap => {
                currentMemes = snap.docs.map(d => ({id: d.id, ...d.data()}));
                currentMemes.sort((a,b) => (b.timestamp?.seconds || 0) - (a.timestamp?.seconds || 0));
                renderArchive();
            }, err => console.error(err));
        }

        function go(id) {
            if (sceneHistory[sceneHistory.length - 1] !== id) {
                sceneHistory.push(id);
            }
            document.querySelectorAll('.scene').forEach(s => s.classList.remove('active'));
            document.getElementById(id).classList.add('active');
            if (id === 'scene-home') colorPanes('pane-home');
            if (id === 'scene-create') { hideEditor(); colorPanes('create-left', 'create-right'); }
            if (id === 'scene-archive') { closeDetail(); colorPanes('archive-left'); }
            if (id === 'scene-about') colorPanes('pane-about');
        }

        function historyBack() {
            if (sceneHistory.length > 1) {
                sceneHistory.pop();
                go(sceneHistory[sceneHistory.length - 1]);
            }
        }

        function toggleDrop(id) {
            document.querySelectorAll('.dropdown-menu').forEach(m => m.id === id ? m.classList.toggle('show') : m.classList.remove('show'));
        }

        function showEditor(t) {
            activeTemplate = t;
            document.getElementById('edit-img').src = t;
            document.getElementById('create-grid-view').classList.add('hidden');
            document.getElementById('create-editor-view').classList.remove('hidden');
            colorPanes('create-left', 'create-right');
        }

        function hideEditor() {
            document.getElementById('create-grid-view').classList.remove('hidden');
            document.getElementById('create-editor-view').classList.add('hidden');
        }

        function sync(id, val) { document.getElementById(id).innerText = val; }

        function updateStyle(prop, val) {
            currentStyles[prop] = val;
            const targets = [document.getElementById('p-top'), document.getElementById('p-bottom')];
            
            targets.forEach(t => {
                if (prop === 'color') t.style.color = val;
                if (prop === 'font') t.style.fontFamily = val;
                if (prop === 'fontSize') t.style.fontSize = val;
                if (prop === 'strokeWidth' || prop === 'strokeColor') {
                    t.style.webkitTextStroke = `${currentStyles.strokeWidth} ${currentStyles.strokeColor}`;
                }
            });
        }

        async function saveMeme() {
            const nick = document.getElementById('in-nick').value || 'anonymous';
            const top = document.getElementById('in-top').value;
            const bot = document.getElementById('in-bottom').value;
            
            await db.collection(path).add({
                template: activeTemplate,
                nickname: nick,
                topText: top,
                bottomText: bot,
                styles: currentStyles,
                timestamp: firebase.firestore.FieldValue.serverTimestamp()
            });
            go('scene-archive');
        }

        function setMode(m) {
            currentMode = m;
            document.getElementById('tab-nicks').classList.toggle('active', m === 'nicks');
            document.getElementById('tab-icons').classList.toggle('active', m === 'icons');
            renderArchive();
        }

        function renderArchive() {
            const list = document.getElementById('archive-list');
            if (currentMode === 'nicks') {
                list.className = "archive-grid grid-cols-2";
                list.innerHTML = currentMemes.map(m => `
                    <div class="nick-card" onclick='openDetail(${JSON.stringify(m).replace(/'/g, "&apos;")})'>${m.nickname}</div>
                `).join('');
            } else {
                list.className = "archive-grid grid-cols-5";
                list.innerHTML = currentMemes.map(m => {
                    const s = m.styles || { color: '#ffffff', font: "'Arial Narrow', Arial, sans-serif", strokeWidth: '1.5px', strokeColor: '#000000', fontSize: '1rem' };
                    return `
                    <div class="meme-icon-card" style="aspect-ratio: 1/1;" onclick='openDetail(${JSON.stringify(m).replace(/'/g, "&apos;")})'>
                        <img src="${m.template}" style="width:100%; height:100%;">
                        <div class="meme-text t-top" style="
                            font-size: ${parseFloat(s.fontSize)/5}rem;
                            font-family: ${s.font};
                            color: ${s.color};
                            -webkit-text-stroke: 0.5px ${s.strokeColor};
                        ">${m.topText || ''}</div>
                        <div class="meme-text t-bottom" style="
                            font-size: ${parseFloat(s.fontSize)/5}rem;
                            font-family: ${s.font};
                            color: ${s.color};
                            -webkit-text-stroke: 0.5px ${s.strokeColor};
                        ">${m.bottomText || ''}</div>
                    </div>
                `}).join('');
            }
        }

        function openDetail(data) {
            isDetailOpen = true;
            const left = document.getElementById('archive-left');
            const right = document.getElementById('archive-right');
            const intro = document.getElementById('archive-intro');
            
            const detTop = document.getElementById('det-top');
            const detBot = document.getElementById('det-bottom');

            document.getElementById('det-img').src = data.template;
            detTop.innerText = data.topText || '';
            detBot.innerText = data.bottomText || '';
            document.getElementById('det-author-name').innerText = data.nickname || 'anonymous';
            
            const s = data.styles || { color: '#ffffff', font: "'Arial Narrow', Arial, sans-serif", strokeWidth: '1.5px', strokeColor: '#000000', fontSize: '2rem' };
            [detTop, detBot].forEach(t => {
                t.style.color = s.color;
                t.style.fontFamily = s.font;
                t.style.fontSize = s.fontSize || '2rem';
                t.style.webkitTextStroke = `${s.strokeWidth} ${s.strokeColor}`;
            });

            const dateStr = data.timestamp ? new Date(data.timestamp.seconds * 1000).toLocaleDateString() : 'recently';
            document.getElementById('det-meta').innerHTML = `<p>${dateStr}</p>`;
            
            left.style.width = '50%'; left.classList.remove('hidden');
            intro.classList.add('hidden'); 
            right.classList.remove('hidden'); right.style.width = '50%';
            colorPanes('archive-left', 'archive-right');
        }

        function expandDetail() {
            if (!isDetailOpen) { go('scene-home'); return; }
            document.getElementById('archive-left').classList.add('hidden'); 
            document.getElementById('archive-right').style.width = '100%';    
        }

        function closeDetail() {
            isDetailOpen = false;
            const left = document.getElementById('archive-left');
            const right = document.getElementById('archive-right');
            const intro = document.getElementById('archive-intro');
            if (left) { left.style.width = '100%'; left.classList.remove('hidden'); }
            if (intro) intro.classList.remove('hidden'); 
            if (right) right.classList.add('hidden');
            colorPanes('archive-left');
        }

        window.onclick = (e) => {
            if (!e.target.closest('.nav-pill-wrapper')) {
                document.querySelectorAll('.dropdown-menu').forEach(m => m.classList.remove('show'));
            }
        };

        init();
    </script>
</body>
</html>
