Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33140606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=036sUEwX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F24D10F19C;
	Mon, 30 Nov 2026 15:16:44 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B0F510E4B4
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 00:25:20 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-49465892f7bso6793396f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 16:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795911919; x=1796516719; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cZTO+dIEwPfc+z8dNiYbql6zL5JyfU61IRSRTyJYGS8=;
 b=036sUEwXZzf+AWfe9jDK9SGMf9oGpC1cnW25HhgCaSkCI/uX/GNA50na30yCrerTfr
 yQDM/yeBKZnV5Qi4CKaJqFaZ0Q3KV2ZMjEfsm/623JGBxhjnOVYLA4IGqJnMjxypZLo9
 TYlIJyVol1v55kwIOgv8M0zX8B67uUB8iMxV/GSIpEBMzZhaRS+u0BnxewpjjPqCf+/w
 QGVZNRge6WvsOf8HmGBIejchXjq3ZjXpXhginaFSLDWyPbego/7KuClQzwGczvZJ3OEh
 sknTSvZ97HbcKC7SfXQw/yyClON9QH69CCN6WPDqSCkCvIIMzRPXHiY0ybU4uyGDxhY9
 eLLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795911919; x=1796516719;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cZTO+dIEwPfc+z8dNiYbql6zL5JyfU61IRSRTyJYGS8=;
 b=sHgVCBXPNbWRPEkKLa41rt3XzC3/ACbxYjfxgfsEy7tMrPKtgnyPEEAgbP3dJ8xLkR
 6+JJKrdXuL89EomgS76aW+UgRkFADf0l9bG0WiyghqPG9SfFgUfPGsYLjNp0joJEa64e
 mR6wX+TFj6vYIuRpcjXf/P9+DIX7c1dmXoym/YdkIaqS+0PVG3MrBkyxHsVdlgUx7eC7
 h3pQSPXtUg4wkJ7vWtaS2B43pUwLbnc3/DA/8VPbvsS2lqua/A4NOp6XFKoXKVVwR9oa
 9PntTNiz5PJZi7d5gLKGySuL9MJHeDhJ5DuGc89e45dnL4L9qJni5SUTBltc59U55ID/
 vhfA==
X-Forwarded-Encrypted: i=1;
 AL+hErELJxcNjbgWAr7p6LHVQi1jrGPJ2PHQd5YcqwMyfTs89DY05TNX2ViDlLFFdZxmDTX8Kg7aCAdIY68=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+voE2yVya2a4HJeioatgKoegCxnJNDvdd2zWwvU9YNL6dZh9rG
 tJMp3gMho78UiVERTgz0+SVMSzdSu6Jm67IzSdICBgoaE7onDF9i9RQGOE1rM07tyyymaw==
X-Gm-Gg: AZFdTZcJROwIkgaQv4Uu2jkk8ZGQvDNAAM2O982u1uSiJFz+jAGJMnXWC91F75vStZc
 hBJzAwd3Tbp0jn4fBbOoUTZOb9vvx+PKO6JkV31IxfdLGcpaZfkyPyk0ql90F3NjeGCulXzFeQ7
 heiIYMMaAsMWnDtEGDRc00KsbiDyqxpJI0sTCuw4Zx7QfXhIRs6y5z3pkkzy4uc7ZrylHtly9qH
 ZwsO52Q2n8cy9RTyxMJaAP25SA98G4gLiUpl7B5Xfb+U7nQiXBE4eo9ZyU22p+BPj6XVF3wmKxf
 0w88vmL4rQDVCTNDDOAfLz3gDpC6SLjHshdXzDgS2W+PaHfGuSF3MIJjw0X9BfMLVUsn32Xucia
 Dv8OADOr/Hiu0mUgGjIctH6EKzEkLEMo6c69hXsGD8cT3JG53rdlm/F4U4Y4TW8Ce5mJjMEs0ZH
 4ha/CUa5+R/s1mBW2kbqPzcU3kKvNJL34HyNNKDNN8PvMQKBVJwnq7qTF91iBWDTqNlHTPZC0HV
 Fbw2BX9rZTVmL2aUpd2sV9FCgxBsxOdk7Eabg8GNxaYlfH3mTCfXzFwFnr18cY8ry4EMFEuHBkM
 6vB1403NLGae8hlqyNwgjuYdORdXXyYDZOeOdZzFwEojONF9cD2uZX7Pwbot4ORcjPvDkDJ4/bo
 =
X-Received: by 2002:a05:6000:2b85:b0:498:be72:6371 with SMTP id
 ffacd0b85a97d-4abb27268f2mr36540119f8f.21.1795911918726; 
 Sat, 28 Nov 2026 16:25:18 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm31325618f8f.54.2026.11.28.16.25.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 16:25:17 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 1/3] drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
Date: Sun, 29 Nov 2026 03:25:10 +0300
Message-ID: <20261129002512.993570-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129002512.993570-1-vlwwwwww@gmail.com>
References: <20261129002512.993570-1-vlwwwwww@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The panel sends DCS initialization commands in prepare(), which
requires the DSI host to be powered on and in LP-11 state beforehand.

Set ctx->panel.prepare_prev_first = true, matching the other Samsung
MIPI-DSI panel drivers (including the sibling s6e88a0-ams427ap24).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
index 2178e03e4..a4063a5af 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
@@ -195,6 +195,7 @@ static int s6e88a0_ams452ef01_probe(struct mipi_dsi_device *dsi)
 	dsi->lanes = 2;
 	dsi->format = MIPI_DSI_FMT_RGB888;
 	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST;
+	ctx->panel.prepare_prev_first = true;
 
 	ret = devm_drm_panel_add(dev, &ctx->panel);
 	if (ret)
-- 
2.43.0

