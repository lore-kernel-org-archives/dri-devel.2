Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52754606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvFOkqMY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B27BB10E53E;
	Fri, 18 Dec 2026 10:13:17 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BFB410E53E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:13:11 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so237990866b.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797588788; x=1798193588; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6q5B+GbFGSpQWJHHB3vn3dl7DLpLZOWIynVKVisIBhY=;
 b=uvFOkqMYijZr/oZ3APKNhCtJ8tLiQWgr1hImklTA48/eyTGqs4axz2MiHQrt7bWdoA
 uXgPzcjBLMRjjaUYoVVKiMtkCQNRt68I/a478QH1JuyvoMgWhXAHCrYG6RpqMzzFrMo3
 JOHur5KI6LyUkpWuwQz+tsqVu9rtnr+6oZdq5FpDwsmkqruK2wWUBbxIy8N8AIBYd/7Y
 7xXGMCA1NTkpAkisa+sDE4Tq3I/zbmCqNyyPzyMy0ufkzkwsuddfjumY8+8DSzokTGOz
 MyQVrG8xVBK7hP3SK/l5heEFNdSBzRMbJMMpivvQWNVi3mMYAAIea8F+MkFGJ69nvMzT
 DjCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797588788; x=1798193588;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6q5B+GbFGSpQWJHHB3vn3dl7DLpLZOWIynVKVisIBhY=;
 b=w3zRtC+IRwCuSKfD8TeN0YCVlZwvk40PwU/E0fq7uxndIYQ9Q6V0zATK6vm9ItXqKa
 QTobyP+TtwHLToVbMe8/eBHTopI2ToTDZQPVo9D8zn3pnkL8tPwrmAAyyzdPPmaY4bBq
 dgU5ZC5bF5sPhi0rgdpqQbhQD3SN+mGLJFFK8Z/ln3lVF5/MYDeBSKLW9MVqmg3FSP3t
 cw8LniP4OIncyXOI18JW/YsEVvtEYTrU6+7Bp6Mhyoxn+ZTolrkUFaysTS5+VP4UWhcS
 JerQ+tFca3+W7OirlTXUHJw73o6KXEw93EMYdQglXcg2WpsQI27riPbfslGrI0NQIb7D
 L4jA==
X-Gm-Message-State: AB4q+uHF4kKbc2He3eU2X0bq4ug+ABvr6BEIxiWMj8tSML1qzx8Gmh9B
 2AwRFuLqwcVC/NNryzMY8a/U2J8oVHpSx52oWCPJ1BXyKi+cekygD2ob
X-Gm-Gg: AZFdTZcq3leE279sYfhRXrVChCCrOmtMhQpFtf/uuonCxxne8p5Iu4jrtnmaidKlN8Y
 3r5WFA/1+UUX1z7Ybu+KYo/5f5DgoTMvqkNAD/MIH7doI18+SN7njuvCNxFreC23h09oJoM00X1
 UfJtBAIUuhVZQVnn7jNPppXevQAClIR1mByl0HOFvdUM1Chy4LOHq9Q3yGwusHakG6y5hCcmxhA
 V+89IlwmNJSyKK4YbsOYWMWg0YSVUUg5qyc9Y69wGGO6tSfq8PU1T7c6Ij/P0u3Py9OmPdlzRrc
 i0Y/bwrkIFB0g+luePiqYjc70nfRklrWZXs5DRoClP4EWyyGOj5w5hCowEdgscU8OSubyO5mkUj
 trgmefGQYEd52RnGeuSgbpZmdRRonGFWExZi399fISLzT+6KWtZaip1DKwhLAj2ZT2doDIwylUH
 5N1AWyriF9ae+/HAByru9InPkw1ZvgERNMFeE3IFWwp0DxDhrNAVOBnrnS5UyNY+HrSiRHZ5hhY
 a5su7XpmcvzV/pEj6iv2b2YJKDuA0YaQwQV2nuaB6Eifq0VdJZS3usMrjte9mcSGMZ9Ej0cfVL6
 TsTmbdGc1QwnGKNuP5xYf909u8Xh5JD8tUzfhCdbX2NvKmr9WC3klY4rTX8=
