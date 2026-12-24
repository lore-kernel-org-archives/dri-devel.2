Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FB8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3nQ9LVt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEB9010E1AA;
	Thu, 24 Dec 2026 01:34:11 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 329FB10E1AA
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:34:05 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38aa42d64daso3949123eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798076044; x=1798680844; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IDGIAsCBxsU0dhzOvIatgmMOXbxc9q3zW3pvzFx5mAQ=;
 b=H3nQ9LVtfhSV7g4GyjB3Hie1ZnO64nTE4VrJjrqP+rg3d/bnDUQsL9d4h3PsNqZ04P
 CEExQ0De1Upjswvz7IpM5ZBmEK0RQ5UdyAsSSlmPviPYSmf4RCYBaqU8EOiCcaHfMlNk
 afmj+WTjAQlgmUeZBZcjB4djU6h7ZpmNuyUVOsK/54TeKWJEzAaNc/MONl7n1ysS2DRr
 VE8YFdga7/2fvWHaQ/1a7Xinpo48ZOqE63CVE8dQWsmE/y6xhDlLYZDm+QVyFlggdMbk
 N55+d6uKl3Vr3alyUpstW3ydPKyh/1dm6NwRFjKO5dRxoJN6gIc/Pvs+gAs5fLx4s115
 G3Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798076044; x=1798680844;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IDGIAsCBxsU0dhzOvIatgmMOXbxc9q3zW3pvzFx5mAQ=;
 b=cR+e/nZF+flrAprTP4+QeOlPxQNpnMWHP9dZ3XlaWxQ0tY/NJb9g8klL6oPIrV/n5K
 2mgY/8GJ0aLBJsUsjCfFWr+KqjW0Vgi07hBLM5ItGZ10Juzp5AprFUwZOkhBIt8qtqnH
 g3m5FwDjJxHbUZd/OCKQeJjvriyq5sH35S6njCrCH9OyvTQ8zzJFvtDL8/2DrVmXv+qI
 DIa6FCM8mJaPan3HraDkQHcN05sFQHkE3WNColGThhUhW3jCUSD1k32fgWBKC6rnN+hD
 TqKJsgJD0VXfWsGQzevCYq2QDIc8Ok4uh1YLuYCVW+RoPQG0ahUQSep4AnoWWSKulPV2
 e6sQ==
X-Gm-Message-State: AB4q+uFE8EYjA53BwnZ6kOyYuRhXuLn8F3j2zgokmhzbxTIcv9a3eaJM
 DqvrcM3ThjaZgjnxqnYvaPAGgsWKviFuKX2lODrFtudS5jsSi2SpSMLT
X-Gm-Gg: AZFdTZe0dJ7lEf3y9ni02gWKBse5JzfQlfsWrOBeNqC1dEmUTNiv4gTG872ze4oxBo8
 hbxLdSpB80uswb81NMTgJdtyufnxZZW0bOOS2l8Rzm43vXQeUm2B84Iu5BD/XUpaT4twlu3aUW7
 6/4FcJBlsn2aRlqrYUwrYi7bxCUuJkA2xLLPAtY3wIP2aVO/WyDBOeB0s997MJJiJIwtCO1pPsD
 Sqn5AUUyjCztGHEv/Q9+rkA8e/2j022UVqdVXoTpXUzXyhfseYUDzrTDJXkajDnV/AXE6fIf2JK
 iVgFjIgEsMqS3iHhgXBh/idM/urzrQkf0z61lCDmbWwF7QWVeKejkQHJaq13krNZVIGlR+ubVQW
 MTBbn2OZYjufK4xBA9xUOljH+dci0ds7WNMQRM4e6bhSgzQIN7BxBJm7bx9uxviyx9N3nmj+zWo
 odRv9sSTndqnMZ1ToS0+DFKfw83lvrsG5Uk3BrS0wi7PVhN8C4vGFwr2hyPK6fqgR7jJqHQXbFY
 RaF1OkdKR3TvdQRpe9yRTQ0265JZ1YHaYR2zFSqxJZeOoqhEC/0WUPOTFiyGOV9VAsURIBQdTvb
 Mk9hepm5HJhoHJiaxq2J9EHmmUdNroSR/6PH4bP0KZCGEb0UBICuiqE1JvM=
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id
 5a478bee46e88-38b277eaaa9mr8238570eec.19.1798076044248; 
 Wed, 23 Dec 2026 17:34:04 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:21a0:c046:b8ee:b921])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d065532a6sm12228697eec.25.2026.12.23.17.34.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 17:34:04 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>,
 syzbot+0f999d26a4fd79c3a23b@syzkaller.appspotmail.com
