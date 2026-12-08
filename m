Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8FF606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBGoGhAX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C534510FBE5;
	Tue,  8 Dec 2026 15:43:50 +0000 (UTC)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23EB010E929
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:10:30 +0000 (UTC)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-cde0daf3a2aso1584175a12.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 21:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796706629; x=1797311429; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bEhxkPa4TQwgw7koUlYQ4XtghVmw7xw4Ot53i7nR0pY=;
 b=CBGoGhAX4qok97QOVfRNg57zJ5D7vpkqY4Hd2p/kpVZGsn7nevI++geAquzCBYhnwx
 2KlZgvAd1bE4BfL8HNHd9lBqnE0QJEzk//zURzr7v/bcg0dUgdU4a8bsissc1VuNq+r6
 Th1HEvTzB+o/A8V7MtIbYwxBwLM79OHZVOthVKpaF+bjS+jwZ6hrfb7i40ofvHhrAi7z
 vxUX3H78Nd7rOjDxbHTFwgDBPUY0vJ72A6QSrbB9tBQIK9bADDPZhdxaK8a4omsybLWn
 94kWLTzrBnGPsH3gpo16uzcdOYFBdoRh48RaiUZzfJN2LmSPevSa/g6zBYt0IdNI1HWE
 JbJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796706629; x=1797311429;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bEhxkPa4TQwgw7koUlYQ4XtghVmw7xw4Ot53i7nR0pY=;
 b=gJyz80qewXtgJ1XCBiT3Z9jKFuv+iw9Lw051SMIP771cNTBveXdzjOkpvfWKoyr/UN
 QmXo1yqWSmzx1h8Hc18OtDTmd0Cp0JhUoKwh6joRTVWvWLdzRRvuK8b+yKC084oH40nP
 +NrqrhXNK4fan64/WYj2r+VjiCyxIZPBRizlUyDD1OeDLQA9qWT7suAt+yTfHhL1H8Sc
 SiTj8yFcQ+mxML89H8Avm3kYfdjYeibRZqOQ5kvwj7X+xEPBMuWxNisTx5SVKHkp+cgK
 vDMcn4aMvUWXDHttw6UEacxg3ZFAYTe/uTxdVSVQDxMMLLSfTJRq4QoN0tKbWeFTyOvw
 wm4A==
X-Forwarded-Encrypted: i=1;
 AL+hErEOUChEh1Ex9rVGDPtVjiqn+FmgS+RkQ6MtZM+2RSXSsqDjJoR6mmbVcc9ZRm+cR3uriVYrpWoD9Gs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/B+zA/OhoreuLoYdjp8u6tu6guIqLAk97m4f2detW7Ahm6HqtJ
 rbTlavb2q+9575XxFa5VCBiWQbHJG8uv/zJR3yftESIPce4FzUSVWyw=
X-Gm-Gg: AZFdTZdQRyoGGc5SzRRSa5wa97qfF1HbgBKLj+skV+fvqRhqA9yk/Ao76gxBSjWhIes
 YqrmG6OF7W/49P/N5maWEh3litS2c9LE0uqMMs1I5Gz7/ttenAYLFHtAjpGhlId+n2ciwsPH/nk
 Z14I0eLQJzvEMoW6tCpiy/yGC9NyUA/NiLNRFMH08zkkcd1AwKA+g1WQK/BIP75CuSGiErhiDl9
 Jua7xaiUKpyc+AboqTSvQ6Wjb/YjU0bzhSarOOK6Z/2J6Rv0OpnQdo6uQtW9PgdzWzf97dMt6E6
 Q6ANT99TowIbotRI4e5A0soZ+inRMImIpxMhLqsKcLnfjQrwt8u3VmQiY9zdCGjrA97qFlnJ3Ty
 Wsn/aNd+YejFAoh4rrEVJVUEjD9FOSBQO0ItFdn9Kn7MpKg8HxXOIdmwygTZ3lHLRhtMCP1GMIB
 gmc2mVpNlZP1aLa90NwfM6UU+LIyVx5VFeXd1rJTy8tMPe8USOVMT18coj3X80RncAW91LZyUoM
 GAIsla4a+g7qr/xKy0SmeH2BoWzejsXk5ZWR8sz4F9YFSlwPgbiaaYnGE1DPlOgn729r3+ANCtp
 1gGBBKhJ5QOCkAGLawM37KqOF2UgXSIUfB9uJU7ByTZUlCZOWxvQ6MPsRV+J4h5suZuT
