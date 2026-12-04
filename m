Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4205606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 23:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6oj+2f8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C57110ECF6;
	Fri,  4 Dec 2026 23:13:39 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE47610ECF4
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 23:13:32 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so14372175e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 15:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796426011; x=1797030811; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bRAqNxF7H+ym+4gIonx65Bmt/wJ8borLUfOz8Id3Up4=;
 b=g6oj+2f80zFc5qCZaWpwazOWBImzdXH0EQVi/5n4kVInQI3SIDfbYmaAQa2wJwy27o
 s3kpk+dmuJZ8HCjFQ9bP6oVr3c+WjWqPal1Dnfav45w/wn7NcF3XD6k/jr6m1CCDx1E+
 /6WybKDs2f8diG/PO/hNQ/447OyuN3gvVu9rJ7s0pnQBuL1YrEP5RD5kTS+e13uCaxZ9
 jPodLm0MefXDh6VHM+ae2fI2NufWaSlqQvaOtBsXVITvCQp6U7jKwVldxd3nVAEEcG7E
 FndOeOxy6xy4pzhhREufLHonZyDxQBPsOu+1kbu63pfthQThvGnHMhNCP/EnCUn+/4Wb
 Yn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796426011; x=1797030811;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bRAqNxF7H+ym+4gIonx65Bmt/wJ8borLUfOz8Id3Up4=;
 b=QCCoo+6QxITob4TiYMobryjWOht2su04Kh5YEqj4rvutx0w6avNRNUzrq7TAJeUXvq
 k9tspkUgSxys7aW1dum406DsvZEOlcVFXkhqLmzCiKKnCwbo43iHu8DDgrFraBU9a5Xk
 WV88U6nDIgoTi1uGsUta+zSnrN33Pn8sc1VMTyIMiFpRVaZ6vijBGmQ5s8VL4DK4Nmox
 rUuaOKLYkXVMmTt7tSRTuMERVpxsfPGTp1tNTTXPblvzpEvu9FNUtWcEoD65Icr4jM7A
 Vvx6LSOogcvH9mZZHyLCCo0Y8BlqY3evXhMQt+a/BA6SEPDT9H0KlgqvgfwHpuzz5tkw
 3X5w==
X-Forwarded-Encrypted: i=1;
 AL+hErGg2OVUQTZ/eheeT/ZEMS5pnL0X8EOPmUwfR9McU9TIu0PUu/AS8ZroGVL3hCGJxX81mJfJYG0tNu0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8JCvX0MUKaADOVY1m4VczZYXtZAXHePVYrnCUNFgEaz0e/e6Yg
 +GP15opVzpOz7r/WUDFR15U90FafjtRsqQQ95gdai1rmzPa7t1PcNLsC
X-Gm-Gg: AZFdTZdRB1EHslX2uZ8nqEXPWcqGRAHzjMTEIiEzkdTbTxLj5MCW5HHymCcIbjxSN4o
 Fj4grsw+i+0ZEc/312/0BFOhTEKBYP0UDzx+fXV/6QwmvgbydC8E4SJ3w4jmJVNSsxXGzaQZxY7
 zxZQKm1Y+2clGH84agxSknJ660D5oaGjArEootlMTkquSzW3q3BuGz1Y6yCUMPKiJ63nEL95hd7
 8btQ1BpUTUOCsSQuXfPDDoXT3b/y0gdzUnPxKyRHb6TVlguMdtzMrSzCg8jEtsc8VXn5jknhonp
 b7DfLex9uA2hgHM1Uez52GvZS+BTcbvodDRZ3Z+iVKGOvikv1hGc3d5H/DR+UfAszDgSraWHC9b
 1wZlAUN3XqA8jZjOsUxe4nvJ+LKIuwmxQ19Nj190ZQwv0MIkRAo2+uom8QMtdIzNPagM0gU6E0W
 nckl42xlFvfD3UQopFMd8VNEgI8fS7bWH/H8MBxxG5tN4D9EgsQZzvpkq0rDcBiZL+O42TwgO7q
 NJukIAvpHpV5rTswjsmmSqQsV1l11iqCJMRT52V8y8rTQjOY92V+JI1aeQ3W4Md/zA+10B9ZcDz
 +qGzeml0QhzfYleL8z2QcLW6cmHl1RY+8G9ww5ySyuMGj67KErCB262syEJ2u95nzgEmWJOPz0x
 7rhlGEiOvXV5nThgu6FkMRB9BWSCDNzn2bT29Vhs=
