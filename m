Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAD7606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEV25zeL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE8E710E348;
	Thu, 17 Dec 2026 08:04:22 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 417A710E1D7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:29:40 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-33fb4680717so4583607eec.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420579; x=1798025379; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v+TIC7hJXHboTszh3GtN1TxWKvZDDiQ0sPpJnnRcggU=;
 b=qEV25zeL9/zVChU9PtSYdv3QTSsBSr6OvLnkxkYkPQnqdiaMmHXkeQPHsXwMWgRpUc
 MPx6eW4TBaAdE/9Z3iaQ1Mp33dDlyI/dm4gPlnuihaGNryHFAhRXqlgWp2el3JzBRcH2
 iSZQ2jhKcpX6dy+kXofkqjhp52U1Ymd34KncDNGSwYUgicGrH4OYl/ifo5ac5hGsBuSX
 OrWOFLX2DaEeA6tn0bz5Ue6V8zST6yEnsrGY77+zbDyrZlZqzQ2MBjUf2cAng8dXRowk
 PACllwPV4sPo1Yz9Vm9bJMADvLvPYseeagFJPmtUpMjwha7sIYJPXMKTiUS69x6WRS9J
 ImBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420579; x=1798025379;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=v+TIC7hJXHboTszh3GtN1TxWKvZDDiQ0sPpJnnRcggU=;
 b=mJI/VbhqqG4ZaXR1uIwiVCNrVDkIvXOhSDeuh7rp6tQiqxVl/NLOA8jBj23uIZowVJ
 TzuXXq/c2M7jQrWvQu0PZBtCWBZGrHrvAErdF8OACzLE0im2EE4oM7LvIBvzH82PnUkH
 BEpsFuFBUc2zeb8WT1zXpTQCzlzHpbG8uNKlc1CmvewsGWfEgNDF7n/CoWfGUVr5IOR8
 7+zg3HC0gZNN/c9ZsfUwf/1HvgVWXHd/ryWKYLXF0Y4LfP97yx+VkPOPEWcs9YBf6cxE
 UDb2o2I6rGb+o0jM7/CFooq9KsCuK/49jJB7dzkx397JTsQ1qtkS5ljHucjNLG0cIAb0
 QJoA==
X-Forwarded-Encrypted: i=1;
 AL+hErECQhZcbGgb2MGI1/tK/ZUT+kFqe0Dg5kHbjqYLyHuxnMIBQpHMrF1G7ezZhXYgz2nfisxGE3BVxH8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG6UxX2gQ9NdfFU4TiVtg/ufclg27m8ZSKneMYgFz+7QULkZfVo
 Ffd/lsx7tq2Qp2W79GSaAVTF1KV0nCTGSqdMVTS/w3evRSoV5mIM+/Hz
X-Gm-Gg: AZFdTZe9QvSmJN9CESWPKbS/rNxBvSHIwfZL4oKlq1Z9cfL0t3x/KGaOCjx9jXFZjyZ
 oCFvoeqVx/JzQxm2cS7wMfWCMiuMIyKJWowf/xhf2MiVE6U+AmPp0/ozZpqo+JGIxJU0goWwV7w
 XsoQ8Qbqe40SkWKdUwMbfH6xGjwILQCPWtpMeaPDldLRItiLLt6aFBPY4BIFfsFaeD1UW3jbsOJ
 jcN8s+rVXvz8U5a4MVYc8fVRzCCWKfqFwYS+c97/rAKdBBo1ZnDSTvkFMKiICbzSHskj6Boinq8
 2wUCRFUsK7lxK8zZuuTLwV6pK5ANdOz5iAX5MPvT8TuPX/xxDIzWPdZjXNnqQSfXErN3ZrO4Ih+
 siJLaM8G81ywm4Qc3xf8Wab9U95bz8O/eJggXrE8oXpMma+DfK81eOzVizGlgFu81RFFwxfhArc
 yVf+D6nRjXR9nGuZix2djD7iQvPom3EV13XcyF3Ekut0vBGaIHm3NoVE9U3hYrImRaqdwPY9KZO
 7YQWWqUSPojaY8znA5G6UujFVBGaPM89A1Bd8SW3kra5QG2YYM4hq9HTja1W0tpkjyby4GrVRq4
 VLliejG5vHL+DmP1OeyiQMt/vR/J6sz/OBPJlKtdKGELhv8tyogEzNziOK3OUXVI5//D
