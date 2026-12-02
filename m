Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED039606A6A3
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pP1vxr20
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18B0B11259F;
	Wed,  2 Dec 2026 22:36:31 +0000 (UTC)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBFBF11259F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:24 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b0d126f631so120837097b3.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250984; x=1796855784; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sVP1IKqlWfIz4jFW6KHNXLOyB7ipBtB4m9dEW33nUNs=;
 b=pP1vxr20ZZbQlWXYkAZhP7SY1b6xEMhZIBmL3gZWeG+ffG7g5gF2uvVpC6SDi3GTiN
 8qnU9zNdQ4CntF5oNZTx5jvG3emn9iwpsU80BvP1oTKEJkJQ5tqU28POQ6a6pEpwugqz
 so2ik6B4614SEqnnj1fakBo2XOFyHFHJAQ1s0bBs8zmzGHuuNULQTvWG5DidcAl7iBVh
 d35Gf99i5XOF3SBnI3za9wZnNbOnQBOaSciACdbl8i6RuOKNp7xTDwv5LrVmUOB9PI7U
 OlIFnG94aT1U/dQbS8qCrp8k0xUyml997LnC/lM9c63IsWxHxHJnRG35UmMEGzNhy+Pi
 2KYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250984; x=1796855784;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sVP1IKqlWfIz4jFW6KHNXLOyB7ipBtB4m9dEW33nUNs=;
 b=F/u+wPGm4auBca7cs+IRW0pRHY9oJjui67q6G2FBJA1YnrNltCXjJHIHzXK9tJQ0HI
 zXw+6GR9w7djDTDVBt8T6tQHuKrCRTIuMoeOdcGfnrmc3uH3dLY+Eal4szIUj5GlGDIt
 HrTk5WMPuWSuingkbzSrbp963wRAfdTHK9taMNmTYivww+BfHGJo1geky46p9mDgKzjn
 BwF1XWjuN3t4R9aAO+bx7DNhv40zqjwyJL7KKRcWT4uZfPHi6VZWAedMThF0G87pArBK
 OAr/N58dtk7gNT21pxfj73hY3TT/KIJtuairsyyYo2JQv3wnd3fYxzmMcJLc4o6mmZVL
 51Hw==
X-Forwarded-Encrypted: i=1;
 AL+hErHiEcYk2krgeRfn/xTuRZNYvtTwMIkmMJD06f80G26I180yFDIoVQL5t8de3Mqi09IleDub3H3vKO0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9jhltL9fxM63p6J7s7p/VvAMduRbZaqzTSGicNlPTj3tiMit4z
 F1vS0cmwgY9sEvpaXMxevojpGeLBQnOtqVlImvVY/f0oc0KJDRJYYW9sjFhENZ/Nfbs=
X-Gm-Gg: AZFdTZeRL41SEqApQprDU1uDMQfS3JRxRmGCyHuADiYpUQdcpuv3Rh1PV9YUiLXx1QQ
 0hSCqz7a9/6aXmOkmQHUEwmdMuUrg1Xe5PS4Mu7KQZWCWSgO0kj9ODt52mxloy3ayyKvgNNVyqp
 PiNtnYuA6qLOsmvzNrLxw74oJyPtUjK2x9jmjZPwj4gfzpljAgkckV+Ph5wh69n3RZz+wahOkns
 fS0s2pim3ZbzEJV9piB+3tWzFJHaYqWf+7/r8sRjtzB1obO3EXw/mgMZEA+s594a29ij3Ymizyu
 Y+W5jGlMxyouQVW0S5zMNnsmPvzJtRxmVYX0Z/S2fHpT+Sjd7zjawLhjmKUwH1hbeBawRNbzHL0
 nIjV9lPDlzLODidBLVO18aEjj6qeJT+I6iDs0P0cl4GlO9eJkastbusYaFkXVQ3KUF8mFzlkhrF
 OziL0dVseTOPSxaWS0OVSMdwqXyvxddjsL0D0MrTd1ajpZL+OZUhCX10t4UftlfWAEp0EyUYZu1
 nIXyk3gN2RxKqpuSsR74B0mcaayCU56MuVfBUMKZlJOC3CNzJamshnqfK9gBBujzPARVR0YlFZR
 +Fx77ZzZJohybgA3pffRge5ZF9EQmHwklLFJALtMveVFDcfzwCXDMZBRq/5ehHsp2onPlFuixH7
 FBNLU95Roi3vSgbQqDzHTlGNneweqm06CGiSQ7q8S+SPh6/ugyNBFby6y2iUO+bQEAIxURBTSeh
 1JWYgsxn2RKDvg3xqifg==
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id
 00721157ae682-8b5204f112fmr181020477b3.54.1796250983867; 
 Wed, 02 Dec 2026 14:36:23 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52030d5c3sm165000847b3.32.2026.12.02.14.36.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:36:22 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:12 -0500
