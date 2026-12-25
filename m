Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867C2606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Tx29gSP/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2505D10EA7F;
	Sun, 27 Dec 2026 17:20:04 +0000 (UTC)
X-Greylist: delayed 10948 seconds by postgrey-1.36 at gabe;
 Fri, 25 Dec 2026 19:58:40 UTC
Received: from out203-205-221-252.mail.qq.com (out203-205-221-252.mail.qq.com
 [203.205.221.252])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77EF610E199
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 19:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
 s=s201512; t=1798228717;
 bh=dIzgPNEYh9tXDanhJLNKoe/CKGYub/M9rTyUVZBj+FI=;
 h=From:Date:Subject:To:Cc;
 b=Tx29gSP/NA5vAa/K3MOCyl9lSwJ8wiiZTjNxN0jys1nT9GdNbgaLsYYSU4bB0n5dt
 FxzjixcOeikD6fE4+tRdVQK+KgFPA5IOhDHB6OL5+LbM9hKGDfpclF+WqbIoxjEGdY
 ZHPdA2pQcHcDu/RozrAG7EIro9KazjCG6n8ebL+o=
Received: from localhost ([122.4.102.198])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id DB63326B; Sat, 26 Dec 2026 00:54:54 +0800
X-QQ-mid: xmsmtpt1798217694t67mcodpf
Message-ID: <tencent_E2402EC259496252472EC2C6B0759DEEF308@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoetFqmcQn4/SGowXEssw4el7/OoJrB7aDxr8F976WORbZnvoPCYD
 1QSbywS7m7pUUWNqS0ScZ2l05qUxOwL1oYZuxU9VQwHflD6OG14lOB4N1fhhdgpSnF6N85NL8Vq9
 pp4m8EBaFBuDeQDxbwIRZwKtL2185cJ+FNNaEzTkVRDt+/Fv2hfV6jgnFU4Zc046TDjhrwQqSY/Y
 YTc1/JRcrtm4nwg7odkC0fzXs/TFs9CmVvIU3i4F9QrrXENP8s8NWmeETV63kD5J4jaRvmi5VitM
 HF22Hrus0/3/SVh9LhYV/xW6qNMeXUI3XdMNhs5m++1OJvq1YBnXtEj5IpXUhsV/yntoIwRrcdmB
 AXScley3nMbqgZCBpNhGUwN/Pfd7BAz/pGkXVMwbCToHdO7Yn5v+X9AgFijoZdxcfLLkHbYY1fRi
 WO7sZAr6bc56GgIzaulnFLBdmOykKtYywOrGbjxD63FLZ0Ai013BoxEegKN05pGjIn3yKsS/Q7Cz
 zrkm7i7/i6wXS7Cbu7YGYtsc/1IGtOp7zUh3R7z4JH03JA8DyFPJ71PcGWT673/c8QGJhsKR1MrN
 aWO3z5IlvD6c/WLXmu+Ew9eAwtukTfRW3rWUEQCock3YAW2GxOLiCrj3dTLrmEgx5sIrSkrdTJkO
 KMF5l9jFv7CESkkcpBM3vDX6dhHR4Ar1MGhC58D9IQc6MDgk1zvk0O+eb2kbfjIZ2d5vv/NoYLyb
 IqY5gtBHJseJxoXTzfX8SNTuxi3zhteQp5/rrGHbL3XOGUekLJd0AEuzCUAbzKtQbhqo7LoFiDRW
 tDu2Oynh+aOxj3nZ2D8oerYDcBvQSDmIQFjg9+U/gKTZltjasXTaGtpYYVYXJlZ/eNA7bkpenJke
 UMHZuhZmohg0iIGmF1os43oRrIJHlG4ibjYQTibSWNuFYL7Aoo2oM9qDuG+NcSXmM8UaI691J3iJ
 UYQJQNpPkXIZmCEJd319Z2plW+Gd4smv3EmL6Ucixcc9i7GUq2U4b1FFuC5OfKXwfL6pdnuOwERN
 5uI5/DVXFTQ0mwU9J5wNo2U8/S9Cgsp4wHMlbkNu1liQk6/KVK2NGx2s11+KOpUntaJ36J/Okr7t
 sP73djcbAr3sFIuro=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-USESPAMBG: true
From: Ruiqi Liu <Pnut@vip.qq.com>
Date: Sat, 26 Dec 2026 00:54:53 +0800
Subject: [PATCH] drm/panel-edp: Add ZTR ZTRH140FHD09 (Cool Pi CM5 GenBook)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-OQ-MSGID: <20261226-b4-panel-edp-ztrh140fhd09-v1-1-2eb8f4c99892@vip.qq.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMSw4CIRAFrzLptZ0A8wnjVYwLPo1gFAmgMU7m7
 oIu6+VVbVAoBypwHDbI9AolPGIDfhjAeBUvhME2BsHEwoWYUU+YVKQbkk34qdnziTlv2YqOj3J
 cl1kaIaH5KZML71/7dP5zeeormdqD/aFVIdRZReP7dFelUoZ9/wJHUuSQlgAAAA==
