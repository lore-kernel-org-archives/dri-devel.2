Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE15606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sts/DPvM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C8F710FC00;
	Tue,  8 Dec 2026 15:44:07 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6833510E082
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 04:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=AN
 Xw4iq0N8WtZeS516phdpRQONSAD5XXnsOoiBITheY=; b=Sts/DPvMvbE8YVkN/u
 StK6mIEzzRKmi8PLhDru/mT6pnjRBW+eClcEut7MY4EuO7E769xDKbxY1eK6Q8TU
 Y2Nks2lqENstDOewNid9lf7yxAZPclrzIwAG3jkjHRIqJJIrluVADO6r7cs9ogd7
 fd05qKjgazUD+yeLnUC5+tUpw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnT9hM5BRrBZe6Ng--.39036S2; 
 Sun, 06 Dec 2026 12:27:57 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: dri-devel@lists.freedesktop.org, stable@vger.kernel.org,
 Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/nouveau: reject zero/one-sized overlay destinations
Date: Sun,  6 Dec 2026 12:27:55 +0800
Message-ID: <20261206042755.38-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnT9hM5BRrBZe6Ng--.39036S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF13uF18ur4rAF45Xw4rGrg_yoW8CF47pa
 1fGa4a9w45Jr4I9w48AF4YyFW5uanYgF4agry5Cw1Sq34FyF1Yvr4I9w1a9r43Jry7Ww1f
 JFs7tr9xZr1xCa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piQeO7UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7Q0samsU5E1+lQAA3b
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pre-nv50 overlay planes compute

	nv10: NV_PVIDEO_DS_DX = (src_w << 20) / crtc_w;
	nv04: NV_PVIDEO_STEP_SIZE = ((src_w - 1) << 11) / (crtc_w - 1);

crtc_w/crtc_h come from the legacy SETPLANE ioctl.  __setplane_check()
only bounds crtc_w/crtc_h from above, and verify_scaling() compares with a
strict '<', so crtc_w == 0 (nv10: 0/0) and crtc_w == 1 (nv04: x/0) reach
the divisions.

Reject a zero destination size in verify_scaling() and a destination
smaller than 2 pixels in nv04_update_plane().

Fixes: 515de6b27f96 ("drm/nv10/kms: add plane support for nv10-nv40")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/nouveau/dispnv04/overlay.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv04/overlay.c b/drivers/gpu/drm/nouveau/dispnv04/overlay.c
index 214d511..6261fa0 100644
--- a/drivers/gpu/drm/nouveau/dispnv04/overlay.c
+++ b/drivers/gpu/drm/nouveau/dispnv04/overlay.c
@@ -94,6 +94,11 @@ verify_scaling(const struct drm_framebuffer *fb, uint8_t shift,
                uint32_t src_x, uint32_t src_y, uint32_t src_w, uint32_t src_h,
                uint32_t crtc_w, uint32_t crtc_h)
 {
+	if (!crtc_w || !crtc_h) {
+		DRM_DEBUG_KMS("Zero-sized destination: %dx%d\n", crtc_w, crtc_h);
+		return -EINVAL;
+	}
+
 	if (crtc_w < (src_w >> shift) || crtc_h < (src_h >> shift)) {
 		DRM_DEBUG_KMS("Unsuitable framebuffer scaling: %dx%d -> %dx%d\n",
 			      src_w, src_h, crtc_w, crtc_h);
@@ -383,6 +388,12 @@ nv04_update_plane(struct drm_plane *plane, struct drm_crtc *crtc,
 	src_w >>= 16;
 	src_h >>= 16;
 
+	if (crtc_w < 2 || crtc_h < 2) {
+		DRM_DEBUG_KMS("Destination too small for scaling: %dx%d\n",
+			      crtc_w, crtc_h);
+		return -EINVAL;
+	}
+
 	ret = verify_scaling(fb, 0, src_x, src_y, src_w, src_h, crtc_w, crtc_h);
 	if (ret)
 		return ret;
-- 
2.53.0

