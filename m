Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38788606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYbstVUG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81BC010EBF7;
	Wed,  9 Dec 2026 15:51:56 +0000 (UTC)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com
 [209.85.208.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2835710E4DA
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 02:49:34 +0000 (UTC)
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so549084a12.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 18:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796784572; x=1797389372; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ba9Xs7QzM92kmV1uJ36gSfZBoy0mFQvzwOQkKr/GDvY=;
 b=RYbstVUG4oOmzjRSwSKd+fpRyjmpNYWPxInxvVqxUHIPVaI9OUJZaDTjm1uIvg4kSQ
 yiyXJPR3pGgi23tvCDXdLE71y4ZIWOsvHYoERVHKzEouXxCpujQKN9duCGrz79EnnK79
 inijepgKLTql1SLz+skuokapECapicq5Yh3fyiJMfG7W/uAc+tUD/TlNUCmFgzsh4d+8
 NQI33nPWQ8OXicI0I6MukhYEfUO7dm7tWXcnpevAGUn3oWAG5y1rkfj51LjkzgjaK8zG
 nmjJumASxqau8Ce4IiNFwPdA+MDqkUfs1/YsWr+eEj2ucRYxo7BkHIdNShAafmgbUZf/
 RbbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796784572; x=1797389372;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ba9Xs7QzM92kmV1uJ36gSfZBoy0mFQvzwOQkKr/GDvY=;
 b=13RQhXfUnYsIlUwAT22VN2sVHr+e2eLVQgEJv5/vOsaK0Fe7ClS62PX42OhFTY/9lF
 +FD1PQSjINzduyvTAol4Mgd94KTetZCKMxCoWxEDKRFRV+3XGhCUb0/Jm2/tGJaoH+OI
 Z8xEephFFPQfE3YV0CNOBR/kXeVitfzsX6QF61DEpTcQwCtJT2+PwHAZup3wKgP3Xx99
 4ehQDdta6Kh/fsK9C7rkZFODRf/141bRcFl/7RzjRm128ipBEyi2PaxDWuSbTsatEHM5
 777M3kTnBWwrRokisHsz1ehbKczrk6w9Ireh75qW9IRkjGzl5tD69BkY/GrbI8niZLwv
 rVyQ==
X-Forwarded-Encrypted: i=1;
 AL+hErELsFQtYQ1EpAcY+Ah8wTGrP53VmnWtkisIg+fIsPDeZ6xxIzSRJnTTV+d/eIGSSoVSPWWR3ZVz/rs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGKo59xRYdCyrwKTSAoH4Vsv3fT2+T2uVurk7UWBmnp+BT54CCe
 3cdDpaBq2QzFVEoVDAyyZdRv9I/il9Ky7O6LzEUvens8x+bbGhlRy9U=
X-Gm-Gg: AZFdTZdZDPC30iuYLfKKusWI6/zNIOWe0ko90sbsD6Rc/ivOHtaDywYY+xHzzhvKBB/
 CPKap/6n0UwP7H6AQr+pJEgFtfJunSy4v33E0wsp8YuGBxVyRVhGyNHEaelsmTFufO6ex40MD2n
 25B0FOw40SkvUKquvoyTFLE3XvaDOQJ+VIVIjpeGb7NOMhHQzbLMnjd265KqR9RcIHILADOE2uA
 9ZSSMtLJuMeZKpV/pR2Gd2YhVUqF4ekjTSxmMBkQV5qTgqhCZhkRj7H5ZUklCnu48diXd+qgEH3
 2KoTVpxnm2+BbfPIadER04OMEo2zylKXZCs4GixZoGpvwMoC5U+bfj/sxu12i1okP9XIhMZbz1S
 Xwg8VzEXrCykfkuvbS+zY2Q+6XNiOuxKIm6A3pwzdOCeeHEesWjnf8w0HKoUIqUfOZ8OteGfUB+
 iL2O+18IzxZO3nPqQ9JfelDzBpnFYb74xUqpj6tIV2JzT77IcKfZL41UiaYv/OTTGr0HLEWXdyp
 75JNa/Y81cK34bwT1cefLV5FSnGRahq24weIm/Qm7FdexvMJUTCneUlnjJbd/8wwsFszTyoPCol
 SE+wNZmSjbDWnlWUrdzRRwDPyEFhpUWMMIK4i2qVqjBJlH1hMhAOUq1Fyl5VmSyT
X-Received: by 2002:a05:6402:4515:b0:6b5:4baf:ad96 with SMTP id
 4fb4d7f45d1cf-6be65dee904mr628787a12.17.1796784572411; 
 Tue, 08 Dec 2026 18:49:32 -0800 (PST)
Received: from megatron.lan (85-218-217-160.norlyscustomer.net.
 [85.218.217.160]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be66675a7dsm313454a12.34.2026.12.08.18.49.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 18:49:31 -0800 (PST)
From: "Thomas H.P. Andersen" <phomes@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Dave Airlie <airlied@redhat.com>,
 "Thomas H.P. Andersen" <phomes@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Subject: [PATCH] drm/nouveau/kms/nv50-: don't truncate the cursor offset to 32
 bits
Date: Wed,  9 Dec 2026 03:44:31 +0100
Message-ID: <20261209024615.80090-1-phomes@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:51:55 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

curs507a_prepare() stores the cursor surface offset in a u32. When the
cursor buffer is placed above 4 GiB in VRAM the cursor is scanned out
from the wrong address, and shows a 256x256 square of whatever other
buffer is there.

This happens in games that fill up VRAM.

Use a u64, like the rest of the offset handling.

Signed-off-by: Thomas H.P. Andersen <phomes@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/curs507a.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
index 5f2ff40388e7..4a53f6b113a2 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
@@ -80,7 +80,7 @@ curs507a_prepare(struct nv50_wndw *wndw, struct nv50_head_atom *asyh,
 		 struct nv50_wndw_atom *asyw)
 {
 	u32 handle = nv50_disp(wndw->plane.dev)->core->chan.vram.handle;
-	u32 offset = asyw->image.offset[0];
+	u64 offset = asyw->image.offset[0];
 	if (asyh->curs.handle != handle || asyh->curs.offset != offset) {
 		asyh->curs.handle = handle;
 		asyh->curs.offset = offset;
-- 
2.55.0

