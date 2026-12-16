Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038E060A6F62
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Q8ilMm2e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FA8B10E1E8;
	Wed, 16 Dec 2026 08:04:12 +0000 (UTC)
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com
 [162.62.57.87])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DD351124B1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797408241; bh=GiupTwCdANvHg7jW6g8z0TQ9cVIedof4GN4YtzHx7Bs=;
 h=From:To:Cc:Subject:Date;
 b=Q8ilMm2e4cGxHFxSdEODkRmFlSASipk2Gvd20ZEDduYpogq79OzLpKaMgKvHH0cs3
 J+ZEM0LLIbRLcOhV2NV+fPIXgbnVl5MnrnP+rMy2iH8KGS742YWZPTw+mBAO0tLvOb
 4j8wgjMUPrMAqnOngoF03XWEIZvvKoaPSUaRibs4=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id F810AB2; Wed, 16 Dec 2026 16:03:56 +0800
X-QQ-mid: xmsmtpt1797408236tsqjsibkw
Message-ID: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
X-QQ-XMAILINFO: MJ0+tmJFGEX8F3sma4s67jrFVTN+FQPUDY8+ZAIVgeuVSfhzYLUnEHBIg3cm+P
 4QOB5MsaPNFMeId1rrT/wIy7P9SZf/TLOf61FPneIEzH6+jcgLwiF9I2QpXaiPN4zoaDhoP+v8R2
 QRC2tohB7D/xoShZ6R4pKQ18VLrguU6TDFdx1G/9qn/fp04Q22B1aMN+R30Hv6Lvl/Ii4GOgs3bQ
 3C+YuJ86rsS7QKHebamnA5B5v0Q+WjOX7vw5tH+EHWfruyb6SHlg8WmOql15E+HhLxtAY05dfs/U
 3oiHl5s6wTYctYMtvUmJRiAqaO0Do6aJKqhVd0uILmTx944vQ21J1qnL4TXqaDSeiG191lxvG3dv
 cPS79Ydyr0GhHochZDMFDXtKKqR1scNKOILhJg8I1WSGMCFO6VShEbU+Sa3dQ2v20Wo1Pd7bDQsH
 RegGWXjRFhsv81lecn6EdWJvB2pFcnYdLEdMpWVCEAxhkcZ+GfM4IpD3zzwDgEXWhBpFUNypy/VP
 SqBFnI5d/QEHJK9Hohc1VlThmTxINqFSX6YQxB61R1yRgyx7hlAEg/yCtdhgYNckoIjBMGzGLfd0
 ejXYbGLmeI1MNi3kFYLmbPC3TcVK4hQR58P7ECI55qeuZt+mgexixTkrYrlwymcM6cq1v/icMhK7
 bfWbeFe67YocvABYyy+CItizlDTY0wX3ZYinJRN8UDjWBqxg6eNBOZaTx3Bv6Nz7N8IGmTB2cPJK
 N1/FHG6cd0bzRQ81iIgBB7QSx2DIvbkG4yuvteC9Mgnt82jUeUz4G5Q9+zryO4Pgw0Xz9vxRYVE3
 tQ/eF5JyPRJ3PJCFOGODeT6Dkm5NJC+bGcK5dMI3U0F6CdeQ4ARN8lZBEpzDffwB6sktsicwcfTp
 c9apV1d7485kUyDB4wNAdN9zvdACze9AUgdbm7dtRMELuyV+L7/pjiduWPZY17hVvXEMTQSA1t1/
 D1H5/Qa0OrNKOlimpOg8XboHygWBcVSgCyvwfOtZ2J1CW7KLE29qHstNhUt5LIHpslaJNIGGn9V0
 rWVr/Uo4jrql/Q8D+IJSCwu7KD+0NWVygIzn/HN3o1MwJRWswp
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org,
 danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, rydberg@bitmath.org, deller@gmx.de, 3066883572@qq.com
Subject: [PATCH v8 0/6] Add VIEWE 7" JD9365TX MIPI-DSI panel support
Date: Wed, 16 Dec 2026 16:03:56 +0800
X-OQ-MSGID: <20261216080356.772-1-3066883572@qq.com>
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

Changes in v8:
- panel binding: do not require port (Krzysztof)
- touchscreen and backlight bindings: drop '|' on description
  (Krzysztof)

v7: https://lore.kernel.org/all/20261214-big-sage-hyrax-bccb71@quoll/

Thanks,
Hefei

Hefei (6):
  dt-bindings: display: add VIEWE 7KF82 JD9365TX panel
  dt-bindings: input: add Jadard JD9365TX touchscreen
  dt-bindings: backlight: add VIEWE 7KF82 I2C backlight
  drm/panel: add VIEWE JD9365TX 7 inch DSI panel
  Input: add Jadard JD9365TX in-cell touchscreen driver
  backlight: add VIEWE 7KF82 I2C backlight driver

 .../bindings/display/panel/viewe,7kf82.yaml   |  66 ++++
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
 14 files changed, 1029 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
 create mode 100644 drivers/gpu/drm/panel/panel-viewe-jd9365tx.c
 create mode 100644 drivers/input/touchscreen/jadard_jd9365tx.c
 create mode 100644 drivers/video/backlight/viewe_bl_i2c.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.55.0.windows.5

