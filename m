Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C12E606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgqQ23FY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EA20112D84;
	Thu, 17 Dec 2026 08:05:10 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 305B2112BCB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:20:19 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc1bb3e785so35785e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797448817; x=1798053617; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
 b=DgqQ23FYWB6mBVGrH3+RsZ2TltFxmf/q3en3K1WBr2/q37CLFX8Ftkq9ejHK2Rh9To
 851wY6fmrkgiMV1RMzK+J8v33YuM6MxrukxJSxd5aojuxJOkGvWLL7A0thZ9Nvh/Rl+h
 KdWgzRdYi23/Lw0H32pazDPmpV47/iEPbaLL4nU+PSXLjRB5/aytsLZNsnuxqLt4IKij
 a1s89V7aWnS5is2EPlC7+VXn6EC212YZstSdmO92fpL7F66F001Vm0W9SSHOwvxjoyNy
 mlfJmHWDZlLxDpm426A5ER+HlvCXdDHi9a6BHriZQK7kNMp6yhiYjYQT7pEcaa5txe2L
 j/ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448817; x=1798053617;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
 b=OMBcVRecMSrt/mZhRkeaAGjqhZhNaCtjn9rHTBv3Jj5Z93TVFdPVamnllR+R0xSAw4
 1udH6/lTjgPqofp+yaKpIErzxmM42i7Zr55fUxiemxJtNV5m56SixFWTCUX7UWbwg2QN
 jpPJFtcMX8Ok1FMbXwAJizzkrsEYyRwscmOhiW/w0oNkRmJsC6achIRDmpQZQLJMrtND
 7N4WnBzRBdnrEWpMyO/znNcDh6gKbFRzvCPac84pUqfQo+04zHdO25db29kR9kGUzrj+
 b86O9D5XhSmccTaL8uk94ZzWCH48anU1Eq20VhbP0BeaWfSRR2F7byL8XA5E8dS1+W0X
 KgSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFwiEWjjlbBD4UzH9bLZJKRV9Eo6NNPqXIci03J1Ft9CxLGaHGo8arBjOVb9yNqYOOdYpErfrgpfKY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCnxjjIo7vrccn2r06qdcGXfyPJOWIb3O7EJ2BimquwuWTttqZ
 6s2yb7licWJ0wLzmTUNgotTgWkoPBO9Lq3893KEKBAphpx0zRaczOLDZ
X-Gm-Gg: AZFdTZdEmRkT/hh1aTN1EBT3k5Xnm4hP1e/ANJcUY2In7grruMzanP6kjG8ZisxJQyn
 tMNQrRbhT8DrLCDmTLBa5V1cJaUPshKVlHXWPjUeJKzh2ZcUVA7ea3eMfV3DMpUKpfMgEGTjSID
 ceY2z1+ik1Mbj7MyFXWWn1ZgGFPUEYL2Z2OgagcT9W1B7ovs1sTFh2EOxXnVYEdbox7p4ab0j7f
 zx0K96YOJ9OW4ZMcV52JrBs9DQwPts3boxXrFlo8QxaaEuIpeU5RRxD3fie+11e1fivVpQRcNBi
 fk4kdhSzRoXoEZc99WEJhfwO24hSjn1I+E91rer0LkSRASbxtViVaSuPmTTwGU9UE+4/YvkvmKS
 J/qNsM53AY9z544FaAN9eARKjvDGWmeVATo74Q0G1rV76rzcfnn9BFz/xZzf9Vm0KdSe9bkQmNU
 Zhh1eqyfcUjtRPjebfarDbhqtgu3gEfI+2eqq9ZSX+n6a81mtvsJaRRHIxFKolGSc007qQui0j1
 zCM5Uj25JlGVj2fmoC5On+C3An//Tta1VPNTb73nDHbVpg59EH2IrXZDfQ91yuYwIAUPy9WFxdt
 9qCYk2pSCf9/S0L7qNHYLKcBik8L41hpwKAcY168FKgR5w==
