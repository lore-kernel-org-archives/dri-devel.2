Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267F4606A681
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=T3tNRSzw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 300B7112D0C;
	Fri,  4 Dec 2026 07:59:48 +0000 (UTC)
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com
 [162.62.57.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF2941121ED
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796218894; bh=ztKCpPwZX3ovx8XyU2p/ZDXuh+AxSTZRnL4smx0qM5o=;
 h=From:To:Cc:Subject:Date;
 b=T3tNRSzwk5ZbA/ZKWDXzCkQTRxTX+YCGaKVUxj9ITDqJ9lcShV/kCd9k0D6oihGqH
 JAtxsAqKQmRsPdwW7GRkw25T7PSIbbdxaJBSPgOzZtN+4RhvVemih1/jCk8wOXlNWg
 rCi9dkf1GZMulhsy2deop5aV7sTy9RrKneMKdW+w=
Received: from server36.. ([2001:da8:b000:6213:beb0:6a82:aae7:bc0b])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id A5E078A0; Wed, 02 Dec 2026 21:41:30 +0800
X-QQ-mid: xmsmtpt1796218890tlugjn4o3
Message-ID: <tencent_108E6BD0C2683FCD678A1B68C99A5CFFF806@qq.com>
X-QQ-XMAILINFO: Nx5J06Esz7r7ltC7lyeslrm//T1+hMymGy9JzksxJeAZf6uET4eE8R5Ml4kxW1
 KxIbwRjdK1fj4NWzZaCLIwOYBCWMPeRCl9AwzmZxktjW51TgPg8pg+CoCDca0AogVSTG/+2+iIFl
 XYGDK7wa3pD1q5odrRxdswhyZ1OmInXgpVqRxQ7sFKWAej8lZMQIOoZmzeBZKfRaTPWXGYgOPGjS
 4iCAEQiGlfPhGgWtaQqgV84Rj0/YOS8jfc/nceWaxS4WIT+8MqdcRT4v00PjZe535RUydsLYtjOB
 OAfXCKE0rV1T/jVTVlRc3mI/JVH6hIdfZofXvp4iaI2oJUlHBp2/zfuApinnZm802eMSffSJRx/J
 KBpd6qFWVfTKaDRWL1NrhHCFwVIoB0L0/q0fGgYDBa2U6f6GKEPpsSEWjm8f/ZJFGb+51iUM+Pl0
 e1t1IXToraEm+LMaqrUKqzttXR3i/xaNT4ED1sYPJ0RgS1yK8L8lNKqzcXaoaVlYlvLFvLZdObAL
 4+Q1rVlJb+DjzeEjQl+YsdKeEY/HJtMwb2sdHDhEMPjV1NtZaaiwHI7yOhWTpxllzmdKwAA6esf3
 5igObQ4b2QRMKBorTpW2QSEXnfdVyfWk4uPKyAIUvBhsoHc+I7j31jU13noyqAGJDXRk9iYXPCxe
 hnfYjkg3r+c3LJHuwLYVc2usjTFLIqIgy3z6HDSmWSZHhnUs89uLde8IBIIDhPNbDabGc809WIZ9
 +fV0VHWP0rV9o0efLnJurc7/++sYHnInYIoSWKrg8dAWE116ksnx9Qgguu6E+W7ThHfFe5pPxP9U
 RT0uq4EjIZL16Dnh/KnToQkNoZuOu10Jaw7yKnGqTeM14IyBHbkdyFHsp6kRErbGkM6dDEDfs1Xa
 Ka1DldPLHC26FOA6wVoHb79YvH4trbUw6rLgabds1/YBW5oK493pcXGntEVbZ0jlD38y0DWVAlx3
 vGYz2282SypHau9EzpqQNB/kl6zkJHDggp7T40aSq8BrINRiJVm7BLUep2qnG7mDkXs6R7V5kmNu
 YhedxHDtRtmgqJYSA4219Mw1Rz4UTKw4Rcw8H+PA7MM97Ufl+h0oIF3WbcMOC+GYwqBQinnga1sV
 x+WgIr
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Syh-Xiong <1850029304@qq.com>
To: airlied@redhat.com
Cc: kraxel@redhat.com, dmitry.osipenko@collabora.com,
 gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] virtio: Handle vbuf allocation failure in panic path
Date: Wed,  2 Dec 2026 21:41:06 +0800
X-OQ-MSGID: <20261202134106.2810523-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

virtio_gpu_panic_get_vbuf() does not check the return value of
kmem_cache_zalloc(),so a failed allocation is followed by a
NULL pointer dereference.

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/gpu/drm/virtio/virtgpu_vq.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index d99fb9e326e8..0d7ae4447152 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -94,6 +94,8 @@ virtio_gpu_panic_get_vbuf(struct virtio_gpu_device *vgdev, int size)
 	struct virtio_gpu_vbuffer *vbuf;
 
 	vbuf = kmem_cache_zalloc(vgdev->vbufs, GFP_ATOMIC);
+	if (!vbuf)
+		return NULL;
 
 	vbuf->buf = (void *)vbuf + sizeof(*vbuf);
 	vbuf->size = size;
-- 
2.34.1