X-Received: by 2002:a05:7300:72cc:b0:386:cf0c:8482 with SMTP id
 5a478bee46e88-38a577d22c0mr2315801eec.24.1797420579323; 
 Wed, 16 Dec 2026 03:29:39 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a682d0sm12456865eec.27.2026.12.16.03.29.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:29:39 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Subject: [PATCH v2] drm/nouveau/kms/nv50-: Reject unaligned linear framebuffer
 pitches
Date: Wed, 16 Dec 2026 07:29:30 -0400
Message-ID: <20261216112930.2740206-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152402.1115225-1-mateusseiboth@gmail.com>
References: <20261215152402.1115225-1-mateusseiboth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The display takes the pitch of a linear surface in units of 256 bytes
on the base and overlay channels before GV100, and in units of 64 bytes
on the window channels of GV100 and later. Neither
nouveau_framebuffer_new() nor nv50_wndw_atomic_check_acquire() checks
this on NV50 and later, so an unaligned pitch is silently truncated.

On a GTX 660 (GK106) at 1680x1050, a 6784 byte XRGB8888 pitch was
programmed as 6656 bytes, shorter than the 6720 byte line. The base
channel stopped with

  nouveau 0000:01:00.0: disp: chid 1 stat 00005080 reason 5 [INVALID_STATE] mthd 0080 data 00000000 code 00000012

and every later commit failed with -EBUSY, freezing the display.

Reject such framebuffers in the atomic check of the non-cursor planes,
so that a test-only commit fails with -EINVAL and userspace can fall
back. The cursor already checks its pitch in curs507a_acquire().

Cc: stable@vger.kernel.org
Reported-by: DarkForceFREEFIRE <77143384+DarkForceFREEFIRE@users.noreply.github.com>
Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/340
Tested-by: DarkForceFREEFIRE <77143384+DarkForceFREEFIRE@users.noreply.github.com>
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
Changes in v2:
- Also check the 64-byte pitch of the window channels on GV100 and
  later, as pointed out by the Sashiko review.
- Shorten the commit message.

The Tested-by is from v1 on GK106; the GV100 path is not tested on
hardware.

v1: https://lore.kernel.org/all/20261215152402.1115225-1-mateusseiboth@gmail.com/

 drivers/gpu/drm/nouveau/dispnv50/wndw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/wndw.c b/drivers/gpu/drm/nouveau/dispnv50/wndw.c
index 74eb1dfcc..42feafa27 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/wndw.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/wndw.c
@@ -309,6 +309,23 @@ nv50_wndw_atomic_check_acquire(struct nv50_wndw *wndw, bool modeset,
 			asyw->image.blocks[0] = fb->pitches[0] / 64;
 			asyw->image.pitch[0] = 0;
 		} else {
+			u32 align = 256;
+
+			/* The pitch of a linear surface is programmed in units
+			 * of 256 bytes on the base and overlay channels before
+			 * GV100 and of 64 bytes on the window channels of GV100
+			 * and later, so any other pitch would be truncated. The
+			 * cursor has its own pitch rule, see curs507a_acquire().
+			 */
+			if (nv50_disp(wndw->plane.dev)->disp->object.oclass >= GV100_DISP)
+				align = 64;
+
+			if (wndw->plane.type != DRM_PLANE_TYPE_CURSOR &&
+			    fb->pitches[0] % align) {
+				NV_ATOMIC(drm, "%s: linear pitch %u is not a multiple of %u\n",
+					  wndw->plane.name, fb->pitches[0], align);
+				return -EINVAL;
+			}
 			asyw->image.layout = NV507C_SURFACE_SET_STORAGE_MEMORY_LAYOUT_PITCH;
 			asyw->image.blockh = NV507C_SURFACE_SET_STORAGE_BLOCK_HEIGHT_ONE_GOB;
 			asyw->image.blocks[0] = 0;
-- 
2.56.1