X-Received: by 2002:a05:6a21:71c7:b0:3e2:95fb:8d03 with SMTP id
 adf61e73a8af0-4156281ecd8mr9316994637.69.1796706629510; 
 Mon, 07 Dec 2026 21:10:29 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237fd92dsm6077710a12.27.2026.12.07.21.10.26
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 21:10:29 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Melissa Wen <mwen@igalia.com>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 Xuanzhe Yu <xuanzheyu6@gmail.com>, Yige Jiang <yigejiang86@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH] drm/v3d: Release out-syncs when extension parsing fails
Date: Tue,  8 Dec 2026 13:10:21 +0800
Message-ID: <20261208051021.17816-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

v3d_get_extensions() walks the extension chain of a submit ioctl. A
DRM_V3D_EXT_ID_MULTI_SYNC extension makes v3d_get_multisync_post_deps()
allocate se->out_syncs and take a reference on every out-sync syncobj.
If a later extension in the same chain is rejected, for instance because
its id is unknown, v3d_get_extensions() returns an error while se still
holds that array and those references.

v3d_submit_cpu_ioctl() releases them on that path through its error
labels, but v3d_submit_cl_ioctl(), v3d_submit_tfu_ioctl() and
v3d_submit_csd_ioctl() return the error directly. The array and the
syncobj references are leaked on every such call, so a render node
client can make the kernel leak memory without bound and keep the
referenced syncobjs alive forever.

Jump to the existing fail_submit label instead, so that
v3d_submit_put_post_deps() releases them. It only touches se->out_syncs
once se->out_sync_count has been set, which happens after the array is
fully populated, so this is also safe when the multisync extension
itself is the one that failed.

This was found by an LLM-assisted static analysis tool under
development, which reported it on the TFU path; the CL and CSD paths
were found by inspection. A reproducer confirmed the leak under QEMU
with no kernel change, and that this patch fixes it. Not tested on V3D
hardware.

Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed and tested them.
    
    A reproducer is available and will be sent to the maintainers
    privately, per Documentation/process/security-bugs.rst; it is not
    posted here.
    
    Testing (arm64, QEMU virt, device tree V3D 4.2 node backed by guest
    RAM, kmemleak enabled; 4096 failing SUBMIT_TFU calls made by an
    unprivileged process):
      v7.4-rc6 (292ac9b693fa), without this patch: unreclaimable slab
        +33428 kB; kmemleak: 4086 unreferenced objects allocated from
        v3d_get_extensions() <- v3d_submit_tfu_ioctl()
      v7.4-rc6 with this patch: +0 kB, no kmemleak reports
      v7.3.7 without this patch: +33408 kB, 4085 kmemleak reports
      Control run (same multisync extension, then an invalid BO handle so
      the ioctl fails later and goes through fail_submit): +164..172 kB,
      no kmemleak reports, with and without the patch.
    Not tested on V3D hardware.

 drivers/gpu/drm/v3d/v3d_submit.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_submit.c
index fc85ad4defb7..d46ea20f06a0 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -1105,7 +1105,7 @@ v3d_submit_cl_ioctl(struct drm_device *dev, void *data,
 		ret = v3d_get_extensions(file_priv, args->extensions, &se, NULL);
 		if (ret) {
 			drm_dbg(dev, "Failed to get extensions.\n");
-			return ret;
+			goto fail_submit;
 		}
 	}
 
@@ -1228,7 +1228,7 @@ v3d_submit_tfu_ioctl(struct drm_device *dev, void *data,
 		ret = v3d_get_extensions(file_priv, args->extensions, &se, NULL);
 		if (ret) {
 			drm_dbg(dev, "Failed to get extensions.\n");
-			return ret;
+			goto fail_submit;
 		}
 	}
 
@@ -1332,7 +1332,7 @@ v3d_submit_csd_ioctl(struct drm_device *dev, void *data,
 		ret = v3d_get_extensions(file_priv, args->extensions, &se, NULL);
 		if (ret) {
 			drm_dbg(dev, "Failed to get extensions.\n");
-			return ret;
+			goto fail_submit;
 		}
 	}
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

