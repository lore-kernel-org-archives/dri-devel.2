Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20066606A33A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=c5TsPbGl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2245C10F04D;
	Tue, 22 Dec 2026 20:07:26 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BBED10E609
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:06:47 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efa69d4cc1so815794f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797970006; x=1798574806;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=;
 b=c5TsPbGlQ9TMaPEcEKjaRJ6dgxbJPgoxqTpZgCYfgVuiz9XRqL9vs9/Uq02tGCAYHC
 gFQ5aknJ3KBcw4CS4j3vIOkMTOD1coZCpm9dySnvUnEoM4GOGfR4BXdqC/RK8ZwpL87R
 nggqHnCfa4pKi4UJrZRAHQHckLjMHKgrZj3Z4kci6AOi03nGzApDjwmDccHzKUKj4tVN
 az9eZ7sm4FWl03aJAM4N4OmkNIYFgPXVFJfSx8IY6ynKR/FwrkFLpXAljg3aoKL+qvqM
 Y82dL1TF8wEbxqbqMEX0kosCyvN8I1FA2oacCjGMK0ndEPF5rotH/IRk2KEncLjjS4/q
 SZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970006; x=1798574806;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=;
 b=YP/JejggYcVX0eK8xlXLdaVEyNvKrvwGJxgMuG80mredVbJPI2WFKa7nfc1Khyhd+q
 UmDjfsg5/PINxVS/pwjKqFGjvAWShncsFiVIqX/KyeIRKv0chwWJERswpFv/JE2HagT/
 b0Aat19OhPf+5P90+/LDkhwaN7LOCfExPv2bHNFxGCXzQY7+bVQl+4BadgiU+UX+Il7E
 Yu5RzkFziPRnxIDaOVUxu+nnqTC1sRvbmBzv9glHxkRwGaXz3rCdrzeYYIhJ7fuAltAe
 k+BCw4EcYlefpXA7K3XLSJWibm5+2cWz8RCdsxtqdgmBTLABDge1zXFA9nyCrmBqb4Ey
 4U9A==
X-Gm-Message-State: AB4q+uFcIVxt5oXWLHop2ynwCF0R9AEfh8UZw0+SI7WNs0pS+getRwMV
 UlfmWdOzDgmSP10Gz4P8qSV/UshrejzL92ZJ7teTwAsA2bNa/Pgj/rdAUDbSYlvfGZA=
X-Gm-Gg: AZFdTZfjjF/t9HSWnFyAurn46zfGqV50lkVbe2URiUefqwdN6VA7b5xjI8h8TgQKtkV
 OxLq/LreI5UZqUM9dtWon5BqYBDJPZVWMjDpTiWah56sX131o+X5b4MmPSUaU56p3hSVOby6dpj
 Vw2g/sZWY5ZVlab/aIIn86uhpCm7852ism3vVmV+N/gvBoLYbZKt7TRZqeLGb32/kkbIy0mqev7
 OUJKbuasK9PHRjY5v/MyAHCielBqc41TGKnW8PJfM5yRVzhA9Xp21yS8TqKDJTj1tnbVcXHJmpr
 2zWF8W25Mmt9Er8zMZ2fWyUWIr0iHK8fOYIsLd2bAeo7L2ZTD3bDwadSih8CFmaIrs1l50HRnHS
 8GcpueohLfxBV2Tn2+GKvdC2rNKlgf47+Oyvbb6jo2RFYkA3hsArc2NYBaX5rnZVRsTbH50p5x0
 2g94dyoSRwfETt8CSZKwCq5a5peYQ9GP37RV7SEeoX0ram9h7aTlOW4JamsvcrIXb2jbmY2vH1h
 HjkRDaaqRi9khwrUm5CnsFR5y5S1aHZ9Fkn+6GNgM/kGyUr3zAg4sq9PtI62npdrh1NNceQlhKO
 iuEbmHF0Ud6UhoMRN475N0ece/Pxi/OiRvKWl0J1QZLdUbSx2oclMGm5FONlIc0qKO44tTUi
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id
 ffacd0b85a97d-4f1384de2a7mr4189331f8f.18.1797970005623; 
 Tue, 22 Dec 2026 12:06:45 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:06:45 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:52 +0100
Subject: [PATCH 8/8] drm/meson: keep the old buffers on a flip timeout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-8-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=5302;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=IvEM+fHTLfvWzvjK+u3QIVOA5BpnOxfYwXS70OxpZ88=;
 b=F5+XlExFNM8AkQlnYYWcoLAaswlQQgNlrWlQzRyWlfPhym6bwjZ1E/CKdFC3mCzCzALrtE95C
 b2d4doH28UfAAQkl62lWPulAFFR7F5MC54rq5k2pmYYD44JvfP+E7XH
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I masked VENC_INTCTRL on VIM3 to simulate a lost vsync. The flip
timed out and subsequent flips returned -EBUSY. The VPU may still
be reading the old buffers when the commit tail drops them.

Reprogram the VENC interrupt on timeout. This recovered the flip on
VIM3 but won't help if the encoder has stopped. Keep the old state
until the flip completes or the CRTC is disabled. Drop the reference
from a worker as freeing a framebuffer can sleep.