Subject: [PATCH 06/14] drm/amdgpu/gfx10-12: dump CP_STAT and the IB2 state
 of each gfx queue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-6-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4736; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=MZuVifbboKvZG2smceu/eaw6CyZzsv8ICxQbpBhknuI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kY09eQaGly4cWHpZyFJ0U5Zl2/Od7LlVhzYUrKqw
 vmCp/Xjjo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLnmyjOG/1nzXF2fbf
 l60tBtydYFbm+2Z/jWcb2P/7Gp/M4GG76b0X8ZGd6svOv8rMWyUaE97iFbvnmj9lnj1Y3577P9U
 ideebV5Ow8A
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

Add CP_STAT to the GC IP dump, for which CP blocks are busy when the
hang is detected.

How far the CP has fetched into an IB is already in the dump, as
CP_IB1_CMD_BUFSZ minus CP_IB1_BUFSZ (and the same for IB2), but the per
gfx queue lists on gfx11 and gfx12 only have the IB1 state. Add the IB2
base and sizes there too, so the fetch point can be found for IB2 as
well. GC 12.1 has no gfx queues, so it only gets CP_STAT.

CP_IB1_OFFSET and CP_IB2_OFFSET are not added: on gfx1151 they read 0
even when the CP is part way through the IB, so they are not the fetch
point.

Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c | 1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 5 +++++
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 5 +++++
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 1 +
 4 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
index b28dd5eaf1bb..61accb360589 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
@@ -320,6 +320,7 @@ static const struct amdgpu_hwip_reg_entry gc_reg_list_10_1[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, mmCP_IB2_BASE_LO),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCP_IB2_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCP_IB2_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, mmCP_STAT),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCPF_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCPC_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCPG_UTCL1_STATUS),
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 570f0f3a2ea5..76b80f243dd2 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -192,6 +192,7 @@ static const struct amdgpu_hwip_reg_entry gc_reg_list_11_0[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_STAT),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPF_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPC_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPG_UTCL1_STATUS),
@@ -313,6 +314,10 @@ static const struct amdgpu_hwip_reg_entry gc_gfx_queue_reg_list_11[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_CMD_BUFSZ),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_CMD_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
 	/* cp header registers */
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_PFP_HEADER_DUMP),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_PFP_HEADER_DUMP),
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 09a27c3f6921..b31b1778b918 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -113,6 +113,7 @@ static const struct amdgpu_hwip_reg_entry gc_reg_list_12_0[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_STAT),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPF_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPC_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPG_UTCL1_STATUS),
@@ -231,6 +232,10 @@ static const struct amdgpu_hwip_reg_entry gc_gfx_queue_reg_list_12[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_CMD_BUFSZ),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_CMD_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
 	/* cp header registers */
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_PFP_HEADER_DUMP),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_PFP_HEADER_DUMP),
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index c5d9d0dea4da..284258e56de4 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -104,6 +104,7 @@ static const struct amdgpu_hwip_reg_entry gc_reg_list_12_1[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_STAT),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPF_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPC_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPG_UTCL1_STATUS),

-- 
2.56.1

