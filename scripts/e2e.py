"""Run against a built local app. Only synthetic identities; never contact a host."""
import json, os, re, subprocess, tempfile, time
from pathlib import Path
from playwright.sync_api import sync_playwright, expect
ROOT = Path(__file__).resolve().parents[1]
RESULTS = Path(os.environ.get('REPCIRCLE_RESULTS', str(ROOT.parent / 'checks')))
RESULTS.mkdir(exist_ok=True)
with tempfile.TemporaryDirectory() as tmp:
    env = dict(os.environ, DATA_FILE=f'{tmp}/state.json', WEB_DIR=os.environ.get('WEB_DIR', str(ROOT/'client/build/web')))
    server = subprocess.Popen([os.environ.get('REPCIRCLE_BIN', str(ROOT/'server/repcircle'))], env=env, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
    try:
        time.sleep(0.5)
        with sync_playwright() as pw:
            browser = pw.chromium.launch(args=['--no-sandbox'])
            errors=[]; external=[]
            def context():
                return browser.new_context(viewport={'width':390,'height':844}, is_mobile=True, device_scale_factor=1, permissions=['clipboard-read','clipboard-write'])
            def open_page(ctx,url):
                page=ctx.new_page()
                page.on('pageerror',lambda e:errors.append(e.stack))
                page.on('console',lambda msg:errors.append(msg.text) if 'overflowed' in msg.text or 'EXCEPTION CAUGHT' in msg.text else None)
                page.on('requestfailed',lambda r:print('REQUEST FAILED',r.url.split('#')[0],r.failure))
                page.on('request',lambda r: external.append(r.url) if not r.url.startswith('http://127.0.0.1:8080/') else None)
                page.goto(url)
                enable(page)
                return page
            def enable(page):
                page.wait_for_function("document.querySelector('flt-semantics-placeholder') || document.querySelector('flt-semantics')")
                page.evaluate("document.querySelector('flt-semantics-placeholder')?.click()")
                page.get_by_text('RepCircle',exact=True).wait_for()
            def type_text(page,name,value):
                field=page.get_by_role('textbox',name=name)
                field.click();page.wait_for_timeout(150);page.keyboard.press('ControlOrMeta+A');page.keyboard.press('Backspace');page.keyboard.type(value,delay=30)
            ca=context();a=open_page(ca,'http://127.0.0.1:8080/')
            type_text(a, 'Your nickname', 'Alice')
            type_text(a, 'Circle name', 'Morning circle')
            type_text(a, 'Group timezone', 'Asia/Jerusalem')
            a.get_by_role('button',name='Create circle',exact=True).click()
            expect(a.locator('body')).to_contain_text('Live with your friends',timeout=15000)
            type_text(a, 'Add squats', '13')
            a.get_by_role('button',name='Log it',exact=True).click()
            expect(a.locator('body')).to_contain_text('13')
            a.get_by_role('button',name='Invite friends',exact=True).click()
            a.get_by_text('Invite your friends',exact=True).wait_for()
            a.wait_for_timeout(400) # Let the dialog scale animation settle before decoding pixels.
            a.screenshot(path=str(RESULTS/'invite.png'))
            a.get_by_role('button',name='Copy invitation',exact=True).click()
            invitation=a.evaluate('navigator.clipboard.readText()')
            assert '#join=' in invitation
            # Decode the actual screenshot, not the QR widget input.
            decoded=subprocess.check_output(['zbarimg','--quiet','--raw',str(RESULTS/'invite.png')],stderr=subprocess.DEVNULL,text=True).strip()
            assert decoded == invitation
            a.get_by_role('button',name='Close',exact=True).click()
            cb=context();b=open_page(cb,invitation)
            assert '#join=' not in b.url, 'Invitation stayed in URL history'
            type_text(b, 'Your nickname', 'Bob')
            b.get_by_role('button',name='Join circle',exact=True).click()
            expect(b.locator('body')).to_contain_text('Live with your friends',timeout=15000)
            expect(b.locator('body')).to_contain_text('13')
            expect(a.get_by_text('Bob',exact=False)).to_be_visible()
            b.get_by_role('button',name='Pushups',exact=True).click()
            type_text(b, 'Add pushups', '17')
            b.get_by_role('button',name='Log it',exact=True).click()
            expect(b.locator('body')).to_contain_text('17')
            a.get_by_role('button',name='Pushups',exact=True).click()
            expect(a.locator('body')).to_contain_text('17')
            a.screenshot(path=str(RESULTS/'leaderboard.png'))
            b.get_by_role('button',name='Steps',exact=True).click()
            type_text(b, 'Add steps', '1234')
            b.get_by_role('button',name='Log it',exact=True).click()
            expect(b.locator('body')).to_contain_text('1234')
            a.get_by_role('button',name='Steps',exact=True).click()
            expect(a.locator('body')).to_contain_text('1234')
            # A committed request with a lost response must survive reload and retry once.
            def lose_response(route):
                response=route.fetch()
                assert response.status == 200
                route.abort()
            b.route('**/activity.v1.ActivityService/AddActivity',lose_response)
            type_text(b,'Add steps','5')
            b.get_by_role('button',name='Log it',exact=True).click()
            expect(a.locator('body')).to_contain_text('1239',timeout=15000)
            expect(b.get_by_role('button',name='Retry entry',exact=True)).to_be_enabled(timeout=15000)
            b.unroute('**/activity.v1.ActivityService/AddActivity',lose_response)
            b.reload();enable(b)
            expect(b.get_by_role('button',name='Retry entry',exact=True)).to_be_enabled(timeout=15000)
            b.get_by_role('button',name='Retry entry',exact=True).click()
            expect(b.get_by_role('button',name='Retry entry',exact=True)).to_have_count(0)
            b.get_by_role('button',name='Steps',exact=True).click()
            expect(b.locator('body')).to_contain_text('1239',timeout=15000)
            expect(b.get_by_role('button',name='Retry entry',exact=True)).to_have_count(0)
            expect(a.locator('body')).to_contain_text('1239')
            # No creator invitation controls for a joined friend.
            expect(b.get_by_role('button',name='Replace invitation',exact=True)).to_have_count(0)
            a.get_by_role('button',name='Replace invitation',exact=True).click()
            a.get_by_role('button',name='Replace',exact=True).click()
            a.get_by_role('button',name='Close',exact=True).click()
            cc=context();c=open_page(cc,invitation)
            type_text(c, 'Your nickname', 'Charlie')
            c.get_by_role('button',name='Join circle',exact=True).click()
            expect(c.locator('body')).to_contain_text('invitation unavailable',timeout=15000)
            # Membership survives a reload.
            b.reload();enable(b)
            expect(b.locator('body')).to_contain_text('Live with your friends',timeout=15000)
            expect(b.locator('body')).to_contain_text('Bob (you)')
            # Installability ingredients and a registered controlling worker.
            b.wait_for_function('navigator.serviceWorker.controller !== null')
            manifest=b.evaluate("fetch('/manifest.json').then(r=>r.json())")
            assert manifest['display']=='standalone' and len(manifest['icons'])>=2
            keys=b.evaluate('caches.keys()');assert keys
            cached=b.evaluate("caches.keys().then(ks=>caches.open(ks.find(k=>k.startsWith('repcircle-shell-')))).then(c=>c.keys()).then(rs=>rs.map(r=>r.url))")
            assert not any('/activity.v1.' in x or 'join=' in x for x in cached)
            cb.set_offline(True)
            b.reload()
            try: enable(b)
            except Exception:
                print('OFFLINE ERRORS',errors);print('OFFLINE BODY',b.locator('body').inner_text());print('CACHED',cached);b.screenshot(path=str(RESULTS/'offline-failure.png'));raise
            expect(b.locator('body')).to_contain_text('Offline · reconnecting',timeout=15000)
            b.screenshot(path=str(RESULTS/'offline.png'))
            cb.set_offline(False)
            expect(b.locator('body')).to_contain_text('Live with your friends',timeout=45000)
            expect(b.locator('body')).to_contain_text('Bob (you)')
            # Phone viewports must not horizontally overflow.
            for width in [320,390,768]:
                a.set_viewport_size({'width':width,'height':844});a.wait_for_timeout(150)
                assert a.evaluate('document.documentElement.scrollWidth <= window.innerWidth')
            assert not errors,errors
            assert not external,external
            result={'passed':['create','log squats/pushups/steps','two isolated browser identities','live server-streamed rankings','invite fragment removed','actual screenshot QR decoded','lost response retry after reload counts once','invitation rotation/revocation','creator controls','membership reload','PWA manifest and worker','private API not cached','offline reload','reconnect','320/390/768 widths','no external runtime requests','no browser exceptions'],'errors':errors}
            (RESULTS/'e2e.json').write_text(json.dumps(result,indent=2))
            print(json.dumps(result,indent=2))
            browser.close()
    finally:
        server.terminate();server.wait(timeout=10)
