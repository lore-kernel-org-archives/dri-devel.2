Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD33606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOtcSGNF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D585A10E49F;
	Mon,  7 Dec 2026 03:01:04 +0000 (UTC)
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com
 [74.125.224.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2AEF10E4C6
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:00:58 +0000 (UTC)
Received: by mail-yx1-f50.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so2535706d50.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 19:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796612457; x=1797217257; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iGDpeH6NyPT33rwSa+VL4vHq5+7mTNKlLtUb/wQgBNY=;
 b=WOtcSGNFPFOj9QMcAShIPSIhkuPgIcsN+Kiu2DILrmxFWyusvyE+kb3EmxzBXyUecf
 OpXF4QlGidtmP3no1o6D5ta6oZgZz1PIAN8pSdOs9zUNyUJzCAzAInMjE89mTUiEcoqv
 wlzbXIK/Af5TCV1ey8CW7+YEshAMlFLOSaLNarHHqmtz+rgq0tAMawFFSnUc94MSK47Q
 nGNjo1eaBE1P8xFd/IJYLYQXpl4CFmj9O2dvf4sGVy466ypa2u+1ES28N5Frw3zMdg5c
 vIFRxmJhUhwpsWBxbMKnvhggE6ke4aDYoqZs680IXf64VWb9J+xAq2qRyJbyI1drIWLv
 k8Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796612457; x=1797217257;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iGDpeH6NyPT33rwSa+VL4vHq5+7mTNKlLtUb/wQgBNY=;
 b=t6/106TnJwJM33EJK/HGOh3Z9PXXzFLWqRFFkXuHy57GRtRXVtGE1F1sD4CmXAs9JZ
 I/c6HsW+0hBrF1RKUIJMXAEPsgxOj2l61AU2Ie8W7Kyba06ZKwypc8RXDiYqIaDZl+Gy
 nBW2bKXfC/nxGIWlRG/pPvgsuqWFTI1Rcpe91xIYQmfxZ4oJnsPflLpzGQ4IeurZZ8h6
 +uzCf49IhW7SuKmFII0W+mWdcxib1LBawbAPTdtPZ+TVxBjyWICZspQl+9mL8jbX+XOi
 3p2XhxLHSgOce/1laEbUNNyWwtlqFatrkxRCl24nf6RQDs6yExvOZl7HI0Ed28J4jiJa
 7GGA==
X-Gm-Message-State: AB4q+uErUhF4Z5EFwk71shAUDvHPShjZgRygJRUbP+f+xMxNzoIiGSFf
 +qqjkc2QJfYfkGJbSnrbHHXth9ceSs0wFOvdxD7cVcY9Nx8PrerY9sBf
X-Gm-Gg: AZFdTZcn2q6lhhm3KXde4AFZ55RGAPYg/6JSr4iQr+L6/6Awv/haXAPPSSoAxRmD8Aw
 vcZeBvmx2llbNVhUsIKyTHPl7c5XRSEvHy2umXsm++Tt9hlrXQbBBW7vJ/KMiSdtDeyN7Cb7Is4
 TaaqeXSW08a0ZS9WfCl9l1djJl2nNgEFJIbGJtk+MGW3Rsw11Kr/1Wg14NzCgZQ+E93NBrXA/M/
 geIzlernAVNrVZrxss6Fjx2YQyNy7gLQVbhAiQhP/xAtgGpi02/QsBWfG5onz0dBl63SMhtk8Uf
 KeVw2sknFmbSiBRd1NS5ZefmzRvcLEskz11XBLIYNPQnAWZ2GiloHRRDX19fDOFceL5JmSqk2R5
 zR/tgSBGQZNe2iCSnzVog/x9X6GY6G6dpseOkwx8ME5Tj74ohm23j9EUgQIJtEtJ9W0ay9GYila
 1CXVGpP0eicwR+DcOrtmvkcynxSWsqmXErg8y01e3Ef6DWMK9cMLv4oLLRIBpDpvjhLPqCMqlG1
 lTs56v9I9Xbb3FWdBbWnhnBZUjqll/Yaz5//OHuJeviReXU96rNr0iMsXDAPurttjZcBRMCNilD
 S/LolwV/51sdHZgG4bVujfeHmLHo4iup1RxPUC6rvOtoTE/ODEOSBC3XxjtkMMdHM5+wxMeN7si
 lMrh7VDMcj+lWw4D2QXRFpS0l5gJfEm5kl5jKQ+rKBw==
X-Received: by 2002:a05:690e:4005:b0:67e:a1c6:5f23 with SMTP id
 956f58d0204a3-67f7248480dmr3254223d50.143.1796612457208; 
 Sun, 06 Dec 2026 19:00:57 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67f0cd0378dsm4245999d50.9.2026.12.06.19.00.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 19:00:56 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 06 Dec 2026 22:00:52 -0500
Subject: [PATCH 2/2] drm/nouveau/tmr: fix the units in the PTIMER debug
 messages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-nouveau-nv04-ptimer-v1-2-15ec82782c51@gmail.com>
References: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
In-Reply-To: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2927; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=FVh1Z6S7/BKs99IeYiepXcSoIpquaFXDBAOJtL4mu3I=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFFJPytpu7zsk+3iJrtcps7ZyG3ecD2NZZe17JZ2Cd7
 3OERWJzx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFxzqpCR4b1Pr7XlHt
 GH3XWmd/3VHAMy26xvHpzXqfldb4fBp9P7XjD8FV/yuuG7xpKXSd4MT7LmeG/7+H7Ja4nadnEn1
 jvSJvekeAE=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The input frequency comes from device->crystal or from NVPLL, both in
kHz, but the debug messages label it and the derived timer frequency
as Hz. A 27 MHz crystal is reported as "27000Hz".

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c | 4 ++--
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c | 4 ++--
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
index f42d7abf6ad9..ff068ff7da1c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
@@ -169,10 +169,10 @@ nv04_timer_init(struct nvkm_timer *tmr)
 		d >>= 1;
 	}
 
