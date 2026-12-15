Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6CB606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 03:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pr3qXMoh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99F3510E356;
	Tue, 15 Dec 2026 03:35:21 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6B8F10E2AA
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:14 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so474486eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 19:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797305714; x=1797910514; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zaIH9PUJ16t6ANYHk4pECV8LTXisPjWCAoRiUxd7/3Q=;
 b=pr3qXMohkHOLnZFqjmsAulKA6nKkS/L9aHj4swotW1F1DoG3OV/nzoKyEdlDuQL3Lh
 gzod6ZtgCQ2gIDryROGCMEc2uQznWjjLep11i4FraWegtWBnoVQUwl2I3bprBxZl7jmG
 j6zbBZ+4/zNhAvKKjtzhHhGHOo/SyMEkYuAjDXkG0iNkrEIsuyfdxyqbYt8C54xxyajn
 L0Iock5UAmWCjwiiJ4Cr0m23pdkS1ISrXDqJBKqNXEwc3eHW6nmBzqF6wNPNOzJHQo82
 qoOnCpk0Gww4m/1ye3iXW37Z2EYjgsOCGR9pS1hQLWhvOVRgxQgpF0xI4khE6TXpnw40
 or1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797305714; x=1797910514;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zaIH9PUJ16t6ANYHk4pECV8LTXisPjWCAoRiUxd7/3Q=;
 b=I9YG6PCabbBLxDccmY3MKj0YAhfw0VTekVD7UwG2tpPPD0OReJXaP1/tKdmzA1aznQ
 JYKF32sVqYT3SiFJ120SzAh9zBEijLU2LnbxtoWoPR3blYYNzx5d5k78iOXadIpG3ruO
 9keWvgUy/r7XmRnxGBPnN/LlBXXuT7i5CA7JzbQk7xUA9amvRQKj+Qfs2aMN6PA4NwsX
 xRc0Lgq6tAa3FL0iPlaeDZO096sMMu/HJy3zCpmCMn0uGTdFEJw1iuC8xwYY2D0X9VYZ
 MCeRUdM5Eyd5OrT4gkNLBb8UoNpT0ETK0oKIg8wiAlPAHG5C/KnVpW/kbAXoWFnC0g/p
 6XyA==
X-Forwarded-Encrypted: i=1;
 AL+hErGszkVa+QvSuCvMgDtE5kXjh/seaSoNlg9z9to16PDD6VZhisg77hlL9B2j3u1nhnTIaCpFyuOTQMM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLi5QR5LOA7cVydAqDYw1C1zWjS9zrg234Koj8yyXH0Cjdf0s5
 9VX1x1JGYhDVBjudarhc60g7OBy2TkR81BqZQN8aYA5oQIETSKE0Kdzp
X-Gm-Gg: AZFdTZdETSfkN06kdPPzKdbdIBalQksuvy5293fXtO8e8awUeiRj8h8gmc21fHHVjNv
 J+bba0OWo/srfJ5BtZPJDqEaZm8qXxvSJa8Lto1PfjkwfYzXumzi64rrMOLyZIfMKOqb6rWFS0N
 +xn4C5+BtLJcnXAvZBK2BqnmQ2eogrA8dWv1reWihntKRjVn88y9SxjTDRfOxLyLsAyz3kHkdGB
 rTTNwdm/wVJAD4xwCslfDp5OzrNcWSyDFy/Lk9sv35yrDdonbeyvY6mj9nb0m+8LOhCVy0NUX1V
 +d3t0eM0rGIUt0PLTH8W0nx6w2JGkV5WrDb35E5spH8dCbP6kkyWAG2M5MGg2JRQ4g+Tu+1XiLF
 9BTPyCxZHmSg/bdSeuKR0BbHfOKqFSIp+y+bmF13MP+uvfPsE6Lx/ygSlOf/Wd7ci6OnwPyKah2
 F8yK+4qYyyPNgyxvyogZyxkV2iXq34OZH26/bL8lPCJ6W2Ing55YG6DYVw8yEHfoZxLN96RbEhZ
 elvM4CJURHztsgQTvN/Qu9fyiAwDZ/oLus+jq6EAJyM5rCuy+duOxaYpQwE6mVRh80h/0JmKT8C
 47P6saiYoh55/oQotWpyTqp9K4r+QDT/cDKam54mdoxzhWI+SjK6NUoFRvqMTEQsGHB4g7ld+8b
 j8mAW+1o7Jz1TrLsES7JCI2r8dTqhwTgiAQ==
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id
 5a478bee46e88-38a40b526d2mr1079564eec.29.1797305713610; 
 Mon, 14 Dec 2026 19:35:13 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net
 ([2601:647:4080:d44b:6a5f:662a:7c7d:1692])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a417b1da8sm1470794eec.2.2026.12.14.19.35.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 19:35:12 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org, David Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
 Chia-I Wu <olvaffe@gmail.com>, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, Cong Wang <cwang@multikernel.io>
