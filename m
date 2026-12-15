Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC713606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 03:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxPhrOUx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2734310E44F;
	Tue, 15 Dec 2026 03:35:33 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE58C10E44F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:26 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38699cf08dfso387604eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 19:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797305726; x=1797910526; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VMZ0ipFdVfPn8/irddawTV7uTVdNIk6fXAlUVFcmynY=;
 b=RxPhrOUxzD02+xEVr4H/JkjVwDaL53ywhB7hhUuGy1ez6OZr5oc0iYzk0KFSVkaDPt
 1Ce8G2GeEKX++MTewb1JixfxBTgD9MRf/ytSTuhDRof4M5o3lbRMuCQC/VCNXE+snjea
 5j8NMPF2eNNxgOiz9t0sollCGl5GHzesvxjXzQurn1kJqHfrdToiJRIjhct38RpMBdhO
 5RiHl7i6Bd9BkqeIW1edjqywbgTp9QGcgNVWk8mYGDerJU/ZTyyKUydeVrqbjHXS4trK
 dmz7rceZVoI3IJ9O3hoV7mgJ3+chM7DPKAV5dzRZOKO1gIFm13WUnJ/v+JF8mQgrEH31
 LcxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797305726; x=1797910526;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VMZ0ipFdVfPn8/irddawTV7uTVdNIk6fXAlUVFcmynY=;
 b=lnNLYsMO283COC00885/XlEc2ET2mozse/T98c8MeEX/fnLYA4AsfyCfkoVXwOWrgG
 b3y/y9tyOz6xkt6z6sX4+NV9vbSAufsdhsiuRn5BZ2VvSc51EKwf0/JAYW6d5TTyc3wC
 o+6beKqkxeJwypGJwJg8iHAw06gkb/5SDdj0ySMztjXpGL+DSFyMc2vSqU95te4uM3e7
 sNUYT4dQPPuZ1e19egcdPDnKEbYTfJyhLVcW9fG8nL64aEUFkJeC/+9PhqRKzLaD413g
 2HEggQ4g2wgloD2t1vU15Q5M9jv3oSgBNja84fLyCkDfLWFlPMsstwyMfxwgXe436+vx
 MgQg==
X-Forwarded-Encrypted: i=1;
 AL+hErEngPIcWhYqfha2H6424lZC40aMNpYohde9BFBsX8OeDcC0P5HqjfzjaFPZyDcI12/y8pZLldre4h8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGYmtv01RbgWUr2/ptYJdM8l3PtzZd5twYWL8kIT0b5/Y09UlGe
 8wQQJ5w8dHP0n6wgkAYIwwx5ZaX2phXDaQIkvUh+yoxp0xVXwkmtYLGx
X-Gm-Gg: AZFdTZfDMu9Aae3hs4H9ab1gEDFGb1Ic5k83WATck1LmCa0AFkIiNBAFevuBLt5vKBR
 iP0tX+z9Y1q9725mxS3IXxypnTKr8Ch8/8GaSDAU9ka2/26ssKmnEuMWyIP6shFfP+e8OH9p82Q
 ysujVIetipETCMNyiZv84+zvT5nSnIFvmZVoTH579zOv3yqtLvIamy0bxXyb/Ogondx3Y/cWA4r
 y0/15dv+jKzku6YiK0LyDpI1+4Pn4OVXO+gUEKfBUUu31kyqSI+onEwWAUfJLCSH3i9ovQNb2PV
 jE6S+ILH5JFLTxzcX4b5Yzo+JOhHLgARSgcmX8t/HEQLN+vAU+993Oz1mHpwNs2TJTwkaGQNL49
 waQj6CitSlGBOGL7uxx7Fw8lDN4dsK1m2RBDQPRtx9+MTWnMO0If6FqEq28CiPeLATNlWDZxqMv
 DedzDJEKGZRi633PMQYEQnIYuIjfk8IPKm5tp1QPzo9xIKd/ylzjKvF8NLfk6OKwwuRbTotPFEj
 j24veUhWT+8+7Hgt1gGNVdN7CNz2MovKhHDWanb0zV7og+ZO1/m0ujWWI/L2dYHrkKQTCweyXi7
 GfboIkxlo6FVJVc4rquysMDPm3Dj4gHcLdsB/08c5zf9pcTOipaxN9/TTiyQHau+NtSJU/FJEqY
 IlWkRYBUjv5tv
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id
 5a478bee46e88-389fc93a7admr8721541eec.16.1797305725905; 
 Mon, 14 Dec 2026 19:35:25 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net
 ([2601:647:4080:d44b:6a5f:662a:7c7d:1692])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419cdbf8sm1471461eec.6.2026.12.14.19.35.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 19:35:25 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org, David Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
 Chia-I Wu <olvaffe@gmail.com>, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, Cong Wang <cwang@multikernel.io>
Subject: [PATCH] drm/virtio: Report blob_mem 0 for objects that are not blobs
Date: Mon, 14 Dec 2026 19:35:23 -0800
Message-ID: <20261215033523.583131-1-xiyou.wangcong@gmail.com>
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

blob_mem is an output of DRM_IOCTL_VIRTGPU_RESOURCE_INFO, but the ioctl
only writes it for blob objects. For any other object it is left
untouched, so the caller gets back whatever it passed in instead of a
value from the kernel.

This breaks minigbm, which allocates Android's graphics buffers. Its
variant of the structure overlays an input field and the first plane's
stride on blob_mem, and it takes a stride of 0 to mean that the kernel
has none to offer. With its input value 1 handed back, Android's DRM
composer creates its framebuffers with a pitch of 1 and the kernel
rejects them:

  [drm:drm_internal_framebuffer_create] bad pitch 1 for plane 0

Objects are allocated zeroed and only the creation of a blob sets
their blob_mem, so report it for every object. An object that is not
a blob then reports 0, which no VIRTGPU_BLOB_MEM_* value uses.

Fixes: 4429b5de01ad ("drm/virtio: implement blob resources: report blob mem to userspace")
Signed-off-by: Cong Wang <cwang@multikernel.io>
---
 drivers/gpu/drm/virtio/virtgpu_ioctl.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
index 81e70a12b356..0d8e3e5ffaae 100644
--- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
+++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
@@ -218,8 +218,7 @@ static int virtio_gpu_resource_info_ioctl(struct drm_device *dev, void *data,
 
 	ri->size = qobj->base.base.size;
 	ri->res_handle = qobj->hw_res_handle;
-	if (qobj->host3d_blob || qobj->guest_blob)
-		ri->blob_mem = qobj->blob_mem;
+	ri->blob_mem = qobj->blob_mem;
 
 	drm_gem_object_put(gobj);
 	return 0;
-- 
2.43.0

