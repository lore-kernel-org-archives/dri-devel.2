Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F02F606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wABw/jaR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19E8410EAEE;
	Sat,  2 Jan 2027 10:50:13 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DCEB10E913
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:18:59 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so55799895e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762738; x=1799367538; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tJfBPk2whqn3/uxskMFx6iDfbc902f+koJzoKQ2hLhw=;
 b=wABw/jaRympbi7su4M43GUiHQe5OVhcaEIjEx2ir4QRsRMbrNuJcc8z6XzZ0L60OFU
 e33mwyY1et7NDhG++r9hTUGcdJy6U4+pse0ZaOG5R41mjxaU6IR1lauk8aYWJJ6KCs85
 WaBcmECUKjTpWEyjVOOHyWORNrdrsN65j245opVXee09yGfiKTJqV89PhpZs3w6KAC6P
 Az9U1k8kJrbvAMQd3z7teRGmVSTlHNrSIFAUS+qU/3E+DDiWYuPmbS48xcydr93ewNUS
 eif7G+nZ3QGfs2hlTaW2XOX4oB076gzWIR9FzevRiQCT09pj8U9IwA7fQmPpgKYY7LlI
 88Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762738; x=1799367538;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tJfBPk2whqn3/uxskMFx6iDfbc902f+koJzoKQ2hLhw=;
 b=Jr5ePmS8grA7mTJz2SPmtVwZ/L9W4smsK4vW2niT8qLqrniqExLisqXgmo7kwMEEqO
 NMr+EPxqn9YGTxYsWCrSrZq7IVxuwB+5cXFyTrC9wczjgPVGHbFQBq3Jaw/oK0pEpP+4
 Sv2GLy4W8D22KAbkFUPBTO66SaSJbRQ3CcEKDceOLS3fCcSo0If8R4F3+mA/8ZhHD956
 bEMDgf6hdgDcewTPU8pG4N5nTW8WNdlrDcTEniFZ4Zy7gVRprtK1dT28PG3raRn4rM22
 QssuJqlr2F6eQHiNsqoSZlMod5/WTTyn2tC8a30nG6f2Vi5tQMZN2nJUY0yxRDvfLUWS
 Hw9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEUkIPjLlihN/tVepw+AchcjNg2BdJ3qHV9EKXWZ0sx2ZW8sdZ2CcTmei7nzm+tsv8E7/+o9awO1d0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHi64rc/4NGXNTHNZ6QRyjsyHGTLTQldZRanhlGkAx1TscFwlqB
 E33gcdgmTYP/Evdy7PweBmTJItBPZ9kS4mvX1S2w/RGi4CYWjiGVQgD0
X-Gm-Gg: AZFdTZfBxFbunt+KZb1y2PKpzFJkOV6GmkR3uiwLrMszfF0iZmboysIu1sXOkuopuCl
 DS2LRH77KS1vWlTHVy8fC5qXn3/+aJpS44hyMQErIZjAHUB8mrtbSHVsLxdsSyIaVLm1grVvkDr
 Qk175WYd9kl4funHX+JrEdTShTJBAbk7di2tnRC5wDfkpITXRMs8S5NIMQK02zyl/0wAzZDRIH+
 ldyfJuS8ZTHaQ9NtphAurfpMFjZGcsLB7Wm4lmTdqLEw6UIceaCD+1xrgmqIWufAVoUys28DzBt
 jlf/VUBK3n77LqFMQUHyXIMuSAHf904N4nffUXLctsGFzi4qfsoFV4jybAPTbtcbpmJE7NqJtQq
 GETmzEgILkUTEzJ6LHv4RW2LPMQkjNbLh+u+xucb6z5AnQbYZ/R9kfNbOYDenmr/efZRDxNaGOi
 QFQGgkG2DeYHNBQHkLTWIWdaac/zsi1GrFKIhDCE3JiQ4vfIUwvNb1p0kgQbhyoelcmT+AhRZ4U
 Jusylmla+GBksSCLDKxuKsUMuu8DXBKkGKFj2NTHNZ3jruM9m/USCzG6DcQhQrEtT3610T1tjAx
 0e3F66RWKnJC8+EI4SJJCk8Z65MuoJCXobGZ6w78QB7q3k0fiMHcHRHUnA==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id
 5b1f17b1804b1-4bdcf8ab6c0mr511737065e9.13.1798762737743; 
 Thu, 31 Dec 2026 16:18:57 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm975646145e9.5.2026.12.31.16.18.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:18:57 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] drm/v3d: fix vmap of imported and duplicated BOs in
 CPU jobs
Date: Fri, 01 Jan 2027 03:18:50 +0300
Message-Id: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrE1SbYK4ilhoDUaCptVGIu6uW
 L7F/xd4ckwemuwCR5E971tCkWdg5n6bCHlIBilkWUglMKoBjQ247Brj2lssRW1qQaOqSEPKrKO
 Rz2/Zdr990AuZ4/3AfT/RA2mMdAAAAA==
X-Change-ID: 20261230-v3d-cpu-job-vmap-608c80ef37eb
To: Melissa Wen <mwen@igalia.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762736; l=1647;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=Z/nO4VK+Kl9cs7+6ZhbXT7wRYeDJOM2vQSXb3j3QLAo=;
 b=d87CheodcekIljDx0Mwbee4Zsdm2aJbZG5CFoTa3EOQksXEQ/J0UfcPWqt3EYmFxEZm/q/QYI
 z2cFQdhY1NEBoM1vPDbv+eZYvEEV2cppc2jJN40gThxkE4jnHqa6fqC
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CPU job executors map their BOs with v3d_get_bo_vaddr(), a plain
vmap() of the shmem pages array. Two inputs from the CPU job ioctl break
that:

1. A BO imported from another device has no pages array, so vmap()
   dereferences NULL and the kernel oopses when the job runs. Patch 1
   rejects imported BOs at submit time.

2. Passing the same handle twice to an indirect CSD or copy timestamp
   query job maps the BO twice into the same bo->vaddr and leaks the
   first mapping on every submission. Patch 2 maps it only once.

For imported BOs, mapping through drm_gem_vmap() would also work, but it
takes the reservation lock from run_job(), so I chose to reject them.

Michael Bommarito's 671b7825dbfe ("drm/v3d: bound CPU-job query writes to
their destination BO") already bounds the offsets; this is the remaining
part of the same mapping path.

The executors also don't check vmap() for failure before writing through
bo->vaddr. I left that alone here.

Based on current mainline (f69035c81d). No reproducer was run and I have
no Raspberry Pi 4/5 to test on. Build-tested with LLVM=1 W=1 on arm64
defconfig (DRM_V3D=m).

---
Orkun Emin Sarı (2):
      drm/v3d: Reject imported BOs in CPU jobs
      drm/v3d: Don't map a BO twice in two-BO CPU jobs

 drivers/gpu/drm/v3d/v3d_sched.c  | 14 ++++++++++----
 drivers/gpu/drm/v3d/v3d_submit.c | 30 ++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 4 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-v3d-cpu-job-vmap-608c80ef37eb

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

