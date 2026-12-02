Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4E6606A334
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QEqIVscC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DFDB11259A;
	Wed,  2 Dec 2026 22:36:20 +0000 (UTC)
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com
 [209.85.128.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CDDA11258B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:14 +0000 (UTC)
Received: by mail-yw1-f170.google.com with SMTP id
 00721157ae682-8b4e04eda5aso102782687b3.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250973; x=1796855773; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GMCRS+PwMdmnDD42g5hVrVzifVOJMvPguTv6VbfiXK4=;
 b=QEqIVscCl/37psaMeG3vbgRFsSWIscdSUoZHznPj6FDnuQ285nheyw0SOuy5EyzLLt
 eR1Zxlo9esDtvcZFh/uopA044ZRK5s8OT0I52lguI85WBNUVL9LGgi9TYHsGiFOJ7xIq
 zjRICg8jj+oHg12ec8V9z1UOP2Npkl/rRmIcdWVzgELbQ1P9wFk+0/htNAwsJtNPyMib
 yQZNzvY3V1u8Yjb4xAjsynYWVLhnG+04yZkTZuRFFdbKdyXh3K61FaSzsNrEI1ZlfeX5
 Db3oZWt3u4RBIN9YEOUbKWz9RaU9RIdscOz/l5tM0QouBBdWejkFhex2vOZG1qq81eHV
 vhaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250973; x=1796855773;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GMCRS+PwMdmnDD42g5hVrVzifVOJMvPguTv6VbfiXK4=;
 b=mFnj6HEO+IFExJPI7RJZW2Hh6U7iy5SovVa7YSthKtAKTtlzbjJCryhoicjGN5TDty
 /AENl5rWlfYPDtZ4juFZRJdFZ5HbLYdj8Ei9WdE0ovhhF+lpEsfaXIDmZWxZq+uPBixi
 RRGqzD1M5Q/0u5hbydIg0dFChIcWlrWtrKJ89dYUTcZB/2ezvUaoXAeEn7V/ayWnlomL
 dj9uYhPwceF0AHtkd8oiMdO1+ekth/oApKIsB2eVIPl4kqdjfSfqvM4vHZeusZz0TsBO
 KAgEbWcNfcTK4PpTCiH3QOH/+ET+TLUVMc1rOP+yo9XTho3VAd5zlwtzHWzasgD1M78f
 y/KQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFjYkmiSStmuvh5TBLlIFiMLka170zUNYFxANjjdHN5SPHJn/GxaqcaeY7wK0CwB/c4AcWTAdTaGTc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/CRmixRQmTeAwpv03e0aK0M/a94q0rD3SlUJc1M/+Z3zdhwNzN
 5VBn8XphWxFtitkcN9toXfse+ZSTXuNagXRIHOrGXDBITpfG38SfAPnJ0GMYD41t
X-Gm-Gg: AZFdTZcEAfKBpR77eNOiZUUV/yh1sjMsCvUhY9P1pDVfzNGVKXKJ26QMF9n6o86gSMo
 VIuMG/Ujy0+OWwO3GuqwG+Vra4TYTt2x+L283DZwHzKzmoqQZJR2YYDH3jErww1ILQIZ/3bFMsG
 NgnsqPQqTdaFGU9ixhj6P3vqS1KqeIrH3CYSlfXAjlTEGqGidZHIp3Y7NNb4siz5ViqfYxAIk5P
 PRtmADckzmeaajfDrGPxKoOI9NN4MLYzdSa9+yRfoEscv5txXibCWLvTOGsZ4UiOaRFebcqQQ9R
 6RAI+0KtlYH872D3IifnVQNT5YwIQdspv2KkOqdSUZX7VLWMcjWRSIeVVD2yoKs/u6dJBgkTg12
 HlppNp4gwDcinUWZZ2GjfMfyifWLuoHq68cj/IqwHkgycx5LHbzGAC/uOvBT1Hs4RGcERYnxAcd
 8qnO9vYCmbfThd1ewAbfu8jjyD1DiWjbvLYpA++Agczq1dHaDo7Nej/jD81PTGrdu5b7saFn3QA
 mXTA7BfapeivuPtnQ8DJC6YqNUy/nISk+7ddv/a0EY68SPXVwSgrNSLjJMICS5/xfGCvVqhR0Ou
 Pw1wRoKt9E35PhJSqcbsjRg2WFd3Lp59tRt2Jz8nj4dqYjKqldcIFpbpraJ/1SIr4MZRIELpnK9
 kudIVgafzTuv5ZGfFuKlRfKi9HNyaXbc6nBEzXsR0b41HW+vhECKWpzIQFd2G1dQ6l77407puCt
 RcCU3ukRvyhv3KAru+E3bUHtECRxl8tgZeO35cX94=
X-Received: by 2002:a05:690c:b1b:b0:8b4:ccfc:e38a with SMTP id
 00721157ae682-8b5204981a4mr231291047b3.25.1796250972815; 
 Wed, 02 Dec 2026 14:36:12 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52036d72csm162138977b3.45.2026.12.02.14.36.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:36:11 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:07 -0500
Subject: [PATCH 01/14] drm/amdgpu: dump the IP state of each device in an
 XGMI hive
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-1-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2404; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=o/1/+LtguD7qFMetssR/oZ1j8MrI1T1Eh+yWp8Z/GyY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kY8bfwVYvV5u/u7pVavvM6ITjqxtfrm+1w7aZ87L
 5pePpw5peMjC4MYF8NMMUWWuPWKLLPadiz1OS39C2YOKxPIEGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIziIXJ6DBqZxcWlqUW6aQVFDnn5JYklmfl5xXr5Bal5BekFemmZaSUZGflFxalAI/TyUkt
 MXR3djAwNTCwdLcycLBxNTZydnQyd3BwdnV2djCzNTQycLR1NXC3NGbg4BWCumRrK8D9a8RPfp1
 kvnd4ue7rgWoF1sIe707R9Bfu7tmr4rWSeEHaakeGRruPm2TG2LmbTrsepCzE/c2qVPjFPsPKCp
 mdTqb9jHCcA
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_pre_asic_reset() runs for every device in the reset list,
but dumps the IP state of reset_context->reset_req_dev rather than the
device it was called for. This was carried over from when the dump was
done once in amdgpu_do_asic_reset() for the first device in the list.

For an XGMI hive, the requesting device is first in the list, so the
dump for every later device dumps the requesting device again after its
IP blocks have been suspended, replacing its registers with the state
after suspend. The other devices are never dumped, yet
amdgpu_device_reinit_after_reset() emits a coredump for each of them.

Dump the device being prepared.

Fixes: 13d8850a3387 ("drm/amdgpu: trigger ip dump before suspend of IP's")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index d0ed92761ef9..85a22af69ba4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5133,7 +5133,6 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 {
 	struct amdgpu_job *job = NULL;
 	struct dma_fence *fence = NULL;
-	struct amdgpu_device *tmp_adev = reset_context->reset_req_dev;
 	bool need_full_reset =
 		test_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
 	int i, r;
@@ -5199,13 +5198,13 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 		need_full_reset = true;
 
 		if (!test_bit(AMDGPU_SKIP_COREDUMP, &reset_context->flags)) {
-			dev_info(tmp_adev->dev, "Dumping IP State\n");
+			dev_info(adev->dev, "Dumping IP State\n");
 			/* Trigger ip dump before we reset the asic */
-			for (i = 0; i < tmp_adev->num_ip_blocks; i++)
-				if (tmp_adev->ip_blocks[i].version->funcs->dump_ip_state)
-					tmp_adev->ip_blocks[i].version->funcs
-						->dump_ip_state((void *)&tmp_adev->ip_blocks[i]);
-			dev_info(tmp_adev->dev, "Dumping IP State Completed\n");
+			for (i = 0; i < adev->num_ip_blocks; i++)
+				if (adev->ip_blocks[i].version->funcs->dump_ip_state)
+					adev->ip_blocks[i].version->funcs
+						->dump_ip_state((void *)&adev->ip_blocks[i]);
+			dev_info(adev->dev, "Dumping IP State Completed\n");
 		}
 
 		if (need_full_reset)

-- 
2.56.1

