Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C434E606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGH5Fn83
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3168110FFBB;
	Wed,  9 Dec 2026 07:21:35 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 467C310FFB2
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:21:28 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so317603f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796800886; x=1797405686; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RWvYHeZfbUv/A2+I38cMTwfh4TwUqGuWBbVNKchBzA0=;
 b=FGH5Fn83/d2t7S6s6VxAnv6EOvoatZkdA4AsQFLPU0afGBP39pMwLDQiudGfyEIg6F
 RO7xljE2zLAmNKX9VK8H7xXTw16+3PTvtxZjZ2k5WXfaU8xFi3dsvvMFzUWxA3x9U1o2
 7LJ2StsRp06qTo3SD6IuQNi3UHpgGAtIXtDpQhjW9XC07X7EJsTLhczFo86bVV5MftSq
 B822txW47LVz+84CkvnvfiyvSVHBN/EzLZFR2204mp/9CQPbZDeqlfsmCWFA4PKbzTRQ
 PV56rMXHjqAXlRQrXUOfLLTrANmfrs//OP3DMEKOFuSa+gpomASjZahULAV8CO1zcDSY
 LDcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796800886; x=1797405686;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RWvYHeZfbUv/A2+I38cMTwfh4TwUqGuWBbVNKchBzA0=;
 b=GO1598RJEd5qX5n0aYbf55QUGD3yIU0ifSJCeKJRkblddgYloq8ZgNn+JX8/stR28D
 cAfhWUGEQ91oyQ/l17/z5dl1whFW/6ez1uNoj0KVbgf0laGZ0ivBKSIj0y3zFQCV5mPk
 ksosesTQjFtQW2d4i7J5nugsid2lXE0v8VPqcwR4eRgvn9vhSfDSnT4aeqUHX8Bp7BiJ
 r/TFKCK+5BTBUJu6y+EyZxR0QZ1XQsHLBzaQDQZhUWoYwsT2qLB2P5frtuMIP4eUTf4U
 C4kTQzjHVlLzqNlvaiVUSQ05klZfOKm7e3sokVBPFu1euLkLh2LuIar3SeEFL6q02cun
 Lcxg==
X-Gm-Message-State: APuU4Z/RLao3mX1I4fadS3QssQEVaxfKvhnYdx23zr4nYTPiNicyDW4m
 FfqfAJLuFWvHN58aELKi41Ercu/ASllugozO6i5EonwM+Fu3axH7UkqK
X-Gm-Gg: AZFdTZc+K4Wd30Q40Gz/LM5u2mSH/zBRNcQ1i5jjbaCj78e2B2emk/660zTPy9vrepE
 vh0dfOgd5Qnd/fw+W+3EwLMIqanRGFWicfAsy8ixjDWiwqja8LEg6rCsbR+2jZ+/fySuWSxdW1j
 b5UpU67t+x7UzvO8bMEemaSrSopkSbNZ8U6vX9LZSQITcHYSXT4oVCHqn1VRWvJo5FRiYnzZnEx
 McGnrh0hiNLnaYIdTrRMQ2/YvMl+9TzfVN6O29NXCpytiMOxchGJ1nYZDDSWy8iBxdKDsZLQJmJ
 sN8DjCV/S2Koo9YflSyosGDUnCLgHHegP2e1NcYOtTypa7JkhAuSoC7wHzjiNetmInLBVfKbIPL
 qg/KnvCIgOweesnDVtCisWHXQqPN3m10cT3wwyk2Q/70IbP+umiq7PMWyriQPKQjhaUVp0kYlmt
 ayoDDeKXjtKJAQFVNthGFa66m8amVmrFA3Ztr5CRH00QXxJEfU0p4fGKg9K05G+4gLXVKX6OEoT
 EN39hcxrlym+PUN+gSqY+oeXX52EYxUXLap69gNsPJ45nqNSpGJyo4M+6h07r6YvHLALrsevZjK
 IX1Iq25uRltHESLBAMDKF1pN+QHcS6fZFUaTi3th5pdIPNTaEinRQGwMybM=
X-Received: by 2002:a05:600c:3545:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bc0ed341a9mr33546585e9.31.1796800886275; 
 Tue, 08 Dec 2026 23:21:26 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm4376523f8f.52.2026.12.08.23.21.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:21:25 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:21:02 +0100
Subject: [PATCH v2 1/4] drm/vkms: use the gamma LUT of the state being composed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-lut-v2-1-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
In-Reply-To: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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