-	nvkm_debug(subdev, "input frequency : %dHz\n", f);
+	nvkm_debug(subdev, "input frequency : %dkHz\n", f);
 	nvkm_debug(subdev, "numerator       : %08x\n", n);
 	nvkm_debug(subdev, "denominator     : %08x\n", d);
-	nvkm_debug(subdev, "timer frequency : %dHz\n", f * d / n);
+	nvkm_debug(subdev, "timer frequency : %dkHz\n", f * d / n);
 
 	nvkm_wr32(device, NV04_PTIMER_NUMERATOR, n);
 	nvkm_wr32(device, NV04_PTIMER_DENOMINATOR, d);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c
index 7e1f8c22f2a8..b7fc1f25e4d9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c
@@ -62,10 +62,10 @@ nv40_timer_init(struct nvkm_timer *tmr)
 		d >>= 1;
 	}
 
-	nvkm_debug(subdev, "input frequency : %dHz\n", f);
+	nvkm_debug(subdev, "input frequency : %dkHz\n", f);
 	nvkm_debug(subdev, "numerator       : %08x\n", n);
 	nvkm_debug(subdev, "denominator     : %08x\n", d);
-	nvkm_debug(subdev, "timer frequency : %dHz\n", f * d / n);
+	nvkm_debug(subdev, "timer frequency : %dkHz\n", f * d / n);
 
 	nvkm_wr32(device, NV04_PTIMER_NUMERATOR, n);
 	nvkm_wr32(device, NV04_PTIMER_DENOMINATOR, d);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c
index c2b263721f10..a5f09b59f627 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c
@@ -57,11 +57,11 @@ nv41_timer_init(struct nvkm_timer *tmr)
 		d >>= 1;
 	}
 
-	nvkm_debug(subdev, "input frequency : %dHz\n", f);
+	nvkm_debug(subdev, "input frequency : %dkHz\n", f);
 	nvkm_debug(subdev, "input multiplier: %d\n", m);
 	nvkm_debug(subdev, "numerator       : %08x\n", n);
 	nvkm_debug(subdev, "denominator     : %08x\n", d);
-	nvkm_debug(subdev, "timer frequency : %dHz\n", (f * m) * d / n);
+	nvkm_debug(subdev, "timer frequency : %dkHz\n", (f * m) * d / n);
 
 	nvkm_wr32(device, 0x009220, m - 1);
 	nvkm_wr32(device, NV04_PTIMER_NUMERATOR, n);

-- 
2.56.1

