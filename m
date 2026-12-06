Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF88606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 20:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMAG6lk+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2692C10EA2C;
	Sun,  6 Dec 2026 20:34:49 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FABF10EA52
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 20:34:42 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-385c497bf94so802812eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 12:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796589282; x=1797194082; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=90hDCSWEbdK/LRFDkM/0ya0MycujUn0nRPVTabgKr2g=;
 b=fMAG6lk+p956dJp5A72xOnr+Tx5ud2P1Zh/sbNE01SAyL5zx/oL688vuSVxAzbJesj
 5qF04trDTkIu1Jdg1LsqJZo7FaTrzW0i8DlbxdI/3XdeC67eMTE59AUrNEzqjorb7XYn
 ufFdqiO0WowxB17IP25XBq2m+o0h5qiQB62bWr/mrz7iYnUjWxrPh0DoFLbg2dROegzW
 Ieo5Wnx+LRvOYzO0q9tLK2CURKL2GofsG0tXnpRtdoqpApCmz9ZA8wKLf/1j5iAePnIG
 NwQ6T8my//11XZnxdKcrgOkywLb8UjyLmlWQD4vL+h81Jrie+Jxk/OsUAQxt6V9fdNLh
 r0dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796589282; x=1797194082;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=90hDCSWEbdK/LRFDkM/0ya0MycujUn0nRPVTabgKr2g=;
 b=W7i4KwsiBFefdBJTZ8x8hABoCPdF0/3/Z8NR8lS4ZOqMQdT9RHuS8bnpetU9CVR57g
 30THCKPPR+RfVrn0T/zeJDcWxQrok2U+Tdd1G+9TtlNoE8A4q8rDIPikxxT4lHGpEeSO
 hQwdVkxY4qvmJIpO32Q9Qh2rMLEprW5iljKTipTqjQ8JaY4wIVE1tAxfzKDZanaxk1Rw
 dvNspMj7Ta3IDjop+u2MXPnB4hYYzVHV2YSIR+bRyurHyzukqoWgjBTHwNDqtESqXwWM
 bGsOZ86p+Idk9B8WiQZXilj178xyGulu4jyWlVfsKfkP4DPJfMICdims7b190UUSwdiV
 R0HA==
X-Forwarded-Encrypted: i=1;
 AL+hErFD/l7zUsEVUYbq2nnAew9b5hFyp2FkDG2xQBXXEPo8XE4HakDSXCpwmuYl6559ihTxOMTv14rxi98=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH3veL3L6f/xQAvrnyAv1d+rs+Y04RDdhS0/q1m4jqn9CxS37Hn
 +njeDGYAcWgcyq+pDAJ1WX8fR+q3C7rSKCO9UTl2w4O4pZaHNdag+NSK
X-Gm-Gg: AZFdTZcMi2mNSUMLzjd1XK1tqaUh6GTKmpSGaGVVgFANVXH4t96YpgpY16swihMizCK
 vemtTduvhZk5Xflfef+73IGdyd0uY6avlosJfFS3rkKaShw+fICHoD3onLKPgrt+kI13JuCvQq9
 oWPC9baFxDPEkf+t2L1O0UQcvOz9yAjDOyrHwErJtJb5zOy0aXshJhGLdWhFmcdpI1a2bwVRkaV
 sk2+u/3CSt8Jkea6DXTmleNE275KaN2dn2v686neAf2aVxUHXISJELCkh6o7p82hLkFetY7I2fs
 OrLwhd0FlNbtuMtjRTDVBnbfYdyYcyVdjJWo5aGFTXHctWUHlhwBuoDKGoc+Qme1zftziVkA2Sy
 kvWXXwe+teTvu3jKR3sVkV81EhuL60ElsjyzXn3Kq37cuU8y8btngh178e1PEnfdLVCyuJ3eg2Y
 lV/9M7ZaOGQ+cJhiIIrOOqbRuXSp96BhUlZpC+UlLyxSh+IhT4Lz27VKzxxozOe6/34HvKjZJSX
 iO27F9NDXh+SHh08U0hIi/o76FTso7x+sqvY48oTKTQdWUunsgq/SVG2ih6JWmNfjWDHwxaVogj
 uKbwPVaXb+GT//OVuXFof+hPR027lb0GZM59Xw==
X-Received: by 2002:a05:7300:cc98:b0:358:3426:d601 with SMTP id
 5a478bee46e88-3875200e910mr9065382eec.2.1796589281609; 
 Sun, 06 Dec 2026 12:34:41 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38752211137sm35698185eec.23.2026.12.06.12.34.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 12:34:41 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH] drm/nouveau/dispnv50: support premultiplied alpha cursor
 blending
Date: Sun,  6 Dec 2026 17:34:30 -0300
Message-ID: <20261206203430.3754-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hook up DRM_MODE_BLEND_PREMULTI alongside DRM_MODE_BLEND_COVERAGE on
dispnv50 cursor planes across NV50, G82, GF119, GK104, GV100+ and
GB202+ heads.