X-Received: by 2002:a05:600c:4f48:b0:4bd:92b9:7743 with SMTP id
 5b1f17b1804b1-4bd92d2a937mr73574795e9.5.1797448817446; 
 Wed, 16 Dec 2026 11:20:17 -0800 (PST)
Received: from xes-pc ([94.31.78.122]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790d6esm181582895e9.8.2026.12.16.11.20.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:20:17 -0800 (PST)
From: =?UTF-8?q?Andr=C3=A9=20Wild?= <wild.andre.ae@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Andr=C3=A9=20Wild?= <wild.andre.ae@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH] drm/nouveau: zero new dumb buffers
Date: Wed, 16 Dec 2026 20:18:51 +0100
Message-ID: <20261216191851.22355-1-wild.andre.ae@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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

nouveau does not clear the memory behind a new buffer object, so a dumb
buffer in VRAM starts out with whatever was stored there before.

The fbdev emulation's buffer is such a dumb buffer. Since the switch to
the generic fbdev helpers nothing clears it when it is created, and it
is only written when fbcon or an fbdev user draws. With
CONFIG_FRAMEBUFFER_CONSOLE_DEFERRED_TAKEOVER and a quiet boot that never
happens. Whenever the kernel restores the fbdev mode, for example
between a compositor exiting at logout and the display manager's greeter
starting, all outputs show stale VRAM contents, usually fragments of
earlier frames, until the next client sets a mode.

Dumb buffers created by userspace come from the same function and get
the same uninitialized memory.

Clear dumb buffers when they are created. Before the switch,
nouveau_fbcon_zfill() did this for the fbdev buffer.

Seen on a GP104 (GeForce GTX 1070) with three displays, GNOME on
Wayland, v7.3.9. With this change on v7.3.9 the screens stay black at
logout. On drm-misc-next it is compile-tested only.

The problem was analysed and the change written with an AI coding
assistant (Claude). The submitter reviewed it and tested it on the
hardware above.

Fixes: 4a16dd9d18a0 ("drm/nouveau/kms: switch to drm fbdev helpers")
Cc: stable@vger.kernel.org
Assisted-by: Claude <noreply@anthropic.com>
Signed-off-by: André Wild <wild.andre.ae@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_display.c | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index da07acea6..137aaa706 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -801,6 +801,35 @@ nouveau_display_resume(struct drm_device *dev, bool runtime)
 	drm_client_dev_resume(dev);
 }
 
+/*
+ * Memory behind a new buffer object is not cleared, in VRAM it holds whatever
+ * was there before. A dumb buffer may be scanned out before anything is drawn
+ * into it, as with the fbdev emulation's buffer while fbcon defers its
+ * takeover, and it must not hand another client's old contents to userspace.
+ */
+static int
+nouveau_display_dumb_clear(struct nouveau_bo *nvbo)
+{
+	struct ttm_buffer_object *bo = &nvbo->bo;
+	struct iosys_map map;
+	int ret;
+
+	/* The buffer is not pinned: keep it reserved so that it cannot move. */
+	ret = ttm_bo_reserve(bo, false, false, NULL);
+	if (ret)
+		return ret;
+
+	ret = ttm_bo_vmap(bo, &map);
+	if (!ret) {
+		iosys_map_memset(&map, 0, 0, bo->base.size);
+		ttm_bo_vunmap(bo, &map);
+	}
+
+	ttm_bo_unreserve(bo);
+
+	return ret;
+}
+
 int
 nouveau_display_dumb_create(struct drm_file *file_priv, struct drm_device *dev,
 			    struct drm_mode_create_dumb *args)
@@ -824,6 +853,12 @@ nouveau_display_dumb_create(struct drm_file *file_priv, struct drm_device *dev,
 	if (ret)
 		return ret;
 
+	ret = nouveau_display_dumb_clear(bo);
+	if (ret) {
+		drm_gem_object_put(&bo->bo.base);
+		return ret;
+	}
+
 	ret = drm_gem_handle_create(file_priv, &bo->bo.base, &args->handle);
 	drm_gem_object_put(&bo->bo.base);
 	return ret;

base-commit: 3e35b724b6b352cc8c251014306ed73a968f38f4
-- 
2.56.1

