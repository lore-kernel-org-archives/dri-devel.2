Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47385606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLUNm8RD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE19210E6C7;
	Mon, 14 Dec 2026 10:35:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABD7110E6C7
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:35:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with UTF8SMTP id 61DC741260;
 Mon, 14 Dec 2026 10:35:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D11621F01567;
 Mon, 14 Dec 2026 10:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797244520;
 bh=9a5uIHnfilW3ESMsRTpz65nihQmotoVRsvgfs3V/8VQ=;
 h=From:To:Cc:Subject:Date;
 b=mLUNm8RDIoMVjx5ILD4o70O/U5iynYSf5K5BawYbzBSxn+gLbA0SCIr8BFeyiZ/VO
 g7Dti6Qr9bh+32yugdrYbiBonrk56f944LMOxcu4vf8iOHBYYAe1la9BDE7lFGMqNi
 Fu6gqzOqfp2YGgkbwd08d0v9nNSkWY/R/LeEF6cfxzGixcHWYQfj98P95+ZR+CyWmA
 yvKdQfxSue+ycR38WhI8q7HlPfO8c4cQjyBE/z6+Y/IUfg7X7qAARrody5d7FLm1Xv
 67kyFsgr13aRGjojWmPUMTJsOrx5eF0SWT2xY4ZGcoXSwkxrN2EU3gYonRWoSpItIo
 JG9ANa1zZSVyQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com,
 Krystian Kaniewski <krystianmkaniewski@gmail.com>,
 "David Airlie" <airlied@gmail.com>, <dri-devel@lists.freedesktop.org>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>, "Simona Vetter" <simona@ffwll.ch>,
 "Thomas Zimmermann" <tzimmermann@suse.de>,
 "Daniel Vetter" <daniel.vetter@ffwll.ch>
Cc: syzbot@lists.linux.dev
Subject: [PATCH] drm/atomic: Fix use-after-free in
 drm_atomic_helper_wait_for_vblanks()
Message-ID: <9aa59b37-f8a7-4d75-b170-9f3ad706aa75@mail.kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 14 Dec 2026 10:35:19 +0000 (UTC)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Krystian Kaniewski <krystianmkaniewski@gmail.com>

In the atomic commit pipeline, drm_atomic_helper_wait_for_vblanks() is
called after drm_atomic_helper_commit_hw_done() has signaled completion of
the hardware commit. Once drm_atomic_helper_swap_state() installs
new_crtc_state into crtc->state and hw_done is signaled, the commit no
longer owns new_crtc_state. A subsequent commit only waits on hw_done and
flip_done before swapping out and freeing the previous crtc->state via
drm_atomic_commit_default_clear(). If a nonblocking commit's commit_work
worker is preempted between drm_atomic_helper_commit_hw_done() and
drm_atomic_helper_wait_for_vblanks(), a concurrent synchronous commit can
free new_crtc_state, causing a slab-use-after-free read when
drm_atomic_helper_wait_for_vblanks() checks new_crtc_state->active.

Add a bool active field to struct __drm_crtcs_state, reset it in
drm_atomic_commit_default_clear(), and cache new_crtc_state->active into
state->crtcs[i].active during drm_atomic_helper_swap_state() before hw_done
can be signaled. Update drm_atomic_helper_wait_for_vblanks() to iterate
with for_each_old_crtc_in_state() and check state->crtcs[i].active instead
of dereferencing new_crtc_state. This keeps the flag within the lifetime of
struct drm_atomic_commit without delaying hw_done until after vblank waits.

Fixes: 9f2a7950e77a ("drm/atomic-helper: nonblocking commit support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+0f999d26a4fd79c3a23b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0f999d26a4fd79c3a23b
Link: https://syzkaller.appspot.com/ai_job?id=a0c63f30-6a0c-4071-bd8a-8aeba5423908
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

---
diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
index 9bb761eda..25414f803 100644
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
index ccfe3840d..24c50f89b 100644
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
@@ -3333,6 +3333,7 @@ int drm_atomic_helper_swap_state(struct drm_atomic_commit *state,
 		new_crtc_state->state = NULL;
 
 		state->crtcs[i].state_to_destroy = old_crtc_state;
+		state->crtcs[i].active = new_crtc_state->active;
 		crtc->state = new_crtc_state;
 
 		if (new_crtc_state->commit) {
diff --git a/include/drm/drm_atomic.h b/include/drm/drm_atomic.h
index 3ae35b09c..5224e1a98 100644
--- a/include/drm/drm_atomic.h
+++ b/include/drm/drm_atomic.h
@@ -231,6 +231,17 @@ struct __drm_crtcs_state {
 
 	s32 __user *out_fence_ptr;
 	u64 last_vblank_count;
+
+	/**
+	 * @active:
+	 *
+	 * Cached value of &drm_crtc_state.active from @new_state, saved in
+	 * drm_atomic_helper_swap_state() for use by
+	 * drm_atomic_helper_wait_for_vblanks() after
+	 * drm_atomic_helper_commit_hw_done() is called, when @new_state may
+	 * already have been freed by a concurrent commit.
+	 */
+	bool active;
 };
 
 struct __drm_connnectors_state {


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