X-Received: by 2002:a17:907:3f1e:b0:c56:7855:1f42 with SMTP id
 a640c23a62f3a-c56a3532fcamr331578566b.14.1797588787511; 
 Fri, 18 Dec 2026 02:13:07 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb84ef5ae2sm13568852f8f.34.2026.12.18.02.13.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:13:06 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Fri, 18 Dec 2026 11:12:55 +0100
Subject: [PATCH] drm/vkms: fix CPU lockup when a commit spans two CRTCs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-lock-scope-v1-1-f01390694a12@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDtgopjiVaSLGic6Wo1kqgji3
 Y26/Hi8fwehwCRQJjsEWlnYTxHqlYDtvlNLyE006FQXSqs3rsMo+PN2QLF+JjTGmdzpTMUV4ms
 O5Hi7i9XnsSx1T/Z/ZeA4TpBLbzJzAAAA
X-Change-ID: 20261218-vkms-lock-scope-77f74f231121
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Joel Winarske <joel.winarske@gmail.com>, 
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

Move vkms_output->lock from vkms_crtc_atomic_begin() to the
composer_state update in vkms_crtc_atomic_flush(), and drop the now
empty atomic_begin hook.  With two CRTCs in one commit, the old
begin/flush pairing re-enabled interrupts while the second output lock
was still held and the vblank hrtimer could deadlock on it.

Also take event_lock with spin_lock_irq()/spin_unlock_irq() in
atomic_flush(), as it is no longer acquired with interrupts disabled.

Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders via configfs")
Cc: stable@vger.kernel.org # v6.19+
Reported-by: Joel Winarske <joel.winarske@gmail.com>
Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com/
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Joel's reproducer creates a two-CRTC vkms device through configfs.
Lockdep reports the nested vkms_output->lock acquisition as possible
recursive locking; without lockdep the CPU stalls in the vblank hrtimer
interrupt.

Stable backport note: v6.19 uses struct drm_atomic_state * in
atomic_flush(), so context adaptation is needed there.
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..3aa6d4f59bda 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -159,45 +159,32 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	return 0;
 }
 
-static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
-				   struct drm_atomic_commit *state)
-	__acquires(&vkms_output->lock)
-{
-	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
-
-	/* This lock is held across the atomic commit to block vblank timer
-	 * from scheduling vkms_composer_worker until the composer is updated
-	 */
-	spin_lock_irq(&vkms_output->lock);
-}
-
 static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
-	__releases(&vkms_output->lock)
 {
 	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
 
 	if (crtc->state->event) {
-		spin_lock(&crtc->dev->event_lock);
+		spin_lock_irq(&crtc->dev->event_lock);
 
 		if (drm_crtc_vblank_get(crtc) != 0)
 			drm_crtc_send_vblank_event(crtc, crtc->state->event);
 		else
 			drm_crtc_arm_vblank_event(crtc, crtc->state->event);
 
-		spin_unlock(&crtc->dev->event_lock);
+		spin_unlock_irq(&crtc->dev->event_lock);
 
 		crtc->state->event = NULL;
 	}
 
+	/* Publish composer_state under the same lock the vblank timer takes. */
+	spin_lock_irq(&vkms_output->lock);
 	vkms_output->composer_state = to_vkms_crtc_state(crtc->state);
-
 	spin_unlock_irq(&vkms_output->lock);
 }
 
 static const struct drm_crtc_helper_funcs vkms_crtc_helper_funcs = {
 	.atomic_check	= vkms_crtc_atomic_check,
-	.atomic_begin	= vkms_crtc_atomic_begin,
 	.atomic_flush	= vkms_crtc_atomic_flush,
 	.atomic_enable	= drm_crtc_vblank_atomic_enable,
 	.atomic_disable	= drm_crtc_vblank_atomic_disable,

---
base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
change-id: 20261218-vkms-lock-scope-77f74f231121

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

