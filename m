Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C49A606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PsA+lTE0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3796511256C;
	Wed, 16 Dec 2026 08:35:02 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CA81112039
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:24:08 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-38a2dca7d39so1333476eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797348248; x=1797953048; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9TGktQrgyg9XKYgmYxgTbeysaDLKKjtEMG3zJ76WKz4=;
 b=PsA+lTE0P+3meudEtS6I8LtqwntgKw5EsQIeAj5OlEbAPMU7Q4YGy7X1H1HjTfoNki
 JNuqEzGzJvkPhoDa8STU4eLZo2ccR5IV6RzL343LO/59uUlVKTrtjukhrAyH1ORWCn7x
 GmNxS5iyAWYWlNxtX+Zj+ljDXcEvmQHl8pp2vHsHitF6abzL6FYac2kH31FjcOtWNAZl
 1rBCXHakIbl8vdoFc+H6CqBshxYKNlu2tUqA1xZ0OzW6T09tEtqlEDW0hAme04ilkAV3
 +ow66GJYiDkLi1MR5CPyWg7IyjqZ//YLL5aJXYiJU6aYtna5WM1+BZ5kZxi5qgEBzNKx
 pB7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348248; x=1797953048;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9TGktQrgyg9XKYgmYxgTbeysaDLKKjtEMG3zJ76WKz4=;
 b=pFgykDImnLKSK8hasyIB7gtV2jlTLZ/n6Cto45g8E2SB56ObIRdBiRqk3h7sgGLVaH
 ci4H+a/2uxItBcWsva71vZWp+YuT8yWHCLpb5azl2INCGRnwjskX5nDPyR4ptEbjF+Zv
 OIHsiPu+FN3IzP2uC9Zok52bchn43qW5yfVXi6ccxnz/RzMCdrhmXXWuR8KrGHJ7Dlbt
 +EGiKW0dmviHvaizvT7zQKOPXcC+zo7rh2dRxLtCEp5uemFQTiUtL2Pl1cpxN4Jezr7f
 VAL4M81O/TK0BFTrYRuco54ZvASq1u4Vlna/CFUaY0YuSsWd7IG/b+ayQP0EPvMDnRjY
 GHWg==
X-Forwarded-Encrypted: i=1;
 AL+hErHeY+WzuZp6nMjXQWFnfJ/L4JQv2feg5YKMs4ih1tHDUsldo4Udwyq7l0YX/CSCfNWYvCtOQ4OG9BQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEQSHOXJvBb2DXOwZAFssv1vGH7NPyLHwepd0Mr2YVI8dkwIITI
 FU2el7w6Z+lokyEaSJDkAbwDMHD8IoCOzLyn2ROT87mHp0Wn9lXAC9Ui
X-Gm-Gg: AZFdTZelLPGIUoL777kazeKdUIxoTzVk7SDufKHn0iRPE1Id4iUufp4ffQixm5Xbrx4
 8JnMPgNuXevU9zttNFGFT4SAHjXtMmLgPA03LU5lrFLjIufHImspckUUwajglOwvTBMo9LHZQsu
 L2qn0scWRV1RX+sF2ZDn93pfbofQTD5svge69OITOJKM5NBEu3LKtd6/NvUEAcrzbki78Bufir8
 4+qvEcyCIjZAEt1K2cu/CQmOt1efBogFKwfAS8eYjWFwn0CxW5ugMcFwL5TFxXxnnBGiela0/Xc
 ON7bjhbqdah6A68Oxs2ZkstWMs//dGfSIWRTUHjmJ5rfZoxP8qU/gKDkpSI0l8kqqsngiOpT0gc
 V9cmPTqK+DdoFOHpOFMyMaXKAHPO1RJ2t4YQbK/dFKJbgRyc/cJlY2Xq5upnLIn9e29ZJIgYASw
 tK5nkUPaUWZrzl+iCj4V2dkGQCo25ZK0n2ocf7MUv575XpVUfOge/vN+3OAQAojZWVDUxkkeDlf
 IQK+kHgF3TOYxtZmFY5tKvMBXH2v5btiQnK+iDydJvB8oZGVaRtziyOJxdp9SurXLUGRon0oFmF
 vmfOYa/kUl4H+MbsaX7s0mj66UY8CDbLAexuLL57Ya/6jGcL