Subject: [PATCH] drm/atomic-helper: Cache CRTC active state before signaling
 hw_done
Date: Wed, 23 Dec 2026 22:33:33 -0300
Message-ID: <20261224013333.136410-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_atomic_helper_commit_tail() and drm_atomic_helper_commit_tail_rpm()
(as well as tegra_atomic_commit_tail()) call
drm_atomic_helper_wait_for_vblanks() after drm_atomic_helper_commit_hw_done().

Once hw_done (and flip_done) is signaled, a concurrent commit can complete
drm_crtc_commit_wait(), tear down its old_crtc_state (which is this
commit's new_crtc_state), and free it while drm_atomic_helper_wait_for_vblanks()
is still dereferencing new_crtc_state->active.

Cache new_crtc_state->active in state->crtcs[i].active inside
drm_atomic_helper_commit_hw_done() before signaling hw_done, and read it
from there in drm_atomic_helper_wait_for_vblanks() using
for_each_old_crtc_in_state().

Tested with DRM KUnit (667/667 passed) and the syzbot reproducer under
KASAN with VKMS and fbdev emulation in QEMU/KVM (zero errors).

Reported-by: syzbot+0f999d26a4fd79c3a23b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0f999d26a4fd79c3a23b
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/drm_atomic.c        |  1 +
 drivers/gpu/drm/drm_atomic_helper.c | 13 ++++++++++---
 include/drm/drm_atomic.h            |  1 +
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
index 9bb761eda59f4d..25414f803f11cb 100644
--- a/drivers/gpu/drm/drm_atomic.c
+++ b/drivers/gpu/drm/drm_atomic.c
@@ -318,6 +318,7 @@ void drm_atomic_commit_default_clear(struct drm_atomic_commit *state)
 		state->crtcs[i].state_to_destroy = NULL;
 		state->crtcs[i].old_state = NULL;
 		state->crtcs[i].new_state = NULL;
+		state->crtcs[i].active = false;
 
 		if (state->crtcs[i].commit) {
 			drm_crtc_commit_put(state->crtcs[i].commit);
diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index ccfe3840d50522..0f5e62144ddac1 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -1890,7 +1890,7 @@ drm_atomic_helper_wait_for_vblanks(struct drm_device *dev,
 				   struct drm_atomic_commit *state)
 {
 	struct drm_crtc *crtc;
-	struct drm_crtc_state *old_crtc_state, *new_crtc_state;
+	struct drm_crtc_state *old_crtc_state;
 	int i, ret;
 	unsigned int crtc_mask = 0;
 
@@ -1901,8 +1901,8 @@ drm_atomic_helper_wait_for_vblanks(struct drm_device *dev,
 	if (state->legacy_cursor_update)
 		return;
 
-	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state, i) {
-		if (!new_crtc_state->active)
+	for_each_old_crtc_in_state(state, crtc, old_crtc_state, i) {
+		if (!state->crtcs[i].active)
 			continue;
 
 		ret = drm_crtc_vblank_get(crtc);
@@ -2740,6 +2740,13 @@ void drm_atomic_helper_commit_hw_done(struct drm_atomic_commit *state)
 	int i;
 
 	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state, i) {
+		/*
+		 * Cache new_crtc_state->active before signaling hw_done, since
+		 * drm_atomic_helper_wait_for_vblanks() runs after hw_done and
+		 * a concurrent commit may already have freed new_crtc_state.
+		 */
+		state->crtcs[i].active = new_crtc_state->active;
+
 		commit = new_crtc_state->commit;
 		if (!commit)
 			continue;
diff --git a/include/drm/drm_atomic.h b/include/drm/drm_atomic.h
index 3ae35b09c0cfb7..7b22892cff25bc 100644
--- a/include/drm/drm_atomic.h
+++ b/include/drm/drm_atomic.h
@@ -231,6 +231,7 @@ struct __drm_crtcs_state {
 
 	s32 __user *out_fence_ptr;
 	u64 last_vblank_count;
+	bool active;
 };
 
 struct __drm_connnectors_state {
-- 
2.56.1

