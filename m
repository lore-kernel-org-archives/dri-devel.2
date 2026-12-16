Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01731606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c9pP3Hip;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zc6HR/hE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c9pP3Hip;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zc6HR/hE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FD19112A89;
	Wed, 16 Dec 2026 16:04:19 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87D8C112A87
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:03:58 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id DE93821E09;
 Wed, 16 Dec 2026 16:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437019; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iQNCJwt4byd8IWkSj2FW2HqO71IB9tCH46rgFFrDE1c=;
 b=c9pP3HipIgY8JDB6C90lJYxdg6O37WPs0vbAyuABdvkNedMuIUmtg+rCx7k3S4w4LB8qM/
 eg6gO8A5IH6S3MHAsMb8rfZT0XVLmKk7yVKMNcmQJiRaQCLc4JzYeMsOqE0tltiW+hNgEZ
 m/QVqJHe51L6U0DZ9HcUrZ263DjrMw0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437019;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iQNCJwt4byd8IWkSj2FW2HqO71IB9tCH46rgFFrDE1c=;
 b=zc6HR/hETUF+bGrF1dnD5Je1YAkVP4AR2j52Lpfp9rL/+DV5BM6cPYqfKwb/Uu+lZM39u6
 FkkhNrAqxdNrNCDQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437019; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iQNCJwt4byd8IWkSj2FW2HqO71IB9tCH46rgFFrDE1c=;
 b=c9pP3HipIgY8JDB6C90lJYxdg6O37WPs0vbAyuABdvkNedMuIUmtg+rCx7k3S4w4LB8qM/
 eg6gO8A5IH6S3MHAsMb8rfZT0XVLmKk7yVKMNcmQJiRaQCLc4JzYeMsOqE0tltiW+hNgEZ
 m/QVqJHe51L6U0DZ9HcUrZ263DjrMw0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437019;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iQNCJwt4byd8IWkSj2FW2HqO71IB9tCH46rgFFrDE1c=;
 b=zc6HR/hETUF+bGrF1dnD5Je1YAkVP4AR2j52Lpfp9rL/+DV5BM6cPYqfKwb/Uu+lZM39u6
 FkkhNrAqxdNrNCDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 320B71350B;
 Wed, 16 Dec 2026 16:03:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id RZC8LVm2ImutBgAAD6G6ig:T4
 (envelope-from <tzimmermann@suse.de>); Wed, 16 Dec 2026 16:03:39 +0000
From: Thomas Zimmermann <tzimmermann@suse.de>
To: airlied@redhat.com, jfalempe@redhat.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, airlied@gmail.com, simona@ffwll.ch,
 shiyongbang@huawei.com, tiantao6@hisilicon.com,
 kong.kongxinwei@hisilicon.com, kraxel@redhat.com, javierm@redhat.com,
 ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH 3/8] drm/damage: Add framebuffer damage iterator