Also fix GV100+ (headc37d_curs_set) and GB202+ (headca7d_curs_set),
which previously hard-coded K1 (premultiplied) cursor color factor
selection even though only DRM_MODE_BLEND_COVERAGE was advertised.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/atom.h     |  1 +
 drivers/gpu/drm/nouveau/dispnv50/curs507a.c | 15 +++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head507d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/head827d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/head907d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/head917d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/headc37d.c |  7 +++++--
 drivers/gpu/drm/nouveau/dispnv50/headca7d.c |  7 +++++--
 8 files changed, 40 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/atom.h b/drivers/gpu/drm/nouveau/dispnv50/atom.h
index c34a42ea9ac470..130f74be5ac24a 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/atom.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/atom.h
@@ -86,6 +86,7 @@ struct nv50_head_atom {
 		u64 offset:40;
 		u8  layout:2;
 		u8  format:8;
+		bool premulti:1;
 	} curs;
 
 	struct {
diff --git a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
index 5f2ff40388e7f6..bc388b93b45e35 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
@@ -151,6 +151,17 @@ curs507a_acquire(struct nv50_wndw *wndw, struct nv50_wndw_atom *asyw,
 		return ret;
 	}
 
+	switch (asyw->state.pixel_blend_mode) {
+	case DRM_MODE_BLEND_PREMULTI:
+		asyh->curs.premulti = true;
+		break;
+	case DRM_MODE_BLEND_COVERAGE:
+		asyh->curs.premulti = false;
+		break;
+	default:
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
@@ -165,8 +176,8 @@ curs507a_wndw = {
 	.acquire = curs507a_acquire,
 	.release = curs507a_release,
 	.prepare = curs507a_prepare,
-	// TODO: Cursors also support premulti, but we haven't hooked it up anywhere yet.
-	.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE),
+	.blend_modes = BIT(DRM_MODE_BLEND_PREMULTI) |
+		       BIT(DRM_MODE_BLEND_COVERAGE),
 };
 
 int
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head507d.c b/drivers/gpu/drm/nouveau/dispnv50/head507d.c
index 7fa1e0279d7df3..2e005eb8571d4e 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head507d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head507d.c
@@ -152,7 +152,10 @@ head507d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV507D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND) |
+		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV507D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV507D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND) |
 		  NVDEF(NV507D, HEAD_SET_CONTROL_CURSOR, SUB_OWNER, NONE),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head827d.c b/drivers/gpu/drm/nouveau/dispnv50/head827d.c
index 1545d576fe9c69..482f46b2cd7d45 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head827d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head827d.c
@@ -61,7 +61,10 @@ head827d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV827D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND) |
+		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV827D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV827D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND) |
 		  NVDEF(NV827D, HEAD_SET_CONTROL_CURSOR, SUB_OWNER, NONE),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head907d.c b/drivers/gpu/drm/nouveau/dispnv50/head907d.c
index 6c9e0438e55c35..52be00ed6fc67b 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head907d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head907d.c
@@ -184,7 +184,10 @@ head907d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV907D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND),
+		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV907D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV907D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head917d.c b/drivers/gpu/drm/nouveau/dispnv50/head917d.c
index 2d9aee0505100d..3fc917dab5241e 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head917d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head917d.c
@@ -91,7 +91,10 @@ head917d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV917D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND),
+		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV917D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV917D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/headc37d.c b/drivers/gpu/drm/nouveau/dispnv50/headc37d.c
index 2bcb3790fc10b0..0020c2df4e665c 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/headc37d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/headc37d.c
@@ -123,6 +123,9 @@ int
 headc37d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 {
 	struct nvif_push *push = &nv50_disp(head->base.base.dev)->core->chan.push;
+	const u32 factor = asyh->curs.premulti ?
+		NVC37D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1 :
+		NVC37D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1_TIMES_SRC;
 	const int i = head->base.index;
 	int ret;
 
@@ -139,8 +142,8 @@ headc37d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 
 				HEAD_SET_CONTROL_CURSOR_COMPOSITION(i),
 		  NVVAL(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, K1, 0xff) |
-		  NVDEF(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
-								     K1) |
+		  NVVAL(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
+			factor) |
 		  NVDEF(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, VIEWPORT_COLOR_FACTOR_SELECT,
 								     NEG_K1_TIMES_SRC) |
 		  NVDEF(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, MODE, BLEND));
diff --git a/drivers/gpu/drm/nouveau/dispnv50/headca7d.c b/drivers/gpu/drm/nouveau/dispnv50/headca7d.c
index 678cbc78ca9f07..c99ec5609699f6 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/headca7d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/headca7d.c
@@ -134,6 +134,9 @@ headca7d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 	struct nvif_push *push = &head->disp->core->chan.push;
 	const u32 curs_hi = upper_32_bits(asyh->curs.offset);
 	const u32 curs_lo = lower_32_bits(asyh->curs.offset);
+	const u32 factor = asyh->curs.premulti ?
+		NVCA7D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1 :
+		NVCA7D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1_TIMES_SRC;
 	const int i = head->base.index;
 	int ret;
 
@@ -157,8 +160,8 @@ headca7d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 
 				HEAD_SET_CONTROL_CURSOR_COMPOSITION(i),
 		  NVVAL(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, K1, 0xff) |
-		  NVDEF(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
-								     K1) |
+		  NVVAL(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
+			factor) |
 		  NVDEF(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, VIEWPORT_COLOR_FACTOR_SELECT,
 								     NEG_K1_TIMES_SRC) |
 		  NVDEF(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, MODE, BLEND));
-- 
2.56.1