Subject: [PATCH] drm/virtio: Scan out RGBA-ordered framebuffers
Date: Mon, 14 Dec 2026 19:35:11 -0800
Message-ID: <20261215033511.583109-1-xiyou.wangcong@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Cong Wang <cwang@multikernel.io>

The primary plane only takes XRGB8888 and ARGB8888, so Android's DRM
composer, which composes into ABGR8888 and XBGR8888 buffers, cannot
create a framebuffer and shows nothing:

  drmhwc: could not create drm fb -2
  drmhwc: Failed to create AtomicCommitArgs for frame composition.

The device has formats for this byte order. List them on the primary
plane, translate them for the device, and check a new framebuffer's
format against the planes instead of a list of its own.

A dumb buffer that is not a blob has a host resource created as
XRGB8888, so refuse an RGBA-ordered framebuffer on it. On devices with
virgl, where dumb buffers are not blobs, the plane thus lists formats a
dumb buffer cannot use. This is unavoidable, since a plane's format list
cannot depend on the buffer, and dumb-buffer clients normally use
XRGB8888.

Signed-off-by: Cong Wang <cwang@multikernel.io>
---
 drivers/gpu/drm/virtio/virtgpu_display.c | 24 ++++++++++++++++++++++--
 drivers/gpu/drm/virtio/virtgpu_plane.c   |  8 ++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/virtio/virtgpu_display.c
index dfc3aed03b8e..bd02585eb698 100644
--- a/drivers/gpu/drm/virtio/virtgpu_display.c
+++ b/drivers/gpu/drm/virtio/virtgpu_display.c
@@ -323,6 +323,20 @@ static int vgdev_output_init(struct virtio_gpu_device *vgdev, int index)
 	return 0;
 }
 
+/*
+ * The host resource of a dumb buffer that is not a blob was created as
+ * XRGB8888, and the device scans it out as that.
+ */
+static bool virtio_gpu_fb_format_fits(const struct virtio_gpu_object *bo,
+				      u32 format)
+{
+	if (!bo->dumb || bo->guest_blob)
+		return true;
+
+	return format == DRM_FORMAT_HOST_XRGB8888 ||
+	       format == DRM_FORMAT_HOST_ARGB8888;
+}
+
 static struct drm_framebuffer *
 virtio_gpu_user_framebuffer_create(struct drm_device *dev,
 				   struct drm_file *file_priv,
@@ -333,8 +347,8 @@ virtio_gpu_user_framebuffer_create(struct drm_device *dev,
 	struct virtio_gpu_framebuffer *virtio_gpu_fb;
 	int ret;
 
-	if (mode_cmd->pixel_format != DRM_FORMAT_HOST_XRGB8888 &&
-	    mode_cmd->pixel_format != DRM_FORMAT_HOST_ARGB8888)
+	if (!drm_any_plane_has_format(dev, mode_cmd->pixel_format,
+				      mode_cmd->modifier[0]))
 		return ERR_PTR(-ENOENT);
 
 	/* lookup object associated with res handle */
@@ -342,6 +356,12 @@ virtio_gpu_user_framebuffer_create(struct drm_device *dev,
 	if (!obj)
 		return ERR_PTR(-EINVAL);
 
+	if (!virtio_gpu_fb_format_fits(gem_to_virtio_gpu_obj(obj),
+				       mode_cmd->pixel_format)) {
+		drm_gem_object_put(obj);
+		return ERR_PTR(-EINVAL);
+	}
+
 	virtio_gpu_fb = kzalloc_obj(*virtio_gpu_fb);
 	if (virtio_gpu_fb == NULL) {
 		drm_gem_object_put(obj);
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 20aa3d108ecf..c529808991e6 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -39,6 +39,8 @@
 static const uint32_t virtio_gpu_formats[] = {
 	DRM_FORMAT_HOST_XRGB8888,
 	DRM_FORMAT_HOST_ARGB8888,
+	DRM_FORMAT_XBGR8888,
+	DRM_FORMAT_ABGR8888,
 };
 
 static const uint32_t virtio_gpu_cursor_formats[] = {
@@ -62,6 +64,12 @@ uint32_t virtio_gpu_translate_format(uint32_t drm_fourcc)
 	case DRM_FORMAT_BGRA8888:
 		format = VIRTIO_GPU_FORMAT_A8R8G8B8_UNORM;
 		break;
+	case DRM_FORMAT_XBGR8888:
+		format = VIRTIO_GPU_FORMAT_R8G8B8X8_UNORM;
+		break;
+	case DRM_FORMAT_ABGR8888:
+		format = VIRTIO_GPU_FORMAT_R8G8B8A8_UNORM;
+		break;
 	default:
 		/*
 		 * This should not happen, we handle everything listed
-- 
2.43.0