Fixes: 031cb26cef49 ("drm/meson: publish pending plane updates with the flip event")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 63 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 6f2d93332273..39e9cfdd5622 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -11,6 +11,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/interrupt.h>
+#include <linux/workqueue.h>
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/drm_atomic.h>
@@ -37,7 +38,9 @@
 struct meson_crtc {
 	struct drm_crtc base;
 	struct drm_pending_vblank_event *event;
-	/* Serialize commit programming with IRQ removal. */
+	struct drm_atomic_commit *stalled;
+	struct work_struct release_work;
+	/* Serialize commit programming and timeout recovery with IRQ removal. */
 	struct mutex hw_lock;
 	struct meson_drm *priv;
 	void (*enable_osd1)(struct meson_drm *priv);
@@ -229,6 +232,53 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 			    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
 }
 
+static void meson_crtc_release_work(struct work_struct *work)
+{
+	struct meson_crtc *meson_crtc = container_of(work, struct meson_crtc, release_work);
+	struct drm_crtc *crtc = &meson_crtc->base;
+	struct drm_atomic_commit *state;
+
+	spin_lock_irq(&crtc->dev->event_lock);
+	state = meson_crtc->stalled;
+	if (state && completion_done(&state->crtcs[drm_crtc_index(crtc)].commit->flip_done))
+		meson_crtc->stalled = NULL;
+	else
+		state = NULL;
+	spin_unlock_irq(&crtc->dev->event_lock);
+
+	if (state)
+		drm_atomic_commit_put(state);
+}
+
+static void meson_crtc_wait_for_flip(struct drm_crtc *crtc, struct drm_atomic_commit *state,
+				     struct drm_crtc_commit *commit)
+{
+	struct drm_device *dev = state->dev;
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct drm_atomic_commit *prev = NULL;
+
+	if (!commit || wait_for_completion_timeout(&commit->flip_done, 10 * HZ))
+		return;
+
+	drm_err(dev, "[CRTC:%d:%s] flip_done timed out\n", crtc->base.id, crtc->name);
+
+	mutex_lock(&meson_crtc->hw_lock);
+	spin_lock_irq(&dev->event_lock);
+	if (!meson_crtc->irq_removed && meson_crtc->event &&
+	    meson_crtc->event->base.completion == &commit->flip_done) {
+		/* The previous release work may not have run yet. */
+		prev = meson_crtc->stalled;
+		meson_crtc->stalled = drm_atomic_commit_get(state);
+		if (!READ_ONCE(meson_crtc->vsync_disabled))
+			meson_venc_enable_vsync(meson_crtc->priv);
+	}
+	spin_unlock_irq(&dev->event_lock);
+	mutex_unlock(&meson_crtc->hw_lock);
+
+	if (prev)
+		drm_atomic_commit_put(prev);
+}
+
 static void meson_crtc_send_state_event(struct drm_crtc_state *state)
 {
 	struct drm_crtc *crtc = state->crtc;
@@ -244,7 +294,7 @@ static void meson_crtc_send_state_event(struct drm_crtc_state *state)
 void meson_crtc_commit_tail(struct drm_atomic_commit *state)
 {
 	struct drm_device *dev = state->dev;
-	struct drm_crtc_state *new;
+	struct drm_crtc_state *old, *new;
 	struct drm_crtc *crtc;
 	int i;
 
@@ -268,7 +318,8 @@ void meson_crtc_commit_tail(struct drm_atomic_commit *state)
 
 	drm_atomic_helper_fake_vblank(state);
 	drm_atomic_helper_commit_hw_done(state);
-	drm_atomic_helper_wait_for_flip_done(dev, state);
+	for_each_old_crtc_in_state(state, crtc, old, i)
+		meson_crtc_wait_for_flip(crtc, state, old->commit);
 	drm_atomic_helper_cleanup_planes(dev, state);
 }
 
@@ -284,6 +335,8 @@ static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
 	if (!meson_crtc->event)
 		return;
 
+	if (meson_crtc->stalled)
+		schedule_work(&meson_crtc->release_work);
 	drm_crtc_send_vblank_event(crtc, meson_crtc->event);
 	drm_crtc_vblank_put(crtc);
 	meson_crtc->event = NULL;
@@ -394,6 +447,7 @@ void meson_crtc_free_irq(void *data)
 	meson_crtc_send_pending_event(priv->crtc);
 	spin_unlock_irq(&priv->drm->event_lock);
 	mutex_unlock(&meson_crtc->hw_lock);
+	flush_work(&meson_crtc->release_work);
 }
 
 static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -890,6 +944,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	if (event) {
+		if (meson_crtc->stalled)
+			schedule_work(&meson_crtc->release_work);
 		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
 	}
@@ -904,6 +960,7 @@ int meson_crtc_alloc(struct meson_drm *priv)
 	if (!meson_crtc)
 		return -ENOMEM;
 
+	INIT_WORK(&meson_crtc->release_work, meson_crtc_release_work);
 	meson_crtc->priv = priv;
 	priv->crtc = &meson_crtc->base;
 

-- 
2.34.1

