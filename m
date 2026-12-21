Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A46606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNf10EIF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0A0A10F3BB;
	Tue, 22 Dec 2026 08:34:21 +0000 (UTC)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com
 [209.85.208.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22BBC10EE28
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:22 +0000 (UTC)
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6b8977f2785so213680a12.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897140; cv=none;
 d=google.com; s=arc-20260327;
 b=ViH4lKnKMnDVFnAdehkIjBGGil3IUMUFRxYSe98vbno5dWqHbZOCcPCEckTwWggoCR
 aNdeznnr+D7uU8CyTVfeE8MOBrfnsvvx43qoKjTWkrjwf/KYdnVHxoAUVbkWrwhgBcBL
 roaiNPHmEeEsboiv7b2OMUn9ZPE3AfCFNXkge/5akOaMcC4IxylfxBnfLwrbnoPNTzDo
 L+USHS++jbasln5gQPv0pvQ1GuGB/zTdHpmhgaEGS+ReTufNYmSgMvy1BBD9nhW/qswf
 oy6eUfcUXCnJVOU0+G4jrnYGyyp3vk6nuYtNOtBGJ/NxjeqCeH02AC087nVaahyi5ZAM
 2YHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=+V4x0aRlqsLInxFWOdiFyjBg+wL/AOh0Crq8g/a03Eg=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=WiP3cmDGyEPu0J8TiNoFqCI3wWXFfOrH07MUuSuowY+fqzf9vpRLPmpVtK7fAKAqsU
 DwGenMy4HPPXahQGhNU0mvD1MbzWP8LwG5ZH6w4J3RxLH22yG0aTy5jCpZCktlCBpvnn
 Sev/fHaF8JdDPiUuV6nXu18GGEXrm+vseDBHoqpmu2CT5DdHaxlssGAUkhBNJKCpW+BI
 SgsfGdIg1c/+CZVYliu4On3knddUygNYXdhWSanNr7Es+P/7wxhOsOxYWLGJZ+ppB/cb
 jHzd2SoZfZUEYy62orOLi+MmJFQ/pkxbiRanWSQ26zJ2kz2vvv2d95ob4/kbgMcnvPOo
 lR5Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897140; x=1798501940; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+V4x0aRlqsLInxFWOdiFyjBg+wL/AOh0Crq8g/a03Eg=;
 b=WNf10EIFFR05VJobO7Ug2GGOiSWgZuuXJF0dOJ4zZgNG5St6Oz9d3jraH4KIlG5H8W
 ktIdV02fS5HT7fB0TFEISL5Oh4qlFj149n3J8wODOnoJ28rFH7n5eB3rPt5bR3WyNuCA
 W/dLHN1qC/oke5NWM+M+vAxKfG5qrJuqabNI/4oY4z2Wu8ugROzQr8wHL3KgE5ZQzAGV
 UMfc7UnHOL9Wikc8oo0t6pyDeMcJRIB8X9tWS+djtnfj98R7jivxoCoGrPNqTjz/bX0q
 dKZuin3mv0+CRtuANGb/DpW4DP3npJNZM+ibmzRWvp5ooEZ9G+DfOQ6TFXLU4XuYfyh3
 yTTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897140; x=1798501940;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+V4x0aRlqsLInxFWOdiFyjBg+wL/AOh0Crq8g/a03Eg=;
 b=1+dGME8BvhAgVb9sAEb9e3G2tTEBerIOSZwa9Q6OQbGkszlrwUSRVO0FZApWwd2eah
 w3FsyvjRVlYTpYkEwZEgqXKvFpf4Em0Y/X4kpl07H34jrkrj98q0X8YgYCWc4isI8cJs
 IDJrC3NDNbOi+8A0hLVIglIs2aBJ1w9/xQ+nnm+InMDdwtwAcV1hC+sLp+bW6xys5DzD
 eIrUyIRw+kIgY0WNak8wOJcwwHc6SWDrDUpNjUNE0V5AkupiDCb9MNSgtx7hQWAtUi79
 Z6XhgV8LCoqr3ox7it0wa79pAmYqYlEX/s0IZ0CO3gKm4luaK13UspdqeP3zCWO2tc0q
 z6kA==
X-Gm-Message-State: AB4q+uGN+cZIEcMEnE6ja1AONrJZtkKdHWGw78w3xG1unbXoLH/o2uOc
 3Wkie0XoF4rWfQBUGkGwKLW17XhjrQgG4euMMYgO0MdpFTOMIwmaaO+pOofO5X9x6ja6HEMWns9
 QhZ1iGZOviaBEq6npbHo7y8oESSVV4FQ=
X-Gm-Gg: AZFdTZf6qhLyr8Zq57VI+41oRWuEQTacUjzQxrBi4yVqgE6cnaTFiqswe3gYUUJlnJO
 rs9I94++JIPalefZraK0FCVYMRLcvb4cZyF+fvj7fFWLb2wUh7uwpx+Pg5mg+Dp/BT1anHmRC7J
 ugkTE6RT+GH78kRyr9DebHq2dV/HXqEY1bt56bVSmlCv3DQOgzr+SN0GqZoRC5A6xEoxLV9ETqs
 hZowekoaKD5QygUEKfDn3UQ+0hNk43KR1YKlQTGvFayBo5YHEpwBsR0PNbBc+rX4EpN/wDOn1NU
 fDvPPDk/c2kmhQzLIU3OJkk9vH9QfYGvOcsKcQPeQtrgMYV9q5XISAemINL7j7ADiQMHwDRvsvM
 gmvAypiZHj582HRMhcj1QJ2F3VSf2BHTe18LkG6ytXYPqO5rlCx41FpPHRV6Q/PG4Lm876V1rjT
 tevUvB
X-Received: by 2002:a05:6402:2343:b0:6d2:99f8:987b with SMTP id
 4fb4d7f45d1cf-6d2ff8cab53mr103505a12.26.1797897140484; Mon, 21 Dec 2026
 15:52:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:19 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:19 -0800
X-Gm-Features: Aa3M54ovkLSa48-hQxPR6W9O2otgoFWqFAi1fmrmrDLO3OjgpITm1EnWV_-TZZo
Message-ID: <CAG_2M597DH45weNOpD+YRsBfMaRwo=H7g4k_hwpAdupmEMYhTQ@mail.gmail.com>
Subject: [RFC PATCH 07/13] drm/nouveau: omit GK107 diagnostic register reads
 that fault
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

Remove register reads that caused MMIO privilege faults during
testing. Keep the remaining selected snapshot reads.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
index fc2dc31..d755dc7 100644
--- a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
+++ b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
@@ -56,7 +56,7 @@ static const u32 gk107_registers[] = {
 	/* PGRAPH configuration/status and context controller */
 	0x400100, 0x400108, 0x400110, 0x400118, 0x40060c,
 	0x400700, 0x400704, 0x400708, 0x404000, 0x404600,
-	0x405840, 0x40601c, 0x407020, 0x408030, 0x408850,
+	0x405840, 0x407020, 0x408030, 0x408850,
 	0x408958, 0x409604, 0x409614, 0x409800, 0x409804, 0x409808,
 	0x40980c, 0x409810, 0x409814, 0x40981c, 0x409b00, 0x409c18,
 	0x400500, 0x418880, 0x418888, 0x41888c, 0x418890, 0x418894,
@@ -152,7 +152,7 @@ snapshot_graphics(struct nvkm_device *device,
struct seq_buf *buf)
 		0x0910, 0x0914, 0x0918, 0x1028, 0x2608, 0x2c90,
 	};
 	static const u32 tpc_regs[] = {
-		0x005c, 0x0084, 0x0224, 0x0430, 0x048c, 0x0508, 0x0648, 0x0650,
+		0x0084, 0x0224, 0x048c, 0x0508, 0x0648, 0x0650,
 	};

 	if (!device->gr || !device->gr->engine.subdev.use.enabled)
-- 
2.55.0
