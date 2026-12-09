Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6065606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIB4lkJP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B4F610FFC9;
	Wed,  9 Dec 2026 07:29:05 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1885F10FFC9
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:28:53 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so380017f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796801331; x=1797406131; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/nhhgEb2OIg/VjU83kgisY6lCq7wkq8KHmfPsCyDjkg=;
 b=SIB4lkJPM+jFayPYFcfzOwcPgRrnY4MW+7cpmDc2mdHpcnH0LHUHoHSH0/G8ILjx0g
 5ueq8X8M5/GL408hb3sfvB2mfxmU9XGONctHCmZFPZAWRMzUpfze6RphIYU+2l/vXb0d
 6cC1xB5KUV1WQQG5wq/xKPTR7A4LnzDVy4kkv26hWw43gI/fjHU16EpZ3EkOh/JwlKWj
 WPmRDq8JpfADwiIlVAUdsINynjUIbM61evQHqt1/5yXiaUTzl7sYw4Kmhz/VutkvMBmC
 Xd0fPjiVvalW7vyhZUvJtyP17NNNeTQ/d6oJ7hLFTuTniFIyIcTDaaJFVAtLsBic+47W
 RT9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796801331; x=1797406131;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/nhhgEb2OIg/VjU83kgisY6lCq7wkq8KHmfPsCyDjkg=;
 b=NhI9Jr9AX9Arpe6DdTAUpU2ZGTYGR65iarpZrWgDeRbhPMDRYZIx8rDeIaMkADHiQl
 Th+GNZJOz7QygVJXNHgEnZSxDC6U5ICaiB40dwgFGDkOe3AovH4tDtcLsZFoa5s4b6Ww
 IBvVs2G1P9CS07OwBuBE5mZQTiCu481feNc5c9nq61dGf15K4i3Wmop24HnaeHCO8HwI
 M8LhuDVjh5x3LCfekpfd/RHQA6ZE8AndXBXmg2WxP1ANJn0DBsx72OOi1UyyxQ88eRr1
 m0tJU5I0rs6PELgdFOkU9Sh4mIF9nwhxLd9vSn18YWF9jSwt+ZUgm5Otbl+b3VGyrqHp
 dyZQ==
X-Gm-Message-State: AB4q+uGMPfVPDGPaD+QktKIADXVWhgwVfo2ochV4NQPA/vwOsOn3fjrT
 Z9zs2qBkOmoP3yl1nM794tsJm+YR47aj/VlkGtlIgnPYQMMTOGsGBQZY34Paj/5VniA=
X-Gm-Gg: AZFdTZfQomkfKp2J7j0Ppj1j1JvD6U2CeiK0aDP0BPEUFmDvSEm3aUDGQDXG3pT04Yr
 eXfU2BkiO9ZQ1UrVFuUS5UBIMtV8WOVm9U51Pa7LoojtOtBlNtH2CZg35v5t9ZyTAdB44bI4F4C
 vc+glUCsXs1bnwllLcopRUwGPHZ+QAsNEcNFkNR6L2/fU3lRBAoTcn8kBril5NQ/UTc2E1DUgSR
 cGS1mqU0W8z3cJe/V1QWq4pbNSTxegDG5/0dqsGcBwhLR+noyali2qIFjsfTZWCu+5pAERwlLOZ
 KitdRYpB4QaRdUBDGNGuaYuKrELLigbPtX4JRSCItSNXoElpuaaR0HDp0Rwm5tCZXPxBOH3ULVV
 BE1gkyYnjOebb7tV5seiTDcUep9z+agKwIjxn6fcbwZMDDoRj9Qb2aWza5ucBqpdDg+n6tddBq6
 S16SukaNns2BzuDqDpseV7hmPJcXcUy/XH9EXC1/qzHhJdxOwFiobfda9uzJPju92HIytNhKHPY
 +hf4T84B8dTQwrTnfnm9aZI5doj58Zc+3XN7MWCjqBHefOygCOiA5EeAeBTwnJn6N4qLgo7MRhF
 cA5q8OhJxsWiCMMEsm+5HseO9yqdP0i3uCpYrw==
X-Received: by 2002:a5d:5d89:0:b0:4dc:aa9a:aedb with SMTP id
 ffacd0b85a97d-4e04d624ed2mr3255974f8f.52.1796801331425; 
 Tue, 08 Dec 2026 23:28:51 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006239sm4104600f8f.33.2026.12.08.23.28.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:28:50 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:28:34 +0100
Subject: [PATCH RESEND v2 1/4] drm/vkms: use the gamma LUT of the state
 being composed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-lut-v2-1-38e1ed2ce47c@gmail.com>
References: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
In-Reply-To: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The worker can fall behind a commit, so crtc->state may be newer than the
state the frame is built from, and the frame would mix planes of one state
with the LUT of another. Take the LUT from crtc_state->base.gamma_lut.

Clear lut_length and channel_value2index_ratio in the else branch as well,
so that gamma_lut is either complete or entirely empty. Nothing reads them
while y is NULL - apply_lut() returns on that - but the next patch
decides whether to rebuild its table from lut_length alone, and a non-zero
length next to a NULL y would have it build from a NULL LUT.

A zero-length blob takes that branch too. It used to leave lut_length at 0
and channel_value2index_ratio at drm_fixp_div(-1, 0xffff), which nothing
read either.

Fixes: db1f254f2cfa ("drm/vkms: Add support to 1D gamma LUT")
Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_composer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 7a6a7875520c..c0c36768ee2e 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -696,6 +696,7 @@ void vkms_composer_worker(struct work_struct *work)
 							  struct vkms_crtc_state,
 							  composer_work);
 	struct drm_crtc *crtc = crtc_state->base.crtc;
+	struct drm_property_blob *gamma_lut = crtc_state->base.gamma_lut;
 	struct vkms_writeback_job *active_wb = crtc_state->active_writeback;
 	struct vkms_output *out = drm_crtc_to_vkms_output(crtc);
 	bool crc_pending, wb_pending;
@@ -712,19 +713,22 @@ void vkms_composer_worker(struct work_struct *work)
 	crtc_state->frame_end = 0;
 	crtc_state->crc_pending = false;
 
-	if (crtc->state->gamma_lut) {
+	/* crtc->state may be newer than the state this frame is built from. */
+	if (gamma_lut && gamma_lut->length) {
 		s64 max_lut_index_fp;
 		s64 u16_max_fp = drm_int2fixp(0xffff);
 
-		crtc_state->gamma_lut.y = (struct drm_color_lut *)crtc->state->gamma_lut->data;
+		crtc_state->gamma_lut.y = (struct drm_color_lut *)gamma_lut->data;
 		crtc_state->gamma_lut.lut_length =
-			crtc->state->gamma_lut->length / sizeof(struct drm_color_lut);
+			gamma_lut->length / sizeof(struct drm_color_lut);
 		max_lut_index_fp = drm_int2fixp(crtc_state->gamma_lut.lut_length - 1);
 		crtc_state->gamma_lut.channel_value2index_ratio = drm_fixp_div(max_lut_index_fp,
 									       u16_max_fp);
 
 	} else {
 		crtc_state->gamma_lut.y = NULL;
+		crtc_state->gamma_lut.lut_length = 0;
+		crtc_state->gamma_lut.channel_value2index_ratio = 0;
 	}
 
 	spin_unlock_irq(&out->composer_lock);

-- 
2.56.1

