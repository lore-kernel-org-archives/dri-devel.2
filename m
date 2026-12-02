Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677DF606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gj2ju/dZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0A1210EAB3;
	Wed,  2 Dec 2026 22:36:48 +0000 (UTC)
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com
 [74.125.224.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCC861125BA
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:42 +0000 (UTC)
Received: by mail-yx1-f51.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso472464d50.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796251002; x=1796855802; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OLJBKuV5vRF3OD/91yN5yI4zwNBrUm/STbY3Y3zQDn8=;
 b=Gj2ju/dZqbixdGPYc+RimgJrGbOd9SoTPey5+SM3Fm9L4g5HEVJTdxpVmZveLKWzbQ
 titVdQzuCMGBFzS5lcSlvvfHBDDmvlzwWmSH1H/xf/kTy/+Nb5ME8d4MyueOoOaQbByI
 ++YBz8q7TjISHUSAQs4b1yM+k/NLdda0BVy1bYI+eshzLz/axhhmuWPHlVi5IB9lfEap
 xNMmc5YRlIge/TrC1sXeZ8skUQlE+EDifia4NF4Pakfq9M7XiESH0HFfmCshY8WI2UpE
 VDUym3vPlYfn5Bfeq/1RbwQLPDRsvGJ77rhtTuPhu4iyG2ujd5kugtLSwLPfaO4+W5Bu
 LpSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796251002; x=1796855802;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OLJBKuV5vRF3OD/91yN5yI4zwNBrUm/STbY3Y3zQDn8=;
 b=FRfHyH2uYWF1VPSkDKLNCY5gKDqWw7h4Ljuh8ErHpDQskYlxXlwg2DsLWJsCmQeMma
 QlVklXlHLRJKrSqEycIg6AsQtUnNe9PcyujvfORD82xh/Fos4H7oGj/gjcJfla198bBK
 b7YnLYZmduX4LYZFrvPhVEuqlAmznry4GAxecemZUU2vQge2ANRXQFwfUJ5ApkMftqhn
 AFT63pIl4d29vhfeq5w6zfw0LbRZsvI4rjgvasPQ/FJ1+I/SFHigqUqIO2u3wP6q9aFA
 jdAVKH3+pAmc9BUKDwFZB6VNAKaKyCz8/1RbFo/psIZ4zDDMOAN7Pj21P4SRKmEA8DOY
 mdxg==
X-Forwarded-Encrypted: i=1;
 AL+hErE/YbpJTvyC/Q6krWQcwAg+sRzoUZxigon03kHEyYhl/C+Z7E+HcLcKNWpmPA1AXFDK5czCKZG7J7Q=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z89kDqCgw3+dGhk6gEKT91jRhwR4oYCvwmyzGFW7hm0TH9cYI3E
 TirENXetuzmcWxN+FF1DFMjbMuNgPMkzAjSxG+cEsk4vzCN0f+H3IaiK
X-Gm-Gg: AZFdTZctV+QDykzzbdaXkw3mrTxgP0S4vhMm30V8ImHz25412OnSKZO1NBrKG2OFSVV
 vhl5dSgiHdmefbgHGAPG6b64xEOiypUAg/hMfPJJj2uaUMsnIbltFB/3glw+J4Cv05r6m8cm4lH
 uQZ9tRlh1Gye//2VH+gfrgxUqibKywpdSb4/bekAiWaCRIwm3MXB4fTbf5OyFWGRdLlbZEU2XsE
 4QqbnwpwWhgm2HVJSOiL3awxIKuscvOg2zsi28oxaj9K+pKyuyhF2bZGvQlXmh05vsBuSrzbQtM
 I0jzBzCxCim/+CZ4CkZ1C/htLuJOPqb7gNxhhL8mHW335D5Q/8DrrL0ZheQkeCdnfZf5V9WZwKx
 j7AxfvkliJHxfTCQQb23Qp6zsBmSee3x0D3ID4hg3XCFlwUOHI/VEOyeer40MoL1EvP3Qe/xEtT
 s20/XMNXSYFKdhhm8erkxJBe6f6yelNMDG8T+ikQ2hKGo8NegrDcZ/OxrrkiEiEPWe94Q95dzTX
 wKRgzsKMTH/7gqj5KRlRJWlsjf657k97gAL14aLRXoIhjrf1xPpvp16oVakfXiLMbHk85O9mgdt
 RdZwX6RtppQLKUX9gr9oK/0sR3+IhY350yyMW+xjrQ2CvFlFxchEjO7HRF+cmVfNXTEXZoo3gUp
 FhuFq7HqppimChOnn8Dqoxp6eUc9iuLYUNVj9iiRcYBeN82s18IvD22OmsmRx6xEyz2Lu3KHAz4
 kz6vylPNbKNTWWqyzLiw==
X-Received: by 2002:a05:690e:1c1e:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-67ecdf78636mr136270d50.14.1796251001647; 
 Wed, 02 Dec 2026 14:36:41 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df3354415sm19117979d50.11.2026.12.02.14.36.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:36:40 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:20 -0500
Subject: [PATCH 14/14] drm/amdgpu: bump the devcoredump version
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-14-3dfa0e033b97@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1099; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ehDssQHRnz7bqFGRnrD7h+CedWqq7tnvV6Vt1i3wb5s=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kZ+POzXrtV1T0j5zeqkJpkt0h/OMj158+CNwpfE3
 QflK5887fjIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrPukz/C9pf7dO/u
 V7JnHTHxm1K99aBccEGcQ2hepP+9oicKEux5/hn8VTfe+t7LJK8pPljbOUTxne2HrRZsoh57kl6
 Rt7rq2vYwYA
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The devcoredump now has the thread that submitted the hung job, the
unsignaled fences of each ring, the number of dropped dumps, the VM
mappings and the flagged BOs, the last printed as ascii85 rather than
as the hex dwords used for the IBs, and says why the IP state or IB
contents are missing. Bump AMDGPU_COREDUMP_VERSION, which commit
de009982c6aa ("drm/amdgpu: Create version number for coredumps") says
is to be incremented when the format or content changes, so that a
parser can tell the formats apart.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 00982cf80809..8f2d32745a84 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -29,7 +29,7 @@
 
 #ifdef CONFIG_DEV_COREDUMP
 
-#define AMDGPU_COREDUMP_VERSION "1"
+#define AMDGPU_COREDUMP_VERSION "2"
 
 struct amdgpu_coredump_fence {
 	u64				context;

-- 
2.56.1

