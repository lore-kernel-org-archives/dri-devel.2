Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB5A606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRrVGwih
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE58310E05C;
	Thu, 31 Dec 2026 10:39:44 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D152D10E05C
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:39:38 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso7035114f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798713577; x=1799318377; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9xansLgoYCs4eNZGoAZvOzvGf40ipi/sIoaj4BuRf10=;
 b=FRrVGwihUYx4NJRBE42eniFv0JCHzBPuKCV16XAtjQkJSUwVBnxNxS1ebZOyXTySWp
 KMYqxT/F5GxN9FYBTh1TFwOklzcrxs+ya/ay2Of8SXlI8EUWEPviuhnI8F95NZGg8pOi
 O0eTH32WgkuuAF/0mygI61zbJfmez8qUqAmd9ep7GYzcs4vfHGnLlnyWNZCSxd34nZvr
 lvSW/JIwmmDM3nMj33ozD5nK7txpNi1H2EQLQdw2TKQe7sy9Voe8EhnPBUnJ/CQm2SvK
 InRnSjYjN4+qs10XdnE9oId3Sz8oxkpnOBqmREKXoyAEoTUYw7xH50so+aot6S97A9xm
 DAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798713577; x=1799318377;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9xansLgoYCs4eNZGoAZvOzvGf40ipi/sIoaj4BuRf10=;
 b=P5dFsp0PZ0cNcqR/R8c1YlG+EIvSPgkaxSaAmuUl7f65KMtPp937g9EpuHt5lZLunO
 Jm9vCrGaznFsRQfM1DIlNN1gqb3UUljfJzd0MhZtkZbfPjvTs+6Ek1lSbSVLf4NqsfgK
 Jar5f2+Q37xAeAOeYUGhUvozf1xoJ4uPCi8fRevKDyh9P0yHwQhMCfxQ6DWXoragpKaN
 KdgrwsJkIoFknpdMQ7GMJC4BbfQ4ovzwJmsUBYpKl2PUeruBrZ6wY9PYw4DX4txUEikE
 vrJE2uSvG/DHME4UByxekkjt29yyhhLWYU2u66eIm/jjE/7zILR3/VG6/nKiTl0+GpB3
 LZ6A==
X-Gm-Message-State: AB4q+uGr1vi5zEyaXnQBvyweBH5H6O/qfqSh86pp7uFmsmTn2vyRm8Wq
 rGSw7HD8C0Q4kVVAz/Nbyn3qHxjKkErZ237xIxGeoqtU5PBDqFa2GbQh
X-Gm-Gg: AZFdTZeN4/mPvDBP1CeFUMH5jKjAkVEVsuFGXdCztINennePJEvR6+NSDUPPIRMz1M4
 Hszf2xbH1r3xXqes69jpsnaX1xmHiDIKYSjX70rvlgxodC5cc/L+/f6W/LV3+LyjBXAQNaEycIc
 Amc/V61pGi32w5U8rHmBQv+FC7BDT2Pyv7wykGqcJSLJxVS0O4O+V9u5rhVINKxOtRWpG+0Erv1
 W+8s0cdcFWjy/IDfx+ycpR5aTcs7c0zXZvnKT+qYeQupCc14NocquXAh8FdcJntgj51rPzMqbDj
 7P3FIpArb5GbS8k6n9kyIRMTFHuT4Qv+MtlJl1Stg+khetjJ1dAJmJ6ssEwtdlPxxcISzBjRshH
 xegWfEs5rHwDEDa157wYijDQMPV1+5yJs1QAbb7hwPSqhRoAktrTIXpkOx8bud6BycuF50LRju0
 kfd6fJeytWmIb7gRchiYwbaUOETf6eE39HzU0e9tYJGleWYvO6aauCqD/2ki+QWawwVACIW9nkx
 zJrpUNDEqPWhTNtRDPMCGMJmU8ykacuDyQgI+un4Dn3NF2eXECXRK/nA1RNqvh3qtgzfwBvzVZ/
 Vu6ZPA5nOjr4cE5VIITtPneYfAFEP0qW0yos/DyjKfCPSs3jz9ZCCBXD
X-Received: by 2002:a05:6000:41d1:b0:492:9630:6a7f with SMTP id
 ffacd0b85a97d-4f00e1d850fmr43989313f8f.55.1798713576615; 
 Thu, 31 Dec 2026 02:39:36 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13f133095sm40765745f8f.14.2026.12.31.02.39.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 02:39:36 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:39:21 +0100
Subject: [PATCH v2] drm/vc4: Fail async page flips on drm_crtc_vblank_get()
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-vc4-async-vblank-failure-v2-1-59da3d314820@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNSw6CMBRFt0Le2GfaQgo4ch+GQX9AFYtpoZEQ9
 m5Bpw5P7uesEIy3JsAlW8GbaIMdXQJ2ykD1wnUGrU4MjDBOGeMYVYEiLE5hlINwD2yFHWZvkLA
 qL0tZVqzSkOYvb1r7Pq5vzZfDLO9GTfvf3uhtmEa/HO5I995Pk9P/mkiRopaEFFLwmuv62j1Td
 FbjE5pt2z55eyP00gAAAA==
X-Change-ID: 20261226-vc4-async-vblank-failure-028377b7828d
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_mode_page_flip_ioctl() only checks that plane->state->fb is
non-NULL, not that crtc->state->active is true. Async flips in
vc4_page_flip() call vc4_async_page_flip_common() directly, so on a
DPMS-off CRTC where drm_crtc_vblank_off() has disabled vblank,
drm_crtc_vblank_get() returns -EINVAL.

Without failure handling, WARN_ON() fires and
vc4_async_page_flip_work() still executes an unmatched
drm_crtc_vblank_put(), corrupting the vblank refcount. Handle the
failure by releasing the references and aborting the flip.

Fixes: ee7c10e10b63 ("drm/vc4: Fix drm_vblank_put/get imbalance in page flip path.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
When WARN_ON(drm_crtc_vblank_get(crtc) != 0) was written, this call could
not fail. Later vc4 added new paths where it can fail, so the failure
must be handled according to the contract.
---
Changes in v2:
- Add the Fixes tag, as Sashiko suggested. The leak itself is already
  fixed in another patch, but just in case there are any paths I haven't
  thought of, let's add the tag anyway~
- Link to v1: https://patch.msgid.link/20261231-vc4-async-vblank-failure-v1-1-db004ba696d9@gmail.com
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 4b6d4a5f7bc9..de3782c46805 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -1005,7 +1005,15 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	if (flip_state->old_fb)
 		drm_framebuffer_get(flip_state->old_fb);
 
-	WARN_ON(drm_crtc_vblank_get(crtc) != 0);
+	ret = drm_crtc_vblank_get(crtc);
+	if (ret) {
+		drm_framebuffer_put(flip_state->fb);
+		if (flip_state->old_fb)
+			drm_framebuffer_put(flip_state->old_fb);
+		dma_fence_put(flip_state->fence);
+		kfree(flip_state);
+		return ret;
+	}
 
 	/* Immediately update the plane's legacy fb pointer, so that later
 	 * modeset prep sees the state that will be present when the semaphore

---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261226-vc4-async-vblank-failure-028377b7828d

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

