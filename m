Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53253606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvtIQTsw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B92A410E246;
	Tue,  1 Dec 2026 04:34:16 +0000 (UTC)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 957DC10E191
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:34:10 +0000 (UTC)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f0213202fdso58043515ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796099650; x=1796704450; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BeDgQem4PyEOkNNWtTfQRVw7904bAA3r4Wy4RmjlnX0=;
 b=YvtIQTswdmOPUzSOvYfn1W+rmTiZW5AwlZg2nqBfWgCU0t3dQdyO43YKMN7/79cRtS
 qTkg4CkHaxifcjB133cwMJDqJwgXmK7iSBck3gxVnv3PsI3Q0f6Em92Ldm7eELKcRsCS
 S5YynPKnnQQxVxQ7m7erwsF+5tnzHhZJjY4OQh5GgZBQZI9b981ounvQlTAsjXvhuezo
 REgM8Q+ovaElu77sMcL1VeFt6IwJUSsbOWfPcbff3VRkyLqCnt3LjdC3iL6+5q3eNNzF
 8NsGJv/74EprySd1vpy5kujN0+P1aFSKqQdmC+e+u4DxJq+YixrtSVcLo1Ot569co1lj
 axWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796099650; x=1796704450;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BeDgQem4PyEOkNNWtTfQRVw7904bAA3r4Wy4RmjlnX0=;
 b=b4vKmR+NFbUtsI1FhqmbLV7sGZXDoWjYY19TG3Dt5EoaFKqdcnYjq2gt34hMM3J1uo
 7Awig0eNjPSTsTFQFJU6jc/4t44pxjxZDxl14uxC6ka8SdKPJFOaQEVw5mHstHA/OBfc
 rhOI/WYT+ydeh4eYuUkkyJZoP36D3wRzExzSKAOEq9RmVQH/oNA0O3NI7DtSgALjINfO
 LhBsdPYLwi+F/8ALPMYESo4AK20IfSrPeA5lIDSce5/vhf5EdIIjlJhEl156SWB0JI96
 aClnuisQoYceE89rbD3bwGiP5kaH4ou35t7wfuu3jizKEB1SRftTYw4gEwQwjjMCrJ28
 FWPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFy1ZHJEj5QB5jZmhti+8SiqZO9W4yGSZLrwUJrPESTzxwAfzgCBR3ApIjhF7UPXZZ0wDNpk6zScrc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+VKIoI5FxVglucyLz2hnJihvXutf8J2OPWopN3izhq1gPlvSUT
 Msb8NY/VklEH/cVvTWf7+9W1OQ/L+mS2/XQiBL9PbqzobSDB4pbVcAjq
X-Gm-Gg: AZFdTZeyNIl1OZQDrv2IwU/+l1HB9Vx04FJ1y0QMnz+7noe9iSfg+koIf+oD5tfLVkl
 /W8PC9iL5h2MH/q3V7i83V/zsVa1FEP9dphZbFXOQzs1lAJOumVQg/9rwgnzdnojMIU/48oIVA4
 Oms5G6vb43W15nfHj5GnLi5WNJi1rdmDmFylygJX2BgVNJ6ljeCo9iMMf1MJn6vPAAwJwKU2wUa
 RyM2cgsKWMoJc+s69o7XUCaYs25iFjpw4qXXLhtGrMvcfhOsqF6+Phvdsaoq+iHhgKlNyOUaMg4
 Mj/Z7P/9nmZM4Qpf8MGpA3dNjDMNbIwzRZwgu0RovUPqIPWQf6or+y37Fo7f27wiXZw6/heWsw2
 p5rzj0erVHeI3oo28Zou9ir3OH/NYVPTO2UxPYeqd6lDL4Cthjz9u82hDvxkJnwBbne0ceQkQEn
 HjkUW2ikvzwyctyrL8Nq/m24O/QxZtfZLf69eCB+KrJNndNF87CM8UkEEZXG6PEUfZdSE4n5+On
 aaawK54U3XshE7vG/BdQFLDD2Oq3auj+k4eI9dUAWGyVFS2/eJsVGw1F0XxuKxcCwMPgatFbjy1
 cicGm2QxlzbiyDsqGZbsIVlZZkikvHaMMS+4ObnSSIkGBWFRIKiFT3nn39ev0zcOn/7RBxtx4Ne
 63y70Pw/NnKxvxHQckr/JYiy6rabi1i07dGC5lb59om5vJGgCmwwUB9vgSM5CiJU=
X-Received: by 2002:a17:903:32ce:b0:2e9:7ff5:5459 with SMTP id
 d9443c01a7336-2f03f17d17amr405275745ad.15.1796099650086; 
 Mon, 30 Nov 2026 20:34:10 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw.
 [180.177.145.62]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f191464sm180000515ad.1.2026.11.30.20.34.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:34:09 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, dianders@chromium.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, hoegeun.kwon@samsung.com,
 human.hwang@samsung.com, dh09.lee@samsung.com, treding@nvidia.com,
 andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 1/2] drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
Date: Tue,  1 Dec 2026 12:33:56 +0800
Message-ID: <20261201043357.2064027-2-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201043357.2064027-1-hungen3108@gmail.com>
References: <20261201043357.2064027-1-hungen3108@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If s6e3ha2_disable() returns an error from mipi_dsi_dcs_enter_sleep_mode()
or mipi_dsi_dcs_set_display_off(), drm_panel_disable() skips clearing
panel->enabled and s6e3ha2_disable() also skips updating
bl_dev->props.power. unprepare() still powers the panel off, but the next
drm_panel_enable() sees the panel as already enabled and does nothing,
leaving the panel dark.

Log any DCS command failure, continue with the remaining disable sequence,
and always return 0 from s6e3ha2_disable().

Fixes: ed29f9426d9b ("drm/panel: Add support for S6E3HA2 panel driver on TM2 board")
Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
---
 drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c b/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c
index cede897ff69d..3a90b83002e5 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c
@@ -504,8 +504,13 @@ static int s6e3ha2_disable(struct drm_panel *panel)
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
 	int ret;
 
-	s6e3ha2_call_write_func(ret, mipi_dsi_dcs_enter_sleep_mode(dsi));
-	s6e3ha2_call_write_func(ret, mipi_dsi_dcs_set_display_off(dsi));
+	ret = mipi_dsi_dcs_enter_sleep_mode(dsi);
+	if (ret < 0)
+		dev_err(ctx->dev, "failed to enter sleep mode: %d\n", ret);
+
+	ret = mipi_dsi_dcs_set_display_off(dsi);
+	if (ret < 0)
+		dev_err(ctx->dev, "failed to set display off: %d\n", ret);
 
 	msleep(40);
 	ctx->bl_dev->props.power = BACKLIGHT_POWER_REDUCED;
-- 
2.43.0

