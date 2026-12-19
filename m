Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AFC606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 06:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGVVPIBv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC12310E080;
	Sat, 19 Dec 2026 06:36:59 +0000 (UTC)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FF0910E080
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 06:36:53 +0000 (UTC)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f066274caeso15287875ad.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 22:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797662212; x=1798267012; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YR96nlS7p3Sf33q+o5nzOIyWc1lFvpFwV39V1cW8SkE=;
 b=cGVVPIBv+HniGBWC/CdpaHVIHmwFWKbk5jsm85F4rn1Y1/PQSpBqp/uJilbJMyV0rD
 z3LJAGbVCCgegPQwejknGYFyBY2RIBSd150exIXbJDeV9VwpEYvF645kBeSM5emFBf8/
 u0VJzAV98XVJ/rmY6o4nNW7PQBYSgUU4k7YXRBiXGPo+PfQOV/EXbdDsKernOhQ8+1up
 SFrerkIKHm9Q5sAu6rUu6UmIiAZfe1JVGPEFlntE2+jgB7vp1DoH6oNURgiHi+od+kqw
 GlfWYlz8XEnh0aWiKnZAlL4BixtmWF5RAjRrQqPgixaXfH1IKzzX2DarMlgPH+6l4Juf
 3Mfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797662212; x=1798267012;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YR96nlS7p3Sf33q+o5nzOIyWc1lFvpFwV39V1cW8SkE=;
 b=l701VflruYh+LGaQy/tiO699msQrTI+UntFcYhm5TuK8dCyIdirPujiR7MVlAyhWVb
 x1mRZusk1kyWHMO/0s+0GCFBLZpYMYnqmulfmJqVSkcw2qcDJqP8S5ZrjdTJ1laEqxCT
 QHqtC0XMAvT+/MMwZKe89bd+luCXpmzq0Vw3V9lLKgDAKNWajTj0OQxkOHv3O+papY64
 JnFprlnjau4+5f7ntJNAt3QdllfGI/8R3v4RX0zMIszL+BRwTB99PpX9CJ73c8rXdr+5
 Q+snQykUjWIocZzx4fgZPRK81T93wqBuTuMan7hpy3hf5+9uwYm8n0hyMOzsdZB3/8L3
 h7Mw==
X-Forwarded-Encrypted: i=1;
 AL+hErFaEdBu8VZaG4utCSeDiK/Srf8Ngqye1pcSV+UcxD+3nrM5NayvMbJeQz0sE5cPZ1VgKeamG/dE8Ls=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGNTT2dDPehm95UVDOQMSDCLp2XkcdqnysCSsoXr+Qc1vjyl4it
 cL9ndSz8GjjcrKjS9nXBqQEUaZ+S0dsbRGuF0RFZGF2Ha2wNx1ElnLE=
X-Gm-Gg: AZFdTZfp/zHc2tYBtyoneawg+Ikkhz27+0Cisz3gm+s3zZbMxbKvPjL9drxa6kn5ZQf
 l/Qip87p8eDgvHzg2FWlBAphPo0LRYZNo04zS8bDNi6MP3qG91QYCrIAp7aHiTQTO7F8yl8jv78
 95uAhn/5VI67oivT2OYib9UuyjESVds3JHqz97vhA51Gk2LlUb13ZRjwgkReAqjikRGfIQeNfny
 4VHLcB0bowg6wJH5zIFuxzGHcBEJquydmMzSxbLlkg3/7cwCGCjLMjmuwNnBTKdMwD2JwDQFDFA
 uApmHto9/rHFK9yK4gd0KSmm8frrZ9b45xb6GBb6WL7MueGENAqgW5FoDxxSKyXz1i682ZiVqAO
 JVjOg5lMpGta1vAhu9FQIzrqgizL4I30DTDdnWvi+YyVMDW0prUVdnwX2K8CLxvlc0hu0TV3oSm
 7FelASYW5pc2LmXrb4yQ7SweDV6NLyQt/UHB2+eUi/+POZT08exGCZpxzE5wlEsWcCdUZVgckVG
 N+UuoFWWC1OLkjxdAML55GS7fA9mCCU/ZzIclvaU7T1NYWEZnWE+mXngNKEk20fNb5klBsFLcd7
 OIe2I5kyTLhj5DJWPtrV0pUA1UO1u8YVhN+2vwvx4V5aS18HP4OMWMsRh6ZnYljqcPZCBLpqzs7
 foHdmOXxXCvPS
X-Received: by 2002:a17:903:8c7:b0:2df:8382:918b with SMTP id
 d9443c01a7336-2f58eb0eecfmr7091115ad.0.1797662212313; 
 Fri, 18 Dec 2026 22:36:52 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:9de1:1db:352e:5666])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a4ff7afsm5188095ad.35.2026.12.18.22.36.49
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 22:36:51 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: mcanal@igalia.com,
	mwen@igalia.com
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 xuanzheyu6@gmail.com, stable@vger.kernel.org
Subject: [PATCH v2] drm/v3d: Release out-syncs when extension parsing fails
Date: Sat, 19 Dec 2026 14:36:44 +0800
Message-ID: <20261219063644.44294-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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

From: Xuanzhe Yu <xuanzheyu6@gmail.com>

A MULTI_SYNC extension can allocate an output syncobj array and take a
reference to each syncobj in it. If parsing a later extension fails, the
CL, TFU and CSD submission ioctls return without freeing the array or
dropping the references.

Release the output dependencies when v3d_get_extensions() fails. Clear
the array pointer and count so the CPU submission ioctl can still run
its existing cleanup path without releasing the same resources twice.

Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Move out-sync cleanup into v3d_get_extensions(), as suggested by
  Ma=C3=ADra Canal. Clear the pointer and count for the CPU error path.
- Resend as a standalone patch with intact diff whitespace.
- v1: https://lore.kernel.org/r/20261208051021.17816-1-yigejiang86@gmail.com

The LLM-assisted refchecker static analyzer flagged the TFU path.
Source inspection identified CL and CSD. OpenAI Codex assisted with
reviewing the ownership paths and preparing the v2 patch.

 drivers/gpu/drm/v3d/v3d_submit.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_sub=
mit.c
index fc85ad4..f8fb48a 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -1025,7 +1025,8 @@ v3d_get_extensions(struct drm_file *file_priv,
=20
 		if (copy_from_user(&ext, user_ext, sizeof(ext))) {
 			drm_dbg(&v3d->drm, "Failed to copy submit extension\n");
-			return -EFAULT;
+			ret =3D -EFAULT;
+			goto fail;
 		}
=20
 		switch (ext.id) {
@@ -1052,16 +1053,24 @@ v3d_get_extensions(struct drm_file *file_priv,
 			break;
 		default:
 			drm_dbg(&v3d->drm, "Unknown V3D extension ID: %d\n", ext.id);
-			return -EINVAL;
+			ret =3D -EINVAL;
+			goto fail;
 		}
=20
 		if (ret)
-			return ret;
+			goto fail;
=20
 		user_ext =3D u64_to_user_ptr(ext.next);
 	}
=20
 	return 0;
+
+fail:
+	v3d_submit_put_post_deps(NULL, se);
+	se->out_syncs =3D NULL;
+	se->out_sync_count =3D 0;
+
+	return ret;
 }
=20
 /**

base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
