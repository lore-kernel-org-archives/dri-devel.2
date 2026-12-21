Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F69606A33F
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4AuIS6N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF3B410F5C5;
	Tue, 22 Dec 2026 08:35:21 +0000 (UTC)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com
 [209.85.218.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3455C10E3E7
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:26 +0000 (UTC)
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c56bf0629c1so107613566b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897144; cv=none;
 d=google.com; s=arc-20260327;
 b=AitiaK6bKsA/n3fm664cD0s7gdryuIVbPQ9YnsQgaOkLEWdNlnYuwN+EioLXBYJPUH
 YgfhdtcxdPtfSXwCCDyWdIhPwmxaTWmzVC2N6A+0icgjCT7ChMC59U8zRMNoIXvGV53J
 9lOzMR0RPbByDjv4AyVUe5jTiv46N6OHkFw6Ae+gG7MWTAkZ1w9LVNrcBVpM3kyzd8XY
 LTKMI0vjjS40Z3IT+JquUfgmypqOUe6zotc7Vix5MVnOLlaUfdvHsL0wOGberkR3TGhO
 4bcOSmuHmuHcc0IDxqchNspE0oi/Y0VCWCD4zQhmE+dnk8JoEzhPpujpoL/Fjy0uRtmO
 FZNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=SPriFnD0EaJGOcfAZq2Ar05l6Rx9dIxw3vAlYjii/04=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=Am7gcWSE6y3c+PLveppv7vmJUzWQa9mBpxPDca6PDi/PXp2OZim0XoANCFdwks+OK+
 JxfqaQRppHz/TJXl0tmHsk7hLDDTBTXyix9BCqGe75Iz+ZF2VCWOvJZNt3HV5Q3b4mkf
 14HvaLWSR8s/CE2ONHU25/iv0ybnHBUUpAGYIN0UAxfZ1IQ3yiX5gUtnPNd85Er35BPf
 qPAiiCp3Z8cePHQ9WXK/d6dEqvSQQdmJihPNgKkLfYOsBFmkYI9XKwXZni+dGj27TJqC
 Y6jpHKtDBlwVMX74gPu7rz+C3DPUr12i0crIYB/Q7+1mL9fa9EocRJAxt/wJjm1qQAfU
 1TXg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897144; x=1798501944; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SPriFnD0EaJGOcfAZq2Ar05l6Rx9dIxw3vAlYjii/04=;
 b=J4AuIS6N6MoLmeL6tNEZ2sPivSxCTnulmiwBKTLUNDbgd3ss7uwnpaV4kCIpK1UW9M
 jisCulC6D3dr7O61WZ4U4tcVSruqYESdIY4PxfHCS4/LWB8erSoeNP2m/DBdlcJcxJzg
 ZR2QDvvgUfDBuMExJTIIcG2qmbTipJ1g6ZKEssbtxRv/GiERAVgwWCt8RXIY5jZJEuYC
 eWitCFPHHwQLLRYCjTXORp2aO4i6FL8g6UZt/j0PKP0K/un0OchXpF1DMxSAImySpFHo
 IakZVxk7hwvNyLVCdQSXdUu3umgpGuNF5pnYmvUM5tuTqeIKoJCDUBCNwVda1Ra0z77R
 b5PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897144; x=1798501944;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SPriFnD0EaJGOcfAZq2Ar05l6Rx9dIxw3vAlYjii/04=;
 b=XjPzFHivGFDbo1ioBzlpb3KqrJrPKnLs+ni00P4KG085ltcatL7m629EIXm5aLkiQV
 QYLmRZ8xz/Uw2K0LS3uDnAUeD38VEjt9fDAyMfnFBApSI0s5Dj0789prQyywDjn0zE6u
 EvJJFFphG6+JW9vFUELH6m+C+jM9IeYkfLdKWGID16K12gqepBLnfFziuL0duBJns5tM
 6/FeDoTcYRzyQ/Bk7N4WkgzRgbU9YdibBLln2Jv34rYnS2qSjIkblPMhMRST8JYE0fzm
 q2WLN1uqzMQhfLUtaKWpTKxpREtrqc72SqYA7H/Ms2C7eNF4hyRHszHCH2EBbcRDdrMr
 BC9Q==
X-Gm-Message-State: AB4q+uFZxydMguE2svn5b8W7300uHy0mBKG215wkRj/W0eSYCvZ76D6j
 BoLI1KzAbdffd9V/IaBPeFkVbmCYDnyfrB22AonoVEUSFwlS9HIATfGA35YAY9ODl8MdZsnNdXj
 uYxp9IDD5/bYDFnM3ICxlHaUkrLXmfz8=
X-Gm-Gg: AZFdTZdIRToMHxDNp6nbXcrZg8lCNPaY6fQo8rGOb0Oh3MPsXKRyOfuQD0rnsSGBfT6
 7U8gRdNQYyMWdW29nZ0JNHrv42pzEJlqaUeGM/uJuRpzAhBuUirFhRSDTf+FdfaI23Rep0Lel/b
 v0tIS8laN4mfwtVPFGhxA58YOWKllBB0F4gcVAUpbmTYVnR4EzwODFHI6pbN+xTK/GLZHN4kugi
 pcA0PevaqgXW4cpdSx96qnd/J6sBO0CC/OFQ33aZtBskDpHXvwfe9BboqV3GvvNeBe80dwCsmX4
 sqN0BUYMfAfUd1g8bxZE473tw9zk+CvWmLkJsIZakeGs6BYsn4wvbUPZHLGKq7PA24KjA46nkan
 3yL6IPlqout+a75Rsea2nG4bn3/3aKsytUdr9rMZtEoUju64AmBUxqHtBj44=
X-Received: by 2002:a17:907:d0b:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c59ea8266bdmr5845266b.21.1797897144597; Mon, 21 Dec 2026
 15:52:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:23 -0800
X-Gm-Features: Aa3M54qRE4Vtdk5UTBkJV6aq_wMIEFUu_iVN6tY-KjpmIBO-ojSCwojl7XxDTPY
Message-ID: <CAG_2M58yx7fZFMX2onpRhGNuhji_tZ5=APMrCKv8dvjzQiuRrg@mail.gmail.com>
Subject: [RFC PATCH 10/13] drm/nouveau/ltc: invalidate GK107 L2 cache during
 system resume
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Perform an early L2 invalidate when restoring GK107 after a system
sleep operation.

Signed-off-by: John Syne <john3909@gmail.com>
---
 .../gpu/drm/nouveau/include/nvkm/subdev/ltc.h  |  1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c | 18 ++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c    |  6 ++++++
 3 files changed, 25 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
b/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
index 6429404..370672f 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
@@ -10,6 +10,7 @@
 struct nvkm_ltc {
 	const struct nvkm_ltc_func *func;
 	struct nvkm_subdev subdev;
+	bool resume_invalidate;

 	u32 ltc_nr;
 	u32 lts_nr;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
index 371892c..74d6014 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
@@ -107,6 +107,23 @@ nvkm_ltc_init(struct nvkm_subdev *subdev)
 	}

 	ltc->func->init(ltc);
+
+	/* Restore cache coherency before the graphics and copy engines start. */
+	if (ltc->resume_invalidate) {
+		nvkm_ltc_invalidate(ltc);
+		ltc->resume_invalidate = false;
+	}
+	return 0;
+}
+
+static int
+nvkm_ltc_fini(struct nvkm_subdev *subdev, enum nvkm_suspend_state suspend)
+{
+	struct nvkm_ltc *ltc = nvkm_ltc(subdev);
+
+	if (subdev->device->chipset == 0xe7 && suspend == NVKM_SUSPEND &&
+	    subdev->use.enabled)
+		ltc->resume_invalidate = true;
 	return 0;
 }

@@ -124,6 +141,7 @@ nvkm_ltc = {
 	.dtor = nvkm_ltc_dtor,
 	.oneinit = nvkm_ltc_oneinit,
 	.init = nvkm_ltc_init,
+	.fini = nvkm_ltc_fini,
 	.intr = nvkm_ltc_intr,
 };

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
index de71ba3..c824fb3 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
@@ -131,6 +131,12 @@ gf100_ltc_invalidate(struct nvkm_ltc *ltc)
 	nvkm_wr32(device, 0x70004, 0x00000001);
 	taken = nvkm_wait_msec(device, 2000, 0x70004, 0x00000003, 0x00000000);

+	if (ltc->resume_invalidate) {
+		if (taken < 0)
+			nvkm_error(&ltc->subdev, "GK107 resume L2 invalidate failed:
%lld\n", taken);
+		else
+			nvkm_info(&ltc->subdev, "GK107 resume L2 invalidate completed in
%lld ns\n", taken);
+	}
 	if (taken > 0)
 		nvkm_debug(&ltc->subdev, "LTC invalidate took %lld ns\n", taken);
 }
-- 
2.55.0
