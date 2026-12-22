Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A63C606A69D
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DIIfSrS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3A1210FC6B;
	Tue, 22 Dec 2026 20:21:01 +0000 (UTC)
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com
 [209.85.128.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AEC210FC1A
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:32 +0000 (UTC)
Received: by mail-yw1-f172.google.com with SMTP id
 00721157ae682-8b8fc7740fcso11396387b3.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970831; x=1798575631; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
 b=0DIIfSrS0o+MWZfbUTp8BdUkgKH/0s9+YI1kIr98W93Psgh0+T5WwLe9aHSwBKFRc7
 sMdKlObuIDm7ZJO+FLnVMh6RdBB9mYa1JOzRUlXvg8ZTRS+nT5AtLJQDL0lRrEyFZtcQ
 ypa9QNABld1QBfxXCoUY6odWyTz3Ya5cgmDxY+dFNK/v2am4BxJjJacAJy7GzscezSTs
 SO0XteJxpF4aaxSk1/on3fvbdjeJtvFyzQo+Si2xrEIYehAxsX66inByDq+yRZ/VK+bT
 7ZfzSGc5hs58mW3a1HC3/YBkft7UjrFhXjo2TDlldz2DR6Z27Y8pQC16i1ZdDz8k4m4U
 oPAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970831; x=1798575631;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
 b=1zhbSlp1yP6CWfFmUKIZg0+9aI/ycMiKci3cOTumfJqt9WiigvfnNWBZsxtc/o6yi6
 VbSeXPis83EGFlrw2bkuA8t+Rr71U96ZhJJZZdvtcIZEIioK7PG3r5QzWOG/yU84srEx
 E9TfdqLK5SQ2mfA8JCFMgoFn7Ze6ihoqHlTz4/muhME2K4OViXtjjfKzgaQPB7rlF6AA
 gh5L9ZrXvP09/86a664zId3dK1yM2up26xr4OhPDly/KhtCrPY0kcSA90btDrAJG1bVc
 mJgMgHSe4tfykqOd7FnMXcRgq3dCsR+tojtPc0sq506stDubZSBk4q1NPPd3Drjg19L3
 iBMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE/mU6LA8lPXkX1jt8/Rv16XxmODiFyJ2+yvqIJnCVjDFnGufHNu/+vIQuYl5LoJpTXIajBs9wh0ig=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGk0aOIMTN3wwgbKU0jgP6pyqdXJmjFWxtnmU1SAoY70JIzH9l1
 5zTUqPYd+J79ePMLFQtDnJyZjn+i5/9hDGgV/2XQu2fS/nkB1uRgAX5D
X-Gm-Gg: AZFdTZfFfkE7J5qd8JWoRBjzkC+MXmSI2+NpRjdnN2Bz01NeZzMYnbOEh7tXKIFYOt1
 4FBRFyBvNJXe+m/X5uH5ONkm6K+qJRtyqA/xTme9rM+MvwHyNr1a5PdhOqw+/cKeYLiNYA9vaw3
 hRhsZN/z7maVHvVOf6DhdwYBz17s4OOsCxKo3Mh5gH1rrxgwnUNBwmDAANQzEyg8v9X+Mtkp/kt
 V+beinADpw+2e5YOjsiUFNOr/xPElB10VOkSAU2TjZHJYzpGgInUR4RhP9fvy22AcnDHuEccHOk
 8c/WLwfGCmezh45EoEc/smk0ux5IDYOohdlHtPzqicvhU+j/BZNUynxi4lNzZYj7csguTMDH3T6
 4/22gcokPJ+JcKAwjOmhEaNavO5FaJDZ7DyNKXpvF+vAr7Myj9OK99/ZjJ1EA3NwKptVtlFqotv
 JlMjvp24gN4MAUNuVSP4VzQNzr7aHqQEAsRg7W7GNoGCL2GrgPxSxJxBLprOcQ6u1DptLjWdpCi
 hgEUTaFEW1hfrqW/ZZSHhrH3o/flwpgPPjZhc2dVQQ7igWnnvL2am0D2Q8FRo5nn+VnxB+wo3XE
 oIWLBgnM/khk78vUcxhVHEZpFjfjtxtM9o/8d5+LyMNGYDU5Hqg1CfO5gWPfra7LR3k9AHd7KvB
 Kh361QTFkurCj9Yivhmnf6nBSTkB159bHuXcFGl2ryluD2IMYwzKwMTuiQLzBE6Q=
X-Received: by 2002:a05:690c:698a:b0:8b4:fd7b:be17 with SMTP id
 00721157ae682-8b9269422e3mr2287257b3.27.1797970831546; 
 Tue, 22 Dec 2026 12:20:31 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8ffb5841bsm32975587b3.17.2026.12.22.12.20.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:30 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:29 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:27 -0500
Subject: [PATCH RFC 1/5] drm: disable write-combined GTT memory on parisc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-1-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=h7h0FrpvFOXsPlu3LR/bnovLrWSiabgN7k8Wx6t1DGQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnfVPWU96XXynqturKnpZROXrhe2txQr6ma2GMw7b
 bt9doJBx0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqo+WMPwVO322ziqL/aOKsk2+i7v0SvVfE1ku7dr69VP+on8T/5mnMfzhku98n/e
 14Z6n5PJ3s0udqo+tPZaq8KLYyijvatBR4wo2AA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an HP C8000 with an RV730 (Radeon HD 4650 AGP), the first draw from
Mesa hangs the GPU: GRBM_STATUS shows VGT, PA, SPI and SH busy, and
SRBM_STATUS shows the memory controller busy forever. A soft reset
then fails with "Wait for MC idle timedout" and the ring test fails.

radeon uses its own PCIE GART on this card (agpmode=-1), not the AGP
GART. Mesa allocates its upload buffers with RADEON_GEM_GTT_WC, so
radeon maps them through unsnooped GART entries. The kernel's own GTT
buffers (ring, IBs, writeback) are cached and snooped, which is why the
ring, IB and copy tests pass. With all of Mesa's buffers in VRAM, or
with R600_DEBUG=nowc, the same piglit test passes, so the GPU's reads
through unsnooped GART entries appear to be what never completes.

PA-RISC has no write-combining anyway: pgprot_writecombine() falls
back to pgprot_noncached(). Return false from drm_arch_can_wc_memory()
so radeon and amdgpu keep GTT memory cached and snooped.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 include/drm/drm_cache.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/drm/drm_cache.h b/include/drm/drm_cache.h
index 08e0e3ffad13..e38d5c735a89 100644
--- a/include/drm/drm_cache.h
+++ b/include/drm/drm_cache.h
@@ -67,6 +67,14 @@ static inline bool drm_arch_can_wc_memory(void)
 	 * optimization entirely for ARM and arm64.
 	 */
 	return false;
+#elif defined(CONFIG_PARISC)
+	/*
+	 * PA-RISC has no write-combining: pgprot_writecombine() is
+	 * pgprot_noncached(). On at least the HP C8000, GPU reads through
+	 * unsnooped GART entries appear never to complete, so keep GTT
+	 * memory cached and snooped.
+	 */
+	return false;
 #elif defined(CONFIG_LOONGARCH)
 	/*
 	 * LoongArch maintains cache coherency in hardware, but its WUC attribute

-- 
2.56.1