X-Received: by 2002:a05:7301:380b:b0:386:b0ea:327d with SMTP id
 5a478bee46e88-389fc8044bbmr11302068eec.5.1797348247633; 
 Tue, 15 Dec 2026 07:24:07 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm1811580eec.15.2026.12.15.07.24.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:24:07 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Subject: [PATCH] drm/nouveau/kms/nv50-: Reject linear framebuffers with a
 pitch not aligned to 256 bytes
Date: Tue, 15 Dec 2026 11:24:02 -0400
Message-ID: <20261215152402.1115225-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

On a GeForce GTX 660 (GK106) driving a 1680x1050 monitor the display
froze for good a few seconds after the compositor started. The kernel
log shows the base channel stopping on an exception:

  nouveau 0000:01:00.0: disp: chid 1 stat 00005080 reason 5 [INVALID_STATE] mthd 0080 data 00000000 code 00000012

after which the channel never completes another update and every
following atomic commit fails with -EBUSY.

The compositor scanned out a linear XRGB8888 framebuffer whose pitch is
6784 bytes, aligned to 128 bytes. nouveau_framebuffer_new() only asks
for 64 byte alignment, and nv50_wndw_atomic_check_acquire() accepts any
pitch for a linear surface. The base and overlay channels before GV100
however take the pitch of a pitch-linear surface in units of 256 bytes
(base507c, base827c, base907c, ovly507e, ovly827e and ovly907e all
program SURFACE_SET_STORAGE_PITCH with pitch >> 8). The 6784 byte pitch
is therefore programmed as 6656 bytes, less than the 6720 bytes of a
line, and the channel raises INVALID_STATE.

Reject such framebuffers in the atomic check of the base and overlay
planes on display classes before GV100, so that userspace gets -EINVAL
from a test-only commit and can fall back to another configuration
instead of wedging the display. The cursor already has its own pitch
check in curs507a_acquire(), and the window channels of GV100 and later
take the pitch in units of 64 bytes, so neither is affected.

Cc: stable@vger.kernel.org
Reported-by: DarkForceFREEFIRE <77143384+DarkForceFREEFIRE@users.noreply.github.com>
Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/340
Tested-by: DarkForceFREEFIRE <77143384+DarkForceFREEFIRE@users.noreply.github.com>
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/wndw.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/wndw.c b/drivers/gpu/drm/nouveau/dispnv50/wndw.c
index 74eb1dfcc..f0e4bb2d2 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/wndw.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/wndw.c
@@ -309,6 +309,19 @@ nv50_wndw_atomic_check_acquire(struct nv50_wndw *wndw, bool modeset,
 			asyw->image.blocks[0] = fb->pitches[0] / 64;
 			asyw->image.pitch[0] = 0;
 		} else {
+			/* Base and overlay channels before GV100 take the pitch
+			 * of a linear surface in units of 256 bytes, any other
+			 * pitch is cut short and the channel stops with an
+			 * INVALID_STATE error. The cursor has its own pitch
+			 * rule, see curs507a_acquire().
+			 */
+			if (wndw->plane.type != DRM_PLANE_TYPE_CURSOR &&
+			    nv50_disp(wndw->plane.dev)->disp->object.oclass < GV100_DISP &&
+			    fb->pitches[0] % 256) {
+				NV_ATOMIC(drm, "%s: linear pitch %u is not a multiple of 256\n",
+					  wndw->plane.name, fb->pitches[0]);
+				return -EINVAL;
+			}
 			asyw->image.layout = NV507C_SURFACE_SET_STORAGE_MEMORY_LAYOUT_PITCH;
 			asyw->image.blockh = NV507C_SURFACE_SET_STORAGE_BLOCK_HEIGHT_ONE_GOB;
 			asyw->image.blocks[0] = 0;
-- 
2.56.1