X-Received: by 2002:a05:600c:8b86:b0:4bb:b7a7:8377 with SMTP id
 5b1f17b1804b1-4bbeb8df0dcmr58877365e9.32.1796426010992; 
 Fri, 04 Dec 2026 15:13:30 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm187638245e9.10.2026.12.04.15.13.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 15:13:30 -0800 (PST)
From: Julian Braha <julianbraha@gmail.com>
To: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com,
 simona@ffwll.ch
Cc: linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] drm/amd/display: cleanup dead link_hwss_hpo_frl.c
Date: Fri,  4 Dec 2026 23:13:27 +0000
Message-ID: <20261204231327.2982965-1-julianbraha@gmail.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The link_hwss_hpo_frl.c file in drivers/gpu/drm/amd/display/dc/link/ has
always been dead code, since it was created with:
commit fd2492667680 ("drm/amd/display: move link_hwss to link folder and
break down to files").

Commit bc33f5e5f05b ("drm/amd/display: create accessories, hwss and
protocols sub folders in link") deleted the header link_hwss_hpo_frl.h but
seemed to miss this link_hwss_hpo_frl.c file, when creating hwss/. 

Later, commit cbb8e2044b9e ("drm/amd/display: Add DC link support for
FRL") created a copy of link_hwss_hpo_frl.c in hwss/ which is not dead.

drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c is not referenced
by any Makefile, and is not included as a header.

Let's clean up this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../amd/display/dc/link/link_hwss_hpo_frl.c   | 62 -------------------
 1 file changed, 62 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c

diff --git a/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c b/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
deleted file mode 100644
index 4b5eccd994c4..000000000000
--- a/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
+++ /dev/null
@@ -1,62 +0,0 @@
-/*
- * Copyright 2022 Advanced Micro Devices, Inc.
- *
- * Permission is hereby granted, free of charge, to any person obtaining a
- * copy of this software and associated documentation files (the "Software"),
- * to deal in the Software without restriction, including without limitation
- * the rights to use, copy, modify, merge, publish, distribute, sublicense,
- * and/or sell copies of the Software, and to permit persons to whom the
- * Software is furnished to do so, subject to the following conditions:
- *
- * The above copyright notice and this permission notice shall be included in
- * all copies or substantial portions of the Software.
- *
- * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
- * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
- * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
- *
- * Authors: AMD
- *
- */
-#include "link_hwss_hpo_frl.h"
-#include "core_types.h"
-#include "virtual/virtual_link_hwss.h"
-
-static void setup_hpo_frl_stream_attribute(struct pipe_ctx *pipe_ctx)
-{
-	struct hpo_frl_stream_encoder *stream_enc = pipe_ctx->stream_res.hpo_frl_stream_enc;
-	struct dc_stream_state *stream = pipe_ctx->stream;
-	struct pipe_ctx *odm_pipe;
-	int odm_combine_num_segments = 1;
-
-	/* get number of ODM combine input segments */
-	for (odm_pipe = pipe_ctx->next_odm_pipe; odm_pipe; odm_pipe = odm_pipe->next_odm_pipe)
-		odm_combine_num_segments++;
-
-	stream_enc->funcs->hdmi_frl_set_stream_attribute(
-			stream_enc,
-			&stream->timing,
-			&stream->link->frl_link_settings.borrow_params,
-			odm_combine_num_segments);
-}
-
-static const struct link_hwss hpo_frl_link_hwss = {
-	.setup_stream_encoder = virtual_setup_stream_encoder,
-	.reset_stream_encoder = virtual_reset_stream_encoder,
-	.setup_stream_attribute = setup_hpo_frl_stream_attribute,
-};
-
-bool can_use_hpo_frl_link_hwss(const struct dc_link *link,
-		const struct link_resource *link_res)
-{
-	return link_res->hpo_frl_link_enc != NULL;
-}
-
-const struct link_hwss *get_hpo_frl_link_hwss(void)
-{
-	return &hpo_frl_link_hwss;
-}
-- 
2.56.1

