Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1792606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZ79AG7f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA25E10EA66;
	Thu, 17 Dec 2026 08:04:23 +0000 (UTC)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C37F810E9A7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:18:14 +0000 (UTC)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-ce14e1622d4so895551a12.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797434294; x=1798039094; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yz6RLlSFfOAUA7E+R0OrmseWh78E2kb+o9oWpkk7nso=;
 b=iZ79AG7fb/cRHXmplBCOO59m7Ar2uc4Ng/zIAR5kF/vVJjAzsdBWENoA/o9S1K8C2o
 f4iUf3QkdVNJceLIEGpyrIWhaUfAGZUi1YxWqiAzhWt5ZQhxnOUNJH4pybwWks3/QCRy
 A4TA1GCDtB0zz8q2Gig1uq7NTLMS5g8nui48NZT9AKMCsO4FqsFqJ+k6eZs9KanxBZKY
 icGKchbd/csUQWFnJGiONA/Y+0FaC7sn01AB6eLF6+quOXgDs/3fE8Z6n6j6R7EWEm8l
 Y44UcBwUubpD30YP+SrS6Qm4+THsMSqoh7H4/1/gmZjNlibnJH6Z7hAvTKMiuHe/r8PR
 oJEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434294; x=1798039094;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Yz6RLlSFfOAUA7E+R0OrmseWh78E2kb+o9oWpkk7nso=;
 b=PtgUSD6OG13RXN70oPPm0mwk2RT5w9AcH1UKPeYeFkQbCF2ltchxd5ooJaPkyuFulX
 xpFElYNl/LFKthn6BfhOyGOSKiXJzTDeKsbPFrJAkU+kL1fOlCn5wDsm24H8OYTtJci/
 BjWc+znjHNEKyxZ/uCPSgkTEWtK2NxFy2AoPH2FcFGEkY45zIgnVy5iRxCthaI1CRYAg
 zJWTZfm4S7DlbpHrWA8L+pO9gDh0hvVyKzjClxPqekqG9GZOogGLxsjz0uzJSSh5Bo4W
 dHoeryRQWxIvrVbogu3Pma59vG5D74ax7FnH5Wo428Bu4KpSVtxl5wGbUG/bNo9F9q6E
 lZKg==
X-Forwarded-Encrypted: i=1;
 AL+hErE01Ei/CrToZttaXc0HtV9C0/S3hrJMq2kUGtq8hqjr2vdAtDc90CHEvJIaRaKpNEdB38zI6NqgUUo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1PH8iu2hlgjTYvAtY88aPL7jdPL2HOuaPtso5l8I7eXnkTCEU
 FhDvGJE1C88SvEFCmTs7td1r6YP30FwRbJ3baulo6PyYzspEvALWjruK
X-Gm-Gg: AZFdTZfdigPeEH+sSaoCmN5bRUJXieP8ytI6R0WQyfv82Hb+11kPrS3x/NoddkSvgoq
 pOCNlwSRlNanAzrP/3n8jUrii5cjLiMHCGGlTyQyywa3H9dou5z8xF2lqgCDN1fcyULawU8TcAi
 B1YnWYub6rhDdpAfNuQdMuXdn3SAQteCRmFEBT0mL3xBgPETHW7nE0FO0CNkmhNKiEvmOQWSylT
 qYHzOW2CFGfvfaCbDBYXNbNwkZ22Z/9oMRRd4o8ba90rXxKHRo7ZuOun4OKHwPFCRVoZt2Cfqd4
 iXDWVg5Gy3rctlpaD1Q1c68qvzbFIM4npMQKvQWtLsCxz1pLRw7JcEJIfTg9xazfbeH87S5/t2b
 BDlhcrTCqeiEplzICpg/xfh6+bJbbBJoiNmXQHYhXbViiTGIUMg9EmvsLe7vCYkdr9TnbZjuyUM
 bBTjkVrUw6cm+OdyZm/WwSV/BcVnvqXstf8MwRTtcKkVncWQwCb/EyEH+bYbG9jjdr/aOgeBsR0
 AlEV6acE56Mlf024ow/sa6m+AhjnE76IgbYqKSMh4KNhz3Nbyk7vtNgkGQkjhf9UmQrqZ00HHEz
 CHxJ67iJf7HOkPOGs7GloMPmDDfYE0XoNwipc2w2awY7L00Xjtk80a2Z8LlocVO++3ExZhA64Kt
 F/GjZkMncOcOJJh0lkOf1dDwH4ryFS6GCu9ENh70p9D1+B9uz7ydWic4=
X-Received: by 2002:a05:6a21:6116:b0:424:2b5a:92ba with SMTP id
 adf61e73a8af0-4285b5f4685mr2952690637.8.1797434294087; 
 Wed, 16 Dec 2026 07:18:14 -0800 (PST)
Received: from ubuntu ([110.9.142.4]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3e6d66eabsm1609663a12.15.2026.12.16.07.18.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:18:13 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Felix Kuehling <Felix.Kuehling@amd.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] drm/amdgpu/mes: remove unused queue_id_lock
Date: Thu, 17 Dec 2026 00:17:58 +0900
Message-ID: <20261216151801.418652-3-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151801.418652-1-ekffu200098@gmail.com>
References: <20261216151801.418652-1-ekffu200098@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit f7e06786512e ("drm/amdgpu/mes: Remove idr leftovers v2"),
queue_id_lock is initialized but never used.

So remove it.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 2 --
 2 files changed, 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index f9379029d9a1..6b84c1f70d31 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -144,7 +144,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
 
 	adev->mes.adev = adev;
 
-	spin_lock_init(&adev->mes.queue_id_lock);
 	mutex_init(&adev->mes.mutex_hidden);
 	mutex_init(&adev->mes.dbgext_lock);
 	mutex_init(&adev->mes.dbgext_drain_lock);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
index d87315f6a153..328c979513c4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
@@ -79,8 +79,6 @@ struct amdgpu_mes {
 
 	struct mutex                    mutex_hidden;
 
-	spinlock_t                      queue_id_lock;
-
 	uint32_t			sched_version;
 	uint32_t			kiq_version;
 	uint32_t			fw_version[AMDGPU_MAX_MES_PIPES];
-- 
2.53.0

