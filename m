Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13181606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2FqGreX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 747FB10E3CC;
	Sat,  5 Dec 2026 06:34:57 +0000 (UTC)
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com
 [209.85.167.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D04A810E5D4
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:34:51 +0000 (UTC)
Received: by mail-oi1-f180.google.com with SMTP id
 5614622812f47-57e47de950fso1048971b6e.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 22:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796452491; x=1797057291; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6H8QeE4poUZLuHEMeWgkk18/vB9KXOI5GWZWZplw89M=;
 b=A2FqGreXuB6qeeDdIce6rbxVqKfzX8CbSJYCOxStu1zaG2XlzepUf4AxT5mu4KDyDF
 z1JSYqNlxISvNylLJdRPnEE3PtpdMgB7dRKKGXYMQaZxGHBw5VuOblv6t7fK2OFzR4jV
 vc3FkJkYmVZUS5EZYy41pwXEmw8rfRooi7y4cEdQfapylxSpEVVKAjM0BJ8yynCWN/kC
 RrHQGtztsoxGDbPprt/9SAvfYbBXIMwT9YawAxoB3OwSxqqoO7X1GI90gKPWl5+pnul1
 eTtcHBdBUCfqZRfCyltUsJ8nrojrMju5d6i9q7iNB14Kf33rKGtw+eRENW3C3XW0JYm+
 pE/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452491; x=1797057291;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6H8QeE4poUZLuHEMeWgkk18/vB9KXOI5GWZWZplw89M=;
 b=qzuZ08Gav2Yu5Qn83ciwHkwAFJm7HqrTD635wdr2y8dPp85VkJ8q7+FqSd+x08Mcde
 hS+q+Z5eN3KQWbSJ2ftV65KNv4qXin9dQWQ2cIiHL2eqi5XlQwpMkngXdSZeLselL5AT
 1byVMSSa9qZoPygNshPPuLNC8dPb2b8Y23LscjN+GO5AVpM//LRV3VpiWH3mmy/pR5JO
 2NkS7gLOVLHaelsMFjZaWfMWOAvy8DiliNV9HgfSfYB4WSRiXMaXVkoGMD/EKAdGZuAI
 Z6af5IxE/zpa14QGw8iN8hZXsNrkpyNR+nB6a5HPMM/prw9jop2aFT4FoiZOj2NHKgml
 vyfw==
X-Gm-Message-State: APuU4Z8XVeOWGFZ+E+y/IheX/YIWRsrHnXbPs13SwyoIA6RfElQr/eCN
 2BZA8noDNcWLd0NhbFaWNm7/P6/ukdBiDZ9YT5CAajR9J/RyBikNjat7
X-Gm-Gg: AZFdTZdFgNVNoQIL2ld1AfXnYL1c/tP1krWqkrkB2ANksN1FS4cjDvjUeLjcX2lLm72
 Sawaf2oGpOBgaICkttjA+tyvJnWIEGp3+zt5lIdP7gLx2jCWhuTRxuRhhOWQtOcA13o8a9E2BXJ
 VxezH1e4hKG8eBm8sdkZDl2Sy3NxCmnggVFmH0ihO+xK9P3W0KLA++2TvfUA8nvbfH0bvo+oaJO
 3rjo4fWj18tCtsDyfrJs8IJ/kXWwKHY8drKJBqgj/I6TXOx629Z9iVFp8B585ydZAclut+Qn8Gd
 I5HRed2+Bi6CI5X1LZ6a+W0frePtzglpQ0TdT9qouvrueeDp8ucQYL/LCoucsfT6GJQECrtojJs
 pNPOBuELAeeL6VUhydaoycmI436BAgkW31o23jXiZiIlU1mzrVj7aQuuSqvpDSfyzue65bP0Whx
 mFJJyEGoKngje3VNPIA1Un44ALn4MWFTLGkjay+zXHNiLpt+o6g8mYA7/pU/suU6V+6UDs+BFJh
 A7T/poJKPNRNRQH8nDbldxf68R4kDlHp7ZM47k0pzkT5qrg7okKr38Bs43qtjKpI2T3XcJfbwUm
 t36Ce8WpBd4I50QY0gOIlTSIotktoXgzd4kGxkcn7q3WLXS78Qjt+bYXA1yWZckjx0/cDwUNa1r
 jnq7r8TAgFA==
X-Received: by 2002:a05:6808:221a:b0:572:f8ec:532d with SMTP id
 5614622812f47-57f2073cdf9mr3956892b6e.23.1796452490993; 
 Fri, 04 Dec 2026 22:34:50 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f4316d6sm3281075b6e.2.2026.12.04.22.34.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 22:34:50 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	tipreaditya@gmail.com
Subject: [RFC PATCH i-g-t] tests/kms_virtio_damage: Check rotating dumb buffer
 scanout
Date: Sat,  5 Dec 2026 01:34:46 -0500
Message-ID: <20261205063446.57227-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When damage clips describe changes relative to the previous frame,
drivers that upload each dumb buffer independently must also account
for damage since that buffer was last displayed.

Test two- and three-buffer rotation with linear XRGB8888 dumb buffers
and atomic page flips. Paint the complete scene into the selected guest
buffer on each frame. Leave the damage blob unset for the initial
modeset and submit only the latest damage clip on subsequent flips.
Check the host scanout to catch stale pixels in the device's copy.

Pass a bidirectional file descriptor to the test through
IGT_VIRTIO_DAMAGE_CAPTURE_FD. The test sends one line per frame in the
form IGT_VIRTIO_DAMAGE <frame> <width> <height>. The host-side verifier
replies with a single '+' byte after checking the scanout against the
expected image. Both subtests skip if no verifier is configured.

OpenAI Codex assisted with test design, implementation, and validation.

Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>

---
diff --git a/tests/kms_virtio_damage.c b/tests/kms_virtio_damage.c
new file mode 100644
index 0000000..8140491
--- /dev/null
+++ b/tests/kms_virtio_damage.c
@@ -0,0 +1,153 @@
+// SPDX-License-Identifier: MIT
+
+#include "igt.h"
+#include "igt_kms.h"
+
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <poll.h>
+
+#define FRAME_COUNT 10
+#define TILE_SIZE 32
+#define MAX_BUFFERS 3
+
+static void check_scanout(int fd, int frame, int width, int height)
+{
+	struct pollfd pfd = { .fd = fd, .events = POLLIN };
+	char result;
+	int ret;
+
+	/* The host captures the presented scanout before the next commit. */
+	igt_assert(dprintf(fd, "IGT_VIRTIO_DAMAGE %d %d %d\n",
+			   frame, width, height) > 0);
+	do {
+		ret = poll(&pfd, 1, 10000);
+	} while (ret < 0 && errno == EINTR);
+	igt_assert_f(ret == 1 && (pfd.revents & POLLIN),
+		     "No scanout verification for frame %d\n", frame);
+	igt_assert_eq(read(fd, &result, 1), 1);
+	igt_assert_f(result == '+', "Host scanout mismatch on frame %d\n", frame);
+}
+
+static void paint_scene(struct igt_fb *fb, void *map, int frame)
+{
+	memset(map, 0, fb->strides[0] * (size_t)fb->height);
+
+	for (int i = 1; i <= frame; i++) {
+		int x = TILE_SIZE * i;
+		uint32_t color = (i * 0x123457u) & 0xffffff;
+
+		for (int y = TILE_SIZE; y < 2 * TILE_SIZE; y++) {
+			uint32_t *row = map + (size_t)y * fb->strides[0];
+
+			for (int col = x; col < x + TILE_SIZE; col++)
+				row[col] = color;
+		}
+	}
+}
+
+static void test_rotating_buffers(int drm_fd, igt_display_t *display,
+				  int capture_fd, unsigned int count)
+{
+	struct igt_fb fb[MAX_BUFFERS];
+	void *map[MAX_BUFFERS];
+	igt_output_t *output;
+	igt_crtc_t *crtc;
+	igt_plane_t *primary = NULL;
+	drmModeModeInfo *mode = NULL;
+	uint32_t flags;
+
+	for_each_crtc_with_valid_output(display, crtc, output) {
+		primary = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
+		if (!igt_plane_has_prop(primary, IGT_PLANE_FB_DAMAGE_CLIPS))
+			continue;
+		mode = igt_output_get_mode(output);
+		if (mode->hdisplay < FRAME_COUNT * TILE_SIZE ||
+		    mode->vdisplay < 2 * TILE_SIZE) {
+			mode = NULL;
+			continue;
+		}
+		igt_output_set_crtc(output, crtc);
+		break;
+	}
+	igt_require_f(mode, "No suitable output with FB_DAMAGE_CLIPS\n");
+
+	for (unsigned int i = 0; i < count; i++) {
+		igt_create_fb(drm_fd, mode->hdisplay, mode->vdisplay,
+			      DRM_FORMAT_XRGB8888, DRM_FORMAT_MOD_LINEAR, &fb[i]);
+		igt_assert(fb[i].is_dumb);
+		map[i] = igt_fb_map_buffer(drm_fd, &fb[i]);
+	}
+
+	for (int frame = 0; frame < FRAME_COUNT; frame++) {
+		unsigned int slot = frame % count;
+		struct drm_mode_rect clip = {
+			.x1 = TILE_SIZE * frame,
+			.y1 = TILE_SIZE,
+			.x2 = TILE_SIZE * (frame + 1),
+			.y2 = 2 * TILE_SIZE,
+		};
+
+		/* Damage is relative to the previous frame, not this buffer. */
+		paint_scene(&fb[slot], map[slot], frame);
+		igt_plane_set_fb(primary, &fb[slot]);
+		igt_plane_replace_prop_blob(primary, IGT_PLANE_FB_DAMAGE_CLIPS,
+					    frame ? &clip : NULL,
+					    frame ? sizeof(clip) : 0);
+		flags = frame ? DRM_MODE_PAGE_FLIP_EVENT : DRM_MODE_ATOMIC_ALLOW_MODESET;
+		igt_display_commit_atomic(display, flags, NULL);
+		if (frame)
+			kmstest_wait_for_pageflip(drm_fd);
+		check_scanout(capture_fd, frame, mode->hdisplay, mode->vdisplay);
+	}
+
+	igt_plane_replace_prop_blob(primary, IGT_PLANE_FB_DAMAGE_CLIPS, NULL, 0);
+	igt_plane_set_fb(primary, NULL);
+	igt_output_set_crtc(output, NULL);
+	igt_display_commit2(display, COMMIT_ATOMIC);
+	for (unsigned int i = 0; i < count; i++) {
+		igt_fb_unmap_buffer(&fb[i], map[i]);
+		igt_remove_fb(drm_fd, &fb[i]);
+	}
+}
+
+IGT_TEST_DESCRIPTION("Verify host scanout contents with rotating virtio-gpu dumb buffers");
+
+int igt_main()
+{
+	igt_display_t display;
+	int drm_fd, capture_fd;
+
+	igt_fixture() {
+		const char *value = getenv("IGT_VIRTIO_DAMAGE_CAPTURE_FD");
+		char *end;
+		long fd;
+
+		igt_require_f(value, "Requires a host scanout verifier\n");
+		errno = 0;
+		fd = strtol(value, &end, 10);
+		igt_assert_f(!errno && end != value && !*end && fd >= 3 &&
+			     fd <= INT_MAX && fcntl((int)fd, F_GETFD) >= 0,
+			     "Invalid IGT_VIRTIO_DAMAGE_CAPTURE_FD\n");
+		capture_fd = fd;
+		drm_fd = drm_open_driver_master(DRIVER_VIRTIO);
+		kmstest_set_vt_graphics_mode();
+		igt_display_require(&display, drm_fd);
+		igt_require(display.is_atomic);
+		igt_display_require_output(&display);
+	}
+
+	igt_describe("Verify that two rotating dumb buffers display all prior damage.");
+	igt_subtest("two-buffers")
+		test_rotating_buffers(drm_fd, &display, capture_fd, 2);
+
+	igt_describe("Verify that three rotating dumb buffers display all prior damage.");
+	igt_subtest("three-buffers")
+		test_rotating_buffers(drm_fd, &display, capture_fd, 3);
+
+	igt_fixture() {
+		igt_display_fini(&display);
+		close(drm_fd);
+	}
+}
diff --git a/tests/meson.build b/tests/meson.build
index 806320a..c146b30 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -69,6 +69,7 @@ test_progs = [
 	'kms_universal_plane',
 	'kms_vblank',
 	'kms_vrr',
+	'kms_virtio_damage',
 	'kms_writeback',
 	'meta_test',
 	'prime_vgem',