Date: Wed, 16 Dec 2026 16:53:44 +0100
Message-ID: <20261216160334.63561-4-tzimmermann@suse.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160334.63561-1-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_CONTAINS_FROM(1.00)[]; R_MISSING_CHARSET(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
 FROM_HAS_DN(0.00)[]; ARC_NA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_DN_SOME(0.00)[]; RCPT_COUNT_TWELVE(0.00)[15];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 RCVD_TLS_ALL(0.00)[];
 URIBL_BLOCKED(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
 FREEMAIL_TO(0.00)[redhat.com,linux.intel.com,kernel.org,gmail.com,ffwll.ch,huawei.com,hisilicon.com];
 RCVD_COUNT_TWO(0.00)[2];
 R_RATELIMIT(0.00)[to_ip_from(RLqirfcw6gnbcr9a9yhi49fhi6)];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Level: 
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

Add struct drm_atomic_helper_fb_damage_iter plus helper functions to
iterate over framebuffer damage without considering plane state. Then
implement the existing drm_atomic_helper_damage_iter on top. Required
by several drivers. Also add tests for the framebuffer damage iterator
similar to the tests for plane damage iterators.

User space provides damage-clipping rectangles relative to framebuffers,
while the kernel's current iterator struct drm_atomic_helper_damage_iter
processes them relative to the plane state they are attached to. For
example, it tests if the plane is visible and overlaps the damage area.
This is useful for drivers that process pixel data in software, but not
for drivers that need the raw framebuffer.

Several drivers, such as ast, bochs or hibmc, upload the plane's entire
framebuffer into video memory and let the hardware handle the plane for
features like panning. To minimize overhead, these drivers only transfer
the framebuffer's damage regions. But the framebuffer might be larger
than the plane. So if the current plane damage iterator clips the
framebuffer damage against the current plane geometry, the driver does
not copy invisible areas of the framebuffer.

The plane iterator solves this problem by brute force: whenever the
plane changes source coordinates (i.e., shows a different area of the
framebuffer), the entire plane is marked as dirty. Affected drivers then
upload the respective areas of the framebuffer.

But the brute-force approach breaks the hardware's panning features: the
driver can freely program the plane's scanout region to the hardware.
This enables fast display panning.

Framebuffer iterators solve these problems. The driver will always upload
all given framebuffer damage without considering the plane state; even
if the damaged pixels are not visible. As panning operations do not change
framebuffer data, fast panning operations can be implemented in hardware.

As with plane damage iterators and for compatibility with legacy user
space, framebuffer damage iterators report a full framebuffer update
if no damage information has been provided. Compatible user space should
always set an empty damage if the framebuffer data did not change.

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
---
 drivers/gpu/drm/drm_damage_helper.c           | 122 ++++++++--
 .../gpu/drm/tests/drm_damage_helper_test.c    | 219 ++++++++++++++++++
 include/drm/drm_damage_helper.h               |  52 ++++-
 3 files changed, 366 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/drm_damage_helper.c b/drivers/gpu/drm/drm_damage_helper.c
index 557a4bcd7c31..ded73dbd49ab 100644
--- a/drivers/gpu/drm/drm_damage_helper.c
+++ b/drivers/gpu/drm/drm_damage_helper.c
@@ -169,6 +169,105 @@ int drm_atomic_helper_dirtyfb(struct drm_framebuffer *fb,
 }
 EXPORT_SYMBOL(drm_atomic_helper_dirtyfb);
 
+/*
+ * Framebuffer damage
+ */
+
+/**
+ * drm_atomic_helper_fb_damage_iter_init - Initialize the framebuffer damage iterator.
+ * @iter: The iterator to initialize.
+ * @plane_state: Plane state from which to iterate the damage clips.
+ *
+ * Initialize an iterator that returns the framebuffer damage provided by
+ * user space. It returns the full framebuffer size in case framebuffer damage
+ * is not present or a modeset happens.
+ */
+void drm_atomic_helper_fb_damage_iter_init(struct drm_atomic_helper_fb_damage_iter *iter,
+					   const struct drm_plane_state *plane_state)
+{
+	memset(iter, 0, sizeof(*iter));
+
+	if (!plane_state || !plane_state->fb)
+		return;
+
+	iter->fb = plane_state->fb;
+
+	iter->clips = (struct drm_rect *)drm_plane_get_damage_clips(plane_state);
+	iter->num_clips = drm_plane_get_damage_clips_count(plane_state);
+
+	if (!iter->clips)
+		iter->full_update = true;
+}
+EXPORT_SYMBOL(drm_atomic_helper_fb_damage_iter_init);
+
+/**
+ * drm_atomic_helper_fb_damage_iter_next - Advance the framebuffer damage iterator.
+ * @iter: The iterator to advance.
+ * @damage: Return a rectangle in framebuffer coordinates.
+ *
+ * Advances the framebuffer damage iterator to the next valid damage rectangle
+ * from the plane state's damage clips. Clips each rectangle against the
+ * framebuffer geometry and skips invisible entries. If no damage clips have
+ * been provided by user space, the entire framebuffer is reported dirty exactly
+ * once.
+ *
+ * Return:
+ * True if the output rectangle is valid, false if reached the end.
+ */
+bool drm_atomic_helper_fb_damage_iter_next(struct drm_atomic_helper_fb_damage_iter *iter,
+					   struct drm_rect *damage)
+{
+	const struct drm_framebuffer *fb = iter->fb;
+	bool visible = false;
+
+	if (iter->full_update) {
+		drm_rect_init(damage, 0, 0, fb->width, fb->height);
+		iter->full_update = false;
+		return true;
+	}
+
+	while (!visible && iter->curr_clip < iter->num_clips) {
+		drm_rect_init(damage, 0, 0, fb->width, fb->height);
+		visible = drm_rect_intersect(damage, &iter->clips[iter->curr_clip++]);
+	}
+
+	return visible;
+}
+EXPORT_SYMBOL(drm_atomic_helper_fb_damage_iter_next);
+
+/**
+ * drm_atomic_helper_fb_damage_merged - Merged framebuffer damage
+ * @plane_state: Plane state from which to iterate the damage clips.
+ * @damage: Returns the merged damage rectangle
+ *
+ * This function merges all valid framebuffer damage clips into one
+ * rectangle and returns it in @damage.
+ *
+ * For details see: drm_atomic_helper_fb_damage_iter_init() and
+ * drm_atomic_helper_fb_damage_iter_next().
+ *
+ * Returns:
+ * True if there is valid framebuffer damage otherwise false.
+ */
+bool drm_atomic_helper_fb_damage_merged(const struct drm_plane_state *plane_state,
+					struct drm_rect *damage)
+{
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_rect clip;
+	bool valid = false;
+
+	drm_rect_init(damage, INT_MAX, INT_MAX, -INT_MAX, -INT_MAX);
+
+	drm_atomic_helper_fb_damage_iter_init(&iter, plane_state);
+	drm_atomic_for_each_fb_damage(&iter, &clip) {
+		drm_rect_enclose(damage, &clip);
+		valid = true;
+	}
+
+	return valid;
+}
+EXPORT_SYMBOL(drm_atomic_helper_fb_damage_merged);
+
 /*
  * Plane damage
  */
@@ -236,8 +335,7 @@ drm_atomic_helper_damage_iter_init(struct drm_atomic_helper_damage_iter *iter,
 	if (!state || !state->crtc || !state->fb || !state->visible)
 		return;
 
-	iter->clips = (struct drm_rect *)drm_plane_get_damage_clips(state);
-	iter->num_clips = drm_plane_get_damage_clips_count(state);
+	drm_atomic_helper_fb_damage_iter_init(&iter->iter, state);
 
 	/* Round down for x1/y1 and round up for x2/y2 to catch all pixels */
 	src = drm_plane_state_src(state);
@@ -247,11 +345,10 @@ drm_atomic_helper_damage_iter_init(struct drm_atomic_helper_damage_iter *iter,
 	iter->plane_src.x2 = (src.x2 >> 16) + !!(src.x2 & 0xFFFF);
 	iter->plane_src.y2 = (src.y2 >> 16) + !!(src.y2 & 0xFFFF);
 
-	if (!iter->clips || state->ignore_damage_clips ||
-	    !drm_rect_equals(&state->src, &old_state->src)) {
-		iter->clips = NULL;
-		iter->num_clips = 0;
-		iter->full_update = true;
+	if (state->ignore_damage_clips || !drm_rect_equals(&state->src, &old_state->src)) {
+		iter->iter.clips = NULL;
+		iter->iter.num_clips = 0;
+		iter->iter.full_update = true;
 	}
 }
 EXPORT_SYMBOL(drm_atomic_helper_damage_iter_init);
@@ -278,16 +375,7 @@ drm_atomic_helper_damage_iter_next(struct drm_atomic_helper_damage_iter *iter,
 {
 	bool ret = false;
 
-	if (iter->full_update) {
-		*rect = iter->plane_src;
-		iter->full_update = false;
-		return true;
-	}
-
-	while (iter->curr_clip < iter->num_clips) {
-		*rect = iter->clips[iter->curr_clip];
-		iter->curr_clip++;
-
+	while (drm_atomic_helper_fb_damage_iter_next(&iter->iter, rect)) {
 		if (drm_rect_intersect(rect, &iter->plane_src)) {
 			ret = true;
 			break;
diff --git a/drivers/gpu/drm/tests/drm_damage_helper_test.c b/drivers/gpu/drm/tests/drm_damage_helper_test.c
index 0df2e1a54b0d..1da26d401d5a 100644
--- a/drivers/gpu/drm/tests/drm_damage_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_damage_helper_test.c
@@ -92,6 +92,216 @@ static void set_plane_damage(struct drm_plane_state *state,
 	state->fb_damage_clips = damage_blob;
 }
 
+static void check_fb_damage_clip(struct kunit *test, struct drm_rect *r,
+				 int x1, int y1, int x2, int y2)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_plane_state state = mock->state;
+
+	int src_x1 = 0;
+	int src_y1 = 0;
+	int src_x2 = state.fb->width;
+	int src_y2 = state.fb->height;
+
+	if (x1 >= x2 || y1 >= y2)
+		KUNIT_FAIL(test, "Cannot have damage clip with no dimension.");
+	if (x1 < src_x1 || y1 < src_y1 || x2 > src_x2 || y2 > src_y2)
+		KUNIT_FAIL(test, "Damage cannot be outside rounded plane src.");
+	if (r->x1 != x1 || r->y1 != y1 || r->x2 != x2 || r->y2 != y2)
+		KUNIT_FAIL(test, "Damage = %d %d %d %d, want = %d %d %d %d",
+			   r->x1, r->y1, r->x2, r->y2, x1, y1, x2, y2);
+}
+
+static void drm_test_fb_damage_iter_no_damage(struct kunit *test)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_rect clip;
+	u32 num_hits = 0;
+
+	drm_atomic_helper_fb_damage_iter_init(&iter, &mock->state);
+	drm_atomic_for_each_fb_damage(&iter, &clip)
+		num_hits++;
+
+	KUNIT_EXPECT_EQ_MSG(test, num_hits, 1, "Should return framebuffer size as damage.");
+	check_fb_damage_clip(test, &clip, 0, 0, mock->fb.width, mock->fb.height);
+}
+
+static void drm_test_fb_damage_iter_no_damage_no_fb(struct kunit *test)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_rect clip;
+	u32 num_hits = 0;
+
+	mock->state.fb = NULL;
+
+	drm_atomic_helper_fb_damage_iter_init(&iter, &mock->state);
+	drm_atomic_for_each_fb_damage(&iter, &clip)
+		num_hits++;
+
+	KUNIT_EXPECT_EQ_MSG(test, num_hits, 0, "Should have no damage.");
+}
+
+static void drm_test_fb_damage_iter_simple_damage(struct kunit *test)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_property_blob damage_blob;
+	struct drm_mode_rect damage;
+	struct drm_rect clip;
+	u32 num_hits = 0;
+
+	set_damage_clip(&damage, 0, 0, mock->fb.width, mock->fb.height);
+	set_damage_blob(&damage_blob, &damage, sizeof(damage));
+	set_plane_damage(&mock->state, &damage_blob);
+	drm_atomic_helper_fb_damage_iter_init(&iter, &mock->state);
+	drm_atomic_for_each_fb_damage(&iter, &clip)
+		num_hits++;
+
+	KUNIT_EXPECT_EQ_MSG(test, num_hits, 1, "Should return damage when set.");
+	check_fb_damage_clip(test, &clip, 0, 0, mock->fb.width, mock->fb.height);
+}
+
+static void drm_test_fb_damage_iter_single_damage(struct kunit *test)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_property_blob damage_blob;
+	struct drm_mode_rect damage;
+	struct drm_rect clip;
+	u32 num_hits = 0;
+
+	set_damage_clip(&damage, 256, 192, 768, 576);
+	set_damage_blob(&damage_blob, &damage, sizeof(damage));
+	set_plane_damage(&mock->state, &damage_blob);
+	drm_atomic_helper_fb_damage_iter_init(&iter, &mock->state);
+	drm_atomic_for_each_fb_damage(&iter, &clip)
+		num_hits++;
+
+	KUNIT_EXPECT_EQ_MSG(test, num_hits, 1, "Should return damage when set.");
+	check_fb_damage_clip(test, &clip, 256, 192, 768, 576);
+}
+
+static void drm_test_fb_damage_iter_single_damage_intersect_fb(struct kunit *test)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_property_blob damage_blob;
+	struct drm_mode_rect damage;
+	struct drm_rect clip;
+	u32 num_hits = 0;
+
+	/* Damage intersect with framebuffer geometry. */
+	set_damage_clip(&damage, 256, 192, mock->fb.width + 123, mock->fb.height);
+	set_damage_blob(&damage_blob, &damage, sizeof(damage));
+	set_plane_damage(&mock->state, &damage_blob);
+	drm_atomic_helper_fb_damage_iter_init(&iter, &mock->state);
+	drm_atomic_for_each_fb_damage(&iter, &clip)
+		num_hits++;
+
+	KUNIT_EXPECT_EQ_MSG(test, num_hits, 1, "Should return damage clipped to framebuffer.");
+	check_fb_damage_clip(test, &clip, 256, 192, mock->fb.width, mock->fb.height);
+}
+
+static void drm_test_fb_damage_iter_single_damage_outside_fb(struct kunit *test)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_property_blob damage_blob;
+	struct drm_mode_rect damage;
+	struct drm_rect clip;
+	u32 num_hits = 0;
+
+	/* Damage clip outside framebuffer geometry */
+	set_damage_clip(&damage,
+			mock->fb.width, mock->fb.height,
+			mock->fb.width, mock->fb.height);
+	set_damage_blob(&damage_blob, &damage, sizeof(damage));
+	set_plane_damage(&mock->state, &damage_blob);
+	drm_atomic_helper_fb_damage_iter_init(&iter, &mock->state);
+	drm_atomic_for_each_fb_damage(&iter, &clip)
+		num_hits++;
+
+	KUNIT_EXPECT_EQ_MSG(test, num_hits, 0, "Should have no damage.");
+}
+
+static void drm_test_fb_damage_iter_damage(struct kunit *test)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_property_blob damage_blob;
+	struct drm_mode_rect damage[2];
+	struct drm_rect clip;
+	u32 num_hits = 0;
+
+	/* 2 damage clips. */
+	set_damage_clip(&damage[0], 20, 30, 200, 180);
+	set_damage_clip(&damage[1], 240, 200, 280, 250);
+	set_damage_blob(&damage_blob, &damage[0], sizeof(damage));
+	set_plane_damage(&mock->state, &damage_blob);
+	drm_atomic_helper_fb_damage_iter_init(&iter, &mock->state);
+	drm_atomic_for_each_fb_damage(&iter, &clip) {
+		if (num_hits == 0)
+			check_fb_damage_clip(test, &clip, 20, 30, 200, 180);
+		if (num_hits == 1)
+			check_fb_damage_clip(test, &clip, 240, 200, 280, 250);
+		num_hits++;
+	}
+
+	KUNIT_EXPECT_EQ_MSG(test, num_hits, 2, "Should return damage when set.");
+}
+
+static void drm_test_fb_damage_iter_damage_one_intersect(struct kunit *test)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_property_blob damage_blob;
+	struct drm_mode_rect damage[2];
+	struct drm_rect clip;
+	u32 num_hits = 0;
+
+	/* 2 damage clips, one intersect framebuffer. */
+	set_damage_clip(&damage[0], 20, 30, 200, 180);
+	set_damage_clip(&damage[1], 2, 2, mock->fb.width + 123, mock->fb.height + 321);
+	set_damage_blob(&damage_blob, &damage[0], sizeof(damage));
+	set_plane_damage(&mock->state, &damage_blob);
+	drm_atomic_helper_fb_damage_iter_init(&iter, &mock->state);
+	drm_atomic_for_each_fb_damage(&iter, &clip) {
+		if (num_hits == 0)
+			check_fb_damage_clip(test, &clip, 20, 30, 200, 180);
+		if (num_hits == 1)
+			check_fb_damage_clip(test, &clip, 2, 2, mock->fb.width, mock->fb.height);
+		num_hits++;
+	}
+
+	KUNIT_EXPECT_EQ_MSG(test, num_hits, 2, "Should return damage when set.");
+}
+
+static void drm_test_fb_damage_iter_damage_one_outside(struct kunit *test)
+{
+	struct drm_damage_mock *mock = test->priv;
+	struct drm_atomic_helper_fb_damage_iter iter;
+	struct drm_property_blob damage_blob;
+	struct drm_mode_rect damage[2];
+	struct drm_rect clip;
+	u32 num_hits = 0;
+
+	/* 2 damage clips, one outside framebuffer. */
+	set_damage_clip(&damage[0],
+			mock->fb.width, mock->fb.height,
+			mock->fb.width, mock->fb.height);
+	set_damage_clip(&damage[1], 240, 200, 280, 250);
+	set_damage_blob(&damage_blob, &damage[0], sizeof(damage));
+	set_plane_damage(&mock->state, &damage_blob);
+	drm_atomic_helper_fb_damage_iter_init(&iter, &mock->state);
+	drm_atomic_for_each_fb_damage(&iter, &clip)
+		num_hits++;
+
+	KUNIT_EXPECT_EQ_MSG(test, num_hits, 1, "Should return damage when set.");
+	check_fb_damage_clip(test, &clip, 240, 200, 280, 250);
+}
+
 static void check_damage_clip(struct kunit *test, struct drm_rect *r,
 			      int x1, int y1, int x2, int y2)
 {
@@ -604,6 +814,15 @@ static void drm_test_damage_iter_damage_not_visible(struct kunit *test)
 }
 
 static struct kunit_case drm_damage_helper_tests[] = {
+	KUNIT_CASE(drm_test_fb_damage_iter_no_damage),
+	KUNIT_CASE(drm_test_fb_damage_iter_no_damage_no_fb),
+	KUNIT_CASE(drm_test_fb_damage_iter_simple_damage),
+	KUNIT_CASE(drm_test_fb_damage_iter_single_damage),
+	KUNIT_CASE(drm_test_fb_damage_iter_single_damage_intersect_fb),
+	KUNIT_CASE(drm_test_fb_damage_iter_single_damage_outside_fb),
+	KUNIT_CASE(drm_test_fb_damage_iter_damage),
+	KUNIT_CASE(drm_test_fb_damage_iter_damage_one_intersect),
+	KUNIT_CASE(drm_test_fb_damage_iter_damage_one_outside),
 	KUNIT_CASE(drm_test_damage_iter_no_damage),
 	KUNIT_CASE(drm_test_damage_iter_no_damage_fractional_src),
 	KUNIT_CASE(drm_test_damage_iter_no_damage_src_moved),
diff --git a/include/drm/drm_damage_helper.h b/include/drm/drm_damage_helper.h
index b5c686090351..0bbcbb715bd0 100644
--- a/include/drm/drm_damage_helper.h
+++ b/include/drm/drm_damage_helper.h
@@ -39,10 +39,50 @@ int drm_atomic_helper_dirtyfb(struct drm_framebuffer *fb,
 			      unsigned int color, struct drm_clip_rect *clips,
 			      unsigned int num_clips);
 
+/*
+ * Framebuffer damage
+ */
+
+/**
+ * drm_atomic_for_each_fb_damage - Iterator macro for framebuffer damage.
+ * @iter: The iterator to advance.
+ * @rect: Return a rectangle in framebuffer coordinates.
+ */
+#define drm_atomic_for_each_fb_damage(iter, rect) \
+	while (drm_atomic_helper_fb_damage_iter_next((iter), (rect)))
+
+/**
+ * struct drm_atomic_helper_fb_damage_iter - Closure structure for framebuffer damage iterator.
+ *
+ * This structure tracks state needed to walk the list of framebuffer damage clips.
+ */
+struct drm_atomic_helper_fb_damage_iter {
+	/* private: Underlying framebuffer. */
+	const struct drm_framebuffer *fb;
+	/* private: Rectangles in plane state's fb_damage blob. */
+	const struct drm_rect *clips;
+	/* private: Number of rectangles in plane state's damage blob. */
+	u32 num_clips;
+	/* private: Current clip that the iterator is advancing on. */
+	u32 curr_clip;
+	/* private: Whether need full framebuffer update. */
+	bool full_update;
+};
+
+void drm_atomic_helper_fb_damage_iter_init(struct drm_atomic_helper_fb_damage_iter *iter,
+					   const struct drm_plane_state *plane_state);
+bool drm_atomic_helper_fb_damage_iter_next(struct drm_atomic_helper_fb_damage_iter *iter,
+					   struct drm_rect *damage);
+bool drm_atomic_helper_fb_damage_merged(const struct drm_plane_state *plane_state,
+					struct drm_rect *damage);
+
 /*
  * Plane damage
  */
 
+void drm_atomic_helper_check_plane_damage(struct drm_atomic_commit *state,
+					  struct drm_plane_state *plane_state);
+
 /**
  * drm_atomic_for_each_plane_damage - Iterator macro for plane damage.
  * @iter: The iterator to advance.
@@ -61,20 +101,12 @@ int drm_atomic_helper_dirtyfb(struct drm_framebuffer *fb,
  * This structure tracks state needed to walk the list of plane damage clips.
  */
 struct drm_atomic_helper_damage_iter {
+	/* private: Underlying fb_damage iterator. */
+	struct drm_atomic_helper_fb_damage_iter iter;
 	/* private: Plane src in whole number. */
 	struct drm_rect plane_src;
-	/* private: Rectangles in plane damage blob. */
-	const struct drm_rect *clips;
-	/* private: Number of rectangles in plane damage blob. */
-	uint32_t num_clips;
-	/* private: Current clip iterator is advancing on. */
-	uint32_t curr_clip;
-	/* private: Whether need full plane update. */
-	bool full_update;
 };
 
-void drm_atomic_helper_check_plane_damage(struct drm_atomic_commit *state,
-					  struct drm_plane_state *plane_state);
 void
 drm_atomic_helper_damage_iter_init(struct drm_atomic_helper_damage_iter *iter,
 				   const struct drm_plane_state *old_state,
-- 
2.56.1

