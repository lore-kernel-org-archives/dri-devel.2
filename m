Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E707D606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UB9qCG+c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A8FE10E02E;
	Fri, 11 Dec 2026 03:24:41 +0000 (UTC)
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com
 [203.205.221.233])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7506710E02E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796959469; bh=AVOBLBWOm8XgxcgpGBvblMVihz8JLIg9u1yvw93bglc=;
 h=From:To:Cc:Subject:Date;
 b=UB9qCG+cRHp+29zPmWjTO+UmJXQRCu6QwQzmOxiEKj36JjqGG6A8QlwgWJxhzOsSw
 gnmAwAfgJv9VcPwR1Tq/xTIEucfwk7fz2oAKg0pUgTPMjsqpDw53HXvTnYK/pAsrI9
 93T/pR+0+tDYv/H3n+60PhbS8NjYnMmQwAcw0w/U=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id 61881808; Fri, 11 Dec 2026 11:24:24 +0800
X-QQ-mid: xmsmtpt1796959464tzsykyc8k
Message-ID: <tencent_79CEAC82BF4708EF9E927FC55007C6773E09@qq.com>
X-QQ-XMAILINFO: OZMlMiGBv3y9S/SRlkh+bjghK/5AxBnpTwvVDe5k5X/Lmd9R8QAFE9xfhuvyNk
 jRaG3DhCNiat9V2e3ms6t8W7NEQHuQkm565RKSPIqKDBPgvb5KhLCAerMtDd+d5l+5Sv4nRg6uJ+
 5QITFDKbwq+kmkXAJ964oOlbotIIupfk2XjmZoBRuvD67Hk8OqsPollg7/q3sIPX8HQQC9UDJSHK
 E1xTn+O2TGzoFF6aTl0b7FcUTSr54rARvICCku8vBOfGeRSoYX6Rke3HoA19sqnyG25+YQjdPstl
 lu1fOFocs9Ny9Tew75wTTDvSzU/jkk1tQh5gaobWvg2G9pHVkdPdXXqGj/KxRp6zFtemXQPlS3dR
 NXE4ii7oUE+tnEWz78NP8EFcyn6rEIVRVO6hl9Qstm4QDgkpw0jci0uo+muLQnG+pruYU+2+vUvF
 KEvTweErdUrK1RAUrgSLwQPbBD0mwNNNPwgib6Pms3ShrvNlVMH4J5obaIPSH9k43ptkxnIPrJhJ
 GUtN5wyJm5IMvxPTf3pk507RUGmeDlYLuMvwEmMaP9+3hFpXf3+skUA2FW2xwGzfDvHEVmRVgAdM
 9n243N2gVXlU+A2vYzxJQB1t+lnrQiSGkg8vEbqxd4NuI6OEBZZ9i4sXRJX/9A6TLbIdlrQKjJSO
 OLsaLzbbj/7RUEIl7MzNN8d1Ry34d3rpdfe3Ax6FrYiKfYnomSWNbcSE3VQM7mE8VR0GXikHLGfg
 xw+UwcGr5PnIynUKjYbvJBGTWI/1zD6mmF27XQ3WyTgIbEH3jMusrlc0G3sB89ZLT2U02mtEWPBY
 Fn7PS6UNlpU541RZNK5cV2rQCSJRMaTFpt1/aGGQmJahsw4KxIQc8cR4KS3r5JEpfkhI6ia9DTVk
 EeolUd3M7xzp7aOyNlGrmd9uEcU2Ystgnmb7TaLsxMk4KWe5YI97UYSpx2+RuI1FHH4C+I+r49cK
 zZ0qb/CGIBAjpMluiGvbKrGQnMOKzxfEMy+x9y9Bmcvt9DljAA2lEd3cGFbiHCGw1M8uUd5YOoLg
 Snq/CfTttMZWkPF8hYToNXWCZNbiNfyend+0s5uA==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, airlied@gmail.com,
 simona@ffwll.ch, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org,
 danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, rydberg@bitmath.org, deller@gmx.de, 3066883572@qq.com
Subject: [PATCH v7 0/6] Add VIEWE 7" JD9365TX MIPI-DSI panel support
Date: Fri, 11 Dec 2026 11:24:24 +0800
X-OQ-MSGID: <20261211032424.1848-1-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series adds support for the VIEWE 7KF82 7" 720x1280 in-cell
MIPI-DSI panel based on Jadard JD9365TX (2-lane video mode), plus the
I2C touchscreen and I2C backlight MCU on the same FPC.

The programming model is not the same as panel-jadard-jd9365da-h3.c:
page select is 0xDE, unlock is 0xDF, and the lane setting is 0xCC.

Tested on Raspberry Pi 4 and Raspberry Pi 5. The dtoverlay is not part
of this series:
  https://github.com/raspberrypi/linux/pull/7633

Changes in v7:
- Rebase onto v7.4-rc6
- 20ms delays use usleep_range()
- v3 did not build on drm-misc-next (of_drm_get_panel_orientation).
  v6 and this version call drm_of_get_panel_orientation()
  https://lore.kernel.org/oe-kbuild-all/20261125220244.8Pj15HWb-lkp@intel.com/
  https://lore.kernel.org/oe-kbuild-all/20261125235231.H9Nhpv9l-lkp@intel.com/
- Recipients taken from scripts/get_maintainer.pl --no-git-fallback

v6: https://lore.kernel.org/all/20261125102130.256-1-3066883572@qq.com/

Thanks,
Hefei

Hefei (6):
  dt-bindings: display: add VIEWE 7KF82 JD9365TX panel
  dt-bindings: input: add Jadard JD9365TX touchscreen
  dt-bindings: backlight: add VIEWE 7KF82 I2C backlight
  drm/panel: add VIEWE JD9365TX 7 inch DSI panel
  Input: add Jadard JD9365TX in-cell touchscreen driver
  backlight: add VIEWE 7KF82 I2C backlight driver

 .../bindings/display/panel/viewe,7kf82.yaml   |  67 ++++
 .../input/touchscreen/jadard,jd9365tx.yaml    |  63 +++
 .../leds/backlight/viewe,7kf82-backlight.yaml |  46 +++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |  21 +
 drivers/gpu/drm/panel/Kconfig                 |  11 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-viewe-jd9365tx.c  | 359 ++++++++++++++++++
 drivers/input/touchscreen/Kconfig             |  12 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/jadard_jd9365tx.c   | 352 +++++++++++++++++
 drivers/video/backlight/Kconfig               |  11 +
 drivers/video/backlight/Makefile              |   1 +
 drivers/video/backlight/viewe_bl_i2c.c        |  83 ++++
 14 files changed, 1030 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
 create mode 100644 drivers/gpu/drm/panel/panel-viewe-jd9365tx.c
 create mode 100644 drivers/input/touchscreen/jadard_jd9365tx.c
 create mode 100644 drivers/video/backlight/viewe_bl_i2c.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.55.0.windows.5

