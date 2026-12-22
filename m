Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C47D606A682
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/0oIf5t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A42DE10F05D;
	Tue, 22 Dec 2026 20:20:29 +0000 (UTC)
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com
 [209.85.128.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E62E10F06A
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:20 +0000 (UTC)
Received: by mail-yw1-f179.google.com with SMTP id
 00721157ae682-8b922b10020so5332687b3.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970819; x=1798575619; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w0wtngF4GbnJwNRvqDAqQ6uTQGYCuDnuomY2DkTWOhI=;
 b=t/0oIf5tsK86IJIUWu/OHtJaz4h8+/8uYAagBAccFd6JdVLZt/kyXb/Pt+ph/Jks6X
 HbDabQ8VIWUhIgywEur7LtjpqhrrkaM5vhJyHFef6XYqxRz0Z9N8JfxumG+bYLZ6UAPP
 Ss5cP/XH1KCCP1/xmfYwhblMlekWNeW77T94MI9ZhG8NitiiwoA1oXnSCAlvqcEWE0Eo
 yg6vrzJ2XklXF0lI4H33s+sJ+K6CnI/IpmQbmJ9Px2UEGrPti5pqxChJMuURZpDIVjPl
 ovvKH4s7nl4qLt/bxBcAYWNcBLCTrfqxclyK9b2QWbpNDBZVwQ7CMqjdf2PL+tIhp3FJ
 MaGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970819; x=1798575619;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w0wtngF4GbnJwNRvqDAqQ6uTQGYCuDnuomY2DkTWOhI=;
 b=c0rt7EG6XHa3U0mXkg4hvz7klMnlJcu8v/rl9S0UEL5y7NZumYdmXeoZaI9+SMzaU3
 qxtgZUeJ1CiiQ5s96FR3Sg9uLsokDVXsJFkmoUSFKgpLsWnbYICNCNNSFHq3twDuW1nK
 bEemX3DV/R94KTk4mZ3a1CallWSMnmyw/A/PJrBiQE2hhpHkwkROXKngEvdyusVWBfBZ
 cCdUshuBtr36JZdhhsmg3gI1xfkP4rVRKXHYIPuSZxHfFASs1DucphpPq23T1ALIf7LV
 ihLqWMzQxBWM3VKwKwKaTWdyBhPvx4jqbUnm2ilR5ayAifJbjDnv02NLVGypGZnOfb9V
 v8MA==
X-Forwarded-Encrypted: i=1;
 AL+hErFuKDshtdC5ysFQ92uCAm0GS7qTfHvt/k+4fqBZOR1KsKoB0i8+IWqfliKD6uSPbH7D8qG55l2Vg9s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzDSJ6m0P6g8kPb0A3C0H/Ovfjk/PhwuTGApxuEcuDm+vzwLY3
 kJb2q+ZMBVG94HBrtti0i+dOBZFj6j4sGFAibZS9Febkob+hP5O/olKd
X-Gm-Gg: AZFdTZfFUMCV2bBsIHOhtW3eCZ9gtkoTEF9iy0Jk4lwRAJjSh0DWBe7KC4IraP3IYU1
 4fkHZtAVhWqWBqoJq6QW4Si0npS/C/h5BcOS5fRGgmDNSwkgC7qMSNDczGkoc90fiijBpmK0P+6
 blhrzdvh2I2fbzc79da9RaY1oF6+6Xtsu1i45iwUIZmdeyglC8P9A7G/yP/X/YDINdlmwvJGd8K
 F0Scej74RZ7edR8y2q2n1fVSkFKYe2o6EMVLlkKw8klSGUyP1NCzUDLwFrNrxb7e4tbKcrRJFfB
 Vzs/cmhp4quEWkF2DlpdC2ZElj65u8Y3VWX+K6bShVfsdxNTUQZppoR2QnjuKUbgCX95JpPEPg+
 y43pvTIdxrGLa+HIhfeBllTjykCnBGTxiE0tszSQCb3ukLAiG/Y1SaaweH1nG2hXDxubEtsUnnq
 NjeHk12WckOTiSO3wmq/wE2fgry2aY6t9rttOMyZQDAf4nnDw476f2OYKW9yIEg/WepW/cZtp5p
 f5HAAmH7M4Jjt3jB5QNvRmPnTeiosEC13/Q8u1PwXOje3wdxOTgsY65Kc6UxNasTsZjngfjEvBF
 RKVwZnvzmo65rVHbVxqYhure2PWyDrB+ihd+qClcZKnOxJ8n6dylWbGGcJg0RVXix47SsQ5hj28
 FXv5H8bbel6GXJBp2B7UOeTWONlS/jnsVsaPd263bDvyLLePaKETBlirkkE3yl2o=
X-Received: by 2002:a05:690c:7013:b0:8b9:33:b7cd with SMTP id
 00721157ae682-8b9192eea26mr15326237b3.65.1797970819036; 
 Tue, 22 Dec 2026 12:20:19 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2eb2838sm52614287b3.23.2026.12.22.12.20.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:18 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:17 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:14 -0500
Subject: [PATCH 3/5] drm/radeon: release the GTT test objects after a
 successful move test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-fixes-v1-3-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1975; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=r9+wNJD/OvDnYA/MakffdiuMx/bdtjug8+Tu9EXLSR8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bte8Ts8RUuTlOFq+lJdrikBy0vvatQvn8Tgoaamor
 i5qs1reMZGFQYyLwVJMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdIwYuTgGY6kmsjAy/9l1bfVB6/2Ptbtm5WV/qrr2bt7gg2y5Ozf6l6b2OG+KTGP7Z7Q58yar
 6zjd0hkCa4IeS4tjNL59vtfj0Kq0zizuVVZsfAA==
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeon_do_test_moves() creates, reserves and pins one 1 MB GTT object
per step until the GTT is covered. The error path releases the objects
created so far, but a run that succeeds leaves the loop with every
object still reserved, pinned and referenced, so radeon.test=1 leaks
almost the whole GTT. On an RV730 loaded with radeon.test=1 and
radeon.gartsize=256, TTM still had 263 buffer objects after the test,
and a 1 MB GEM_CREATE in VRAM or GTT failed with -ENOMEM, as did most
piglit tests.

The leaked objects also count in gart_pin_size, so on chips with both
a DMA and a blit copy, the blit test that follows the DMA test finds no
room and runs zero steps without a message. With this change the RV730
runs both tests, and TTM has 10 buffer objects afterwards.

Release the objects after the loop when all steps passed.

Fixes: 977c38d50ee2 ("drm/radeon: get rid of ttm_bo_is_reserved usage")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_test.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_test.c b/drivers/gpu/drm/radeon/radeon_test.c
index 0b459f7df23b..1d4bda127705 100644
--- a/drivers/gpu/drm/radeon/radeon_test.c
+++ b/drivers/gpu/drm/radeon/radeon_test.c
@@ -229,16 +229,18 @@ static void radeon_do_test_moves(struct radeon_device *rdev, int flag)
 out_lclean_unref:
 		radeon_bo_unref(&gtt_obj[i]);
 out_lclean:
-		for (--i; i >= 0; --i) {
-			radeon_bo_unpin(gtt_obj[i]);
-			radeon_bo_unreserve(gtt_obj[i]);
-			radeon_bo_unref(&gtt_obj[i]);
-		}
 		if (fence && !IS_ERR(fence))
 			radeon_fence_unref(&fence);
 		break;
 	}
 
+	/* The objects before i are still reserved and pinned. */
+	while (--i >= 0) {
+		radeon_bo_unpin(gtt_obj[i]);
+		radeon_bo_unreserve(gtt_obj[i]);
+		radeon_bo_unref(&gtt_obj[i]);
+	}
+
 	radeon_bo_unpin(vram_obj);
 out_unres:
 	radeon_bo_unreserve(vram_obj);

-- 
2.56.1

