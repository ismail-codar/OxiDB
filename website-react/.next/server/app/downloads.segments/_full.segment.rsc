1:"$Sreact.fragment"
2:I[42724,["/_next/static/chunks/22862419c937b92e.js"],"default"]
3:I[39756,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
4:I[37457,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
5:I[22016,["/_next/static/chunks/22862419c937b92e.js"],""]
9:I[68027,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
:HL["/_next/static/chunks/ece3d7796dc8b52d.css","style"]
6:T1fd3,<section class="section">
  <div class="container">
    <h2><svg class="section-icon" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15v4a2 2 0 01-2 2H5a2 2 0 01-2-2v-4"/><polyline points="7 10 12 15 17 10"/><line x1="12" y1="15" x2="12" y2="3"/></svg> Downloads</h2>
    <p class="section-desc">Pre-built binaries for <code>oxidb-server</code> and <code>oxidb</code> CLI. Statically linked on Linux (musl). No dependencies required.</p>

    <!-- v0.18.0 -->
    <div class="release-block">
      <div class="release-header">
        <h3 class="version-tag">v0.18.0</h3>
        <span class="version-date">2026-03-05</span>
        <span class="version-badge latest">latest</span>
      </div>
      <p class="release-notes">OxiWire binary protocol, .NET EF Core provider, parallel serialization, MsgPack removed. <a href="/changelog/">Full changelog</a></p>

      <div class="table-wrap">
        <table class="dl-table">
          <thead>
            <tr><th>Platform</th><th>Architecture</th><th>File</th><th>Size</th><th>Type</th><th></th></tr>
          </thead>
          <tbody>
            <tr>
              <td>Linux</td>
              <td>x86_64</td>
              <td><code>oxidb-server-v0.18.0-linux-amd64.tar.gz</code></td>
              <td>5.4 MB</td>
              <td>musl static</td>
              <td><a href="releases/v0.18.0/oxidb-server-v0.18.0-linux-amd64.tar.gz" class="dl-btn">Download</a></td>
            </tr>
            <tr>
              <td>Linux</td>
              <td>ARM64</td>
              <td><code>oxidb-server-v0.18.0-linux-arm64.tar.gz</code></td>
              <td>4.8 MB</td>
              <td>musl static</td>
              <td><a href="releases/v0.18.0/oxidb-server-v0.18.0-linux-arm64.tar.gz" class="dl-btn">Download</a></td>
            </tr>
            <tr>
              <td>macOS</td>
              <td>ARM64 (Apple Silicon)</td>
              <td><code>oxidb-server-v0.18.0-darwin-arm64.tar.gz</code></td>
              <td>4.6 MB</td>
              <td>tar.gz</td>
              <td><a href="releases/v0.18.0/oxidb-server-v0.18.0-darwin-arm64.tar.gz" class="dl-btn">Download</a></td>
            </tr>
            <tr>
              <td>macOS</td>
              <td>x86_64 (Intel)</td>
              <td><code>oxidb-server-v0.18.0-darwin-amd64.tar.gz</code></td>
              <td>5.1 MB</td>
              <td>tar.gz</td>
              <td><a href="releases/v0.18.0/oxidb-server-v0.18.0-darwin-amd64.tar.gz" class="dl-btn">Download</a></td>
            </tr>
            <tr>
              <td>Windows</td>
              <td>x86_64</td>
              <td><code>oxidb-server-v0.18.0-windows-amd64.zip</code></td>
              <td>5.0 MB</td>
              <td>zip</td>
              <td><a href="releases/v0.18.0/oxidb-server-v0.18.0-windows-amd64.zip" class="dl-btn">Download</a></td>
            </tr>
            <tr class="checksum-row">
              <td colspan="3"><strong>SHA256 Checksums</strong></td>
              <td></td>
              <td>txt</td>
              <td><a href="releases/v0.18.0/SHA256SUMS.txt" class="dl-btn dl-btn-secondary">Verify</a></td>
            </tr>
          </tbody>
        </table>
      </div>

      <div class="install-hint">
        <h4>Quick Install (Server)</h4>
        <pre><code><span class="co"># Linux / macOS</span>
curl -LO https://oxidb.baltavista.com/releases/v0.18.0/oxidb-server-v0.18.0-linux-amd64.tar.gz
tar xzf oxidb-server-v0.18.0-linux-amd64.tar.gz
./oxidb-server

<span class="co"># Or use as a Rust library</span>
cargo add oxidb</code></pre>
      </div>
    </div>

    <!-- CLI v0.18.0 -->
    <div class="release-block">
      <div class="release-header">
        <h3 class="version-tag">oxidb CLI v0.18.0</h3>
        <span class="version-date">2026-03-05</span>
        <span class="version-badge latest">latest</span>
      </div>
      <p class="release-notes">Interactive shell and REPL with MongoDB-style syntax, SQL support, vector search, and embedded mode.</p>

      <div class="table-wrap">
        <table class="dl-table">
          <thead>
            <tr><th>Platform</th><th>Architecture</th><th>File</th><th>Size</th><th>Type</th><th></th></tr>
          </thead>
          <tbody>
            <tr>
              <td>Linux</td>
              <td>x86_64</td>
              <td><code>oxidb-cli-v0.18.0-linux-amd64.tar.gz</code></td>
              <td>3.9 MB</td>
              <td>musl static</td>
              <td><a href="releases/v0.18.0/oxidb-cli-v0.18.0-linux-amd64.tar.gz" class="dl-btn">Download</a></td>
            </tr>
            <tr>
              <td>Linux</td>
              <td>ARM64</td>
              <td><code>oxidb-cli-v0.18.0-linux-arm64.tar.gz</code></td>
              <td>3.6 MB</td>
              <td>musl static</td>
              <td><a href="releases/v0.18.0/oxidb-cli-v0.18.0-linux-arm64.tar.gz" class="dl-btn">Download</a></td>
            </tr>
            <tr>
              <td>macOS</td>
              <td>ARM64 (Apple Silicon)</td>
              <td><code>oxidb-cli-v0.18.0-darwin-arm64.tar.gz</code></td>
              <td>3.3 MB</td>
              <td>tar.gz</td>
              <td><a href="releases/v0.18.0/oxidb-cli-v0.18.0-darwin-arm64.tar.gz" class="dl-btn">Download</a></td>
            </tr>
            <tr>
              <td>macOS</td>
              <td>x86_64 (Intel)</td>
              <td><code>oxidb-cli-v0.18.0-darwin-amd64.tar.gz</code></td>
              <td>3.7 MB</td>
              <td>tar.gz</td>
              <td><a href="releases/v0.18.0/oxidb-cli-v0.18.0-darwin-amd64.tar.gz" class="dl-btn">Download</a></td>
            </tr>
            <tr>
              <td>Windows</td>
              <td>x86_64</td>
              <td><code>oxidb-cli-v0.18.0-windows-amd64.zip</code></td>
              <td>3.8 MB</td>
              <td>zip</td>
              <td><a href="releases/v0.18.0/oxidb-cli-v0.18.0-windows-amd64.zip" class="dl-btn">Download</a></td>
            </tr>
            <tr class="checksum-row">
              <td colspan="3"><strong>SHA256 Checksums</strong></td>
              <td></td>
              <td>txt</td>
              <td><a href="releases/v0.18.0/SHA256SUMS.txt" class="dl-btn dl-btn-secondary">Verify</a></td>
            </tr>
          </tbody>
        </table>
      </div>

      <div class="install-hint">
        <h4>Quick Install (CLI)</h4>
        <pre><code><span class="co"># Linux / macOS</span>
curl -LO https://oxidb.baltavista.com/releases/v0.18.0/oxidb-cli-v0.18.0-linux-amd64.tar.gz
tar xzf oxidb-cli-v0.18.0-linux-amd64.tar.gz
./oxidb --data ./mydb              <span class="co"># embedded mode</span>
./oxidb --host 127.0.0.1           <span class="co"># client mode</span>

<span class="co"># Or build from source</span>
cargo build --release -p oxidb-cli</code></pre>
      </div>
    </div>

    <div class="other-install">
      <h3>Other Installation Methods</h3>
      <div class="table-wrap">
        <table>
          <thead><tr><th>Method</th><th>Command</th></tr></thead>
          <tbody>
            <tr><td>Rust (embedded library)</td><td><code>cargo add oxidb</code></td></tr>
            <tr><td>Python client</td><td><code>pip install oxidb</code> or copy <code>oxidb.py</code></td></tr>
            <tr><td>Python Embedded (FFI)</td><td><code>pip install oxidb-embedded</code></td></tr>
            <tr><td>Go client</td><td><code>go get oxidb</code></td></tr>
            <tr><td>.NET TCP client</td><td><code>dotnet add package OxiDb.Client.Tcp</code></td></tr>
            <tr><td>.NET Embedded</td><td><code>dotnet add package OxiDb.Client.Embedded</code></td></tr>
            <tr><td>.NET EF Core</td><td><code>dotnet add package OxiDb.EntityFrameworkCore</code></td></tr>
            <tr><td>Build server from source</td><td><code>cargo build --release -p oxidb-server</code></td></tr>
            <tr><td>Build CLI from source</td><td><code>cargo build --release -p oxidb-cli</code></td></tr>
          </tbody>
        </table>
      </div>
    </div>

  </div>
</section>0:{"P":null,"b":"o8J6rcqUampktaT-yASiF","c":["","downloads",""],"q":"","i":false,"f":[[["",{"children":["downloads",{"children":["__PAGE__",{}]}]},"$undefined","$undefined",true],[["$","$1","c",{"children":[[["$","link","0",{"rel":"stylesheet","href":"/_next/static/chunks/ece3d7796dc8b52d.css","precedence":"next","crossOrigin":"$undefined","nonce":"$undefined"}],["$","script","script-0",{"src":"/_next/static/chunks/22862419c937b92e.js","async":true,"nonce":"$undefined"}]],["$","html",null,{"lang":"en","children":["$","body",null,{"children":[["$","$L2",null,{}],["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":[[["$","title",null,{"children":"404: This page could not be found."}],["$","div",null,{"style":{"fontFamily":"system-ui,\"Segoe UI\",Roboto,Helvetica,Arial,sans-serif,\"Apple Color Emoji\",\"Segoe UI Emoji\"","height":"100vh","textAlign":"center","display":"flex","flexDirection":"column","alignItems":"center","justifyContent":"center"},"children":["$","div",null,{"children":[["$","style",null,{"dangerouslySetInnerHTML":{"__html":"body{color:#000;background:#fff;margin:0}.next-error-h1{border-right:1px solid rgba(0,0,0,.3)}@media (prefers-color-scheme:dark){body{color:#fff;background:#000}.next-error-h1{border-right:1px solid rgba(255,255,255,.3)}}"}}],["$","h1",null,{"className":"next-error-h1","style":{"display":"inline-block","margin":"0 20px 0 0","padding":"0 23px 0 0","fontSize":24,"fontWeight":500,"verticalAlign":"top","lineHeight":"49px"},"children":404}],["$","div",null,{"style":{"display":"inline-block"},"children":["$","h2",null,{"style":{"fontSize":14,"fontWeight":400,"lineHeight":"49px","margin":0},"children":"This page could not be found."}]}]]}]}]],[]],"forbidden":"$undefined","unauthorized":"$undefined"}],["$","footer",null,{"className":"footer","children":["$","div",null,{"className":"container","children":[["$","div",null,{"className":"footer-inner","children":[["$","div",null,{"className":"footer-brand","children":[["$","span",null,{"className":"logo","children":["Oxi",["$","span",null,{"children":"DB"}]]}],["$","p",null,{"children":"A fast, versatile document database."}]]}],["$","div",null,{"className":"footer-links","children":[["$","div",null,{"children":[["$","h4",null,{"children":"Resources"}],["$","a",null,{"href":"https://crates.io/crates/oxidb","children":"crates.io"}]]}],["$","div",null,{"children":[["$","h4",null,{"children":"Docs"}],["$","$L5",null,{"href":"/quickstart","children":"Quick Start"}],["$","$L5",null,{"href":"/queries","children":"Query API"}],["$","$L5",null,{"href":"/server","children":"Server"}],["$","$L5",null,{"href":"/clients","children":"Client Libraries"}]]}]]}]]}],["$","div",null,{"className":"footer-bottom","children":["$","p",null,{"children":"OxiDB v0.18.0 -- Built with Rust"}]}]]}]}]]}]}]]}],{"children":[["$","$1","c",{"children":[null,["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":"$undefined","forbidden":"$undefined","unauthorized":"$undefined"}]]}],{"children":[["$","$1","c",{"children":[["$","div",null,{"dangerouslySetInnerHTML":{"__html":"$6"}}],null,"$L7"]}],{},null,false,false]},null,false,false]},null,false,false],"$L8",false]],"m":"$undefined","G":["$9",[]],"S":true}
a:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"OutletBoundary"]
b:"$Sreact.suspense"
d:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"ViewportBoundary"]
f:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"MetadataBoundary"]
7:["$","$La",null,{"children":["$","$b",null,{"name":"Next.MetadataOutlet","children":"$@c"}]}]
8:["$","$1","h",{"children":[null,["$","$Ld",null,{"children":"$Le"}],["$","div",null,{"hidden":true,"children":["$","$Lf",null,{"children":["$","$b",null,{"name":"Next.Metadata","children":"$L10"}]}]}],null]}]
e:[["$","meta","0",{"charSet":"utf-8"}],["$","meta","1",{"name":"viewport","content":"width=device-width, initial-scale=1"}]]
c:null
10:[["$","title","0",{"children":"Downloads | OxiDB"}],["$","meta","1",{"name":"description","content":"Pre-built binaries for oxidb-server and oxidb CLI. Statically linked on Linux (musl). No dependencies required."}],["$","meta","2",{"name":"keywords","content":"database,document database,nosql,embedded database,rust,json,sql,full-text search,vector search,transactions"}],["$","meta","3",{"property":"og:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","4",{"property":"og:description","content":"A fast, versatile document database."}],["$","meta","5",{"property":"og:url","content":"https://oxidb.baltavista.com/"}],["$","meta","6",{"property":"og:site_name","content":"OxiDB"}],["$","meta","7",{"property":"og:type","content":"website"}],["$","meta","8",{"name":"twitter:card","content":"summary"}],["$","meta","9",{"name":"twitter:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","10",{"name":"twitter:description","content":"A fast, versatile document database."}]]