X-Change-ID: 20261225-b4-panel-edp-ztrh140fhd09-f13839658c28
To: Douglas Anderson <dianders@chromium.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The internal 14" 1920x1080 eDP panel of the Cool Pi CM5 GenBook (RK3588)
is not in edp_panels[], so every boot produces the deliberate WARN_ON
splat in panel_edp_probe() and the panel falls back to conservative
timings:

  WARNING: drivers/gpu/drm/panel/panel-edp.c:829 at panel_edp_probe+0x38c/0x568 [panel_edp]
  panel-simple-dp-aux aux-fded0000.edp:
      Unknown panel ZTR 0x0013, using conservative timings

EDID, read over the panel's DP AUX DDC bus:

  00 ff ff ff ff ff ff 00 6a 92 13 00 00 00 00 00
  2f 21 01 04 a5 1f 11 78 03 ee 95 a3 54 4c 99 26
  0f 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
  01 01 01 01 01 01 c0 39 80 18 71 38 28 40 30 20
  36 00 35 ae 10 00 00 1a 00 00 00 10 00 30 3c 43
  43 0f 00 0a 20 20 20 20 20 20 00 00 00 fe 00 43
  53 4f 54 20 54 39 0a 20 20 20 20 20 00 00 00 fe
  00 5a 54 52 48 31 34 30 46 48 44 30 39 0a 00 4c

  Manufacturer: ZTR
  Model: 0x0013
  Made in: week 47 of 2023
  Alphanumeric Data String: 'CSOT T9'
  Alphanumeric Data String: 'ZTRH140FHD09'
  DTD 1: 1920x1080 60.000000 Hz 16:9 (309 mm x 174 mm)

No public datasheet exists for ZTRH140FHD09, so the timings are
deliberately cautious rather than datasheet-derived. The conservative
fallback sets unprepare=2000 and enable=200, where unprepare=2000 is an
unknown-panel safety margin not used by any real panel entry in the
file. delay_200_500_e200 keeps the 200 ms enable delay and 200 ms
hpd_absent delay while using the standard 500 ms unprepare delay used
across edp_panels[]. A shorter enable delay may work, but has not been
validated here.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
Testing (Cool Pi CM5 GenBook RK3588):
- Static / compile:
  * In-tree scripts/checkpatch.pl --strict: 0 errors, 0 warnings,
    0 checks (8 lines checked).
  * make ARCH=arm64 W=1 drivers/gpu/drm/panel/panel-edp.o (GCC 14.2.0):
    0 warnings, 0 errors.
  * patch --fuzz=0 verified clean against live torvalds/linux master
    and drm-misc-next (0 hunk drift).
- Live physical hardware verification (Armbian 7.3.10-edge-rockchip64,
  in-tree patched panel-edp.ko loaded from initramfs on clean boot):
  * Boot log confirms:
      panel-simple-dp-aux aux-fded0000.edp: Detected ZTR ZTRH140FHD09 (0x0013)
  * panel_edp_probe() WARN_ON splat eliminated; /proc/sys/kernel/tainted
    dropped from 512 to 0.
  * 20/20 DPMS off/on cycles via Mutter DisplayConfig PowerSaveMode
    (10 rapid 0.3s-off cycles stressing the 500 ms unprepare guard +
    10 normal 1.0s-off cycles): vcc3v3_lcd regulator verified to toggle
    disabled -> enabled on all 20/20 cycles, backlight stayed steady at
    511/1666, 0 new dmesg errors/warnings/AUX timeouts (dmesg line count
    842 -> 842), and human visual inspection confirmed zero flashes,
    flicker, corruption, or turn-off/turn-on artifacts across all 20 cycles.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- EDID capture/decode, public datasheet audit, patch authoring,
  static/compile checks, and 20x HIL DPMS verification:
  Antigravity CLI (Gemini Neon).
- Independent blind pre-submission audit:
  Antigravity CLI (Gemini Carbon).
---
 drivers/gpu/drm/panel/panel-edp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index f7add22cc..db6589917 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2215,6 +2215,8 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2137, &delay_200_500_e50, "TM140VDXP15"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2139, &delay_200_500_e80_pu100, "TM156VDXP25"),
 
+	EDP_PANEL_ENTRY('Z', 'T', 'R', 0x0013, &delay_200_500_e200, "ZTRH140FHD09"),
+
 	{ /* sentinal */ }
 };
 

---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261225-b4-panel-edp-ztrh140fhd09-f13839658c28

Best regards,
--  
Ruiqi Liu <Pnut@vip.qq.com>

