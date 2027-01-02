Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B23606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 08:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EAoRhIK5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EB7610E1F2;
	Sat,  2 Jan 2027 08:41:14 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4159710E503
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 08:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Wl
 c4i2ivabdrlZhybLgsd5/+B5LX1Zq1a1BDXQ0E13Y=; b=EAoRhIK5yPUIUBgU+g
 HmcR0PUSsU1uGKwmPLYp21MhvsL7/NYxUGcyks1bDbnoLC/AD5S2J78DaRRXcLX3
 5mn8uVe7xc88MyIxh8RWdQVULgGJsWfQ/IiSf+HqhhxbSZCAvT/NUJ+KOztScnex
 khw3MPMI5aZlHrSAzRwuYXZdE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wD3HwgEuDhryDz2UA--.39075S2; 
 Sat, 02 Jan 2027 16:40:37 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: mripard@kernel.org, dave.stevenson@raspberrypi.com, mcanal@igalia.com,
 kernel-list@raspberrypi.com, maarten.lankhorst@linux.intel.com,
 tzimmermann@suse.de
Cc: airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/vc4: Account for consumed uniforms_size during validation
Date: Sat,  2 Jan 2027 16:40:36 +0800
Message-ID: <20270102084036.3262178-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3HwgEuDhryDz2UA--.39075S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF15ur13AFykJrW3CrWDtwb_yoW8ZrWkpr
 Wqqr15trWfXFWxK34UZw4xJFy5uwn0q3WUGry5u347CrZIq3W0qF1DKa43ZrZrX3W3Kr4v
 yw4DJFs7AryUt3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07URKZAUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QUYaGs4uAVQZwAA3B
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In validate_gl_shader_rec(), each shader iteration verifies that
validated_shader->uniforms_src_size fits within exec->uniforms_size
and advances exec->uniforms_u, exec->uniforms_v, and
exec->uniforms_p, but never decrements exec->uniforms_size.

When a command list contains multiple shaders or shader records, each
subsequent shader is validated against the full initial uniforms
buffer size. A local user with DRM render node access can therefore
cause out-of-bounds reads past exec->uniforms_u in the temporary
kernel copy buffer and out-of-bounds writes past exec->uniforms_v in
the exec BO, corrupting kernel or DMA memory.

Decrement exec->uniforms_size by validated_shader->uniforms_src_size
after validating each shader. Because validated_shader->uniforms_size
never exceeds validated_shader->uniforms_src_size, the remaining
destination capacity is always at least the remaining source capacity.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: d5b1a78a772f ("drm/vc4: Add support for drawing 3D frames.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/vc4/vc4_validate.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/vc4/vc4_validate.c b/drivers/gpu/drm/vc4/vc4_validate.c
index 565227657b43..3ac788912f46 100644
--- a/drivers/gpu/drm/vc4/vc4_validate.c
+++ b/drivers/gpu/drm/vc4/vc4_validate.c
@@ -903,6 +903,7 @@ validate_gl_shader_rec(struct drm_device *dev,
 		exec->uniforms_u += validated_shader->uniforms_src_size;
 		exec->uniforms_v += validated_shader->uniforms_size;
 		exec->uniforms_p += validated_shader->uniforms_size;
+		exec->uniforms_size -= validated_shader->uniforms_src_size;
 	}
 
 	for (i = 0; i < nr_attributes; i++) {

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

