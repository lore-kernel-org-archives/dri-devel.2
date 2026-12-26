Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA85E606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnQ6Dprp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3368110E3BF;
	Sat, 26 Dec 2026 18:36:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 196F610E3BF;
 Sat, 26 Dec 2026 18:35:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DCAC7407AA;
 Sat, 26 Dec 2026 18:35:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798310155;
 b=NCQeG0E0l91ZSAZ1ncYUVloTgRAA5lpyGpGugNLFo68Zpk3sGOl/NNcJW3Mz0VfiFPN6
 k+AUkZ1IA9eHxmHo4rKsFSZ4TwN56k7YKODYydcfvJoALnXMDj8OXkmbKt7kVS2bFJryh
 0iw6falj5uF6wDg2kxg3D78tmiZvl/SlxhIToUUQrVsiJczlJaLI3bpb1NVJSsOf35Qba
 heDikVht2UcO9GRorPOXFhn63S+Wh5X3rk3NZR9hOur2vBJFT+6urbyCLRKd4CWlvtoSg
 1Kph0d9MauPqAklTBfd29nTXYVcNVr4nMPNms+rfTSBbpa7NCKpptNE6MCWHD9gqO5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798310155;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
 X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=iRSK1NJm5K0mmvu4s6Ka6ZNUtvh+FmYpmuwCv/ZRcx8=;
 b=dETfFAS67wEHALRhDkmLwtSwVduWWONIXmNdpjoZPG0ByGZiJ/bgL5HOAN8DxPIteWrp
 7G/bC54tzs+iVgftXSUKCZN64AXHVmqpaFvh2LJNrk/UoiSwdg7vLg+mk8OmBAeO+Ayr9
 DDwPbWVQOl/IK7wB0NdL0M9q4fng8uX3lDayiF/CXwMzi7M5vufgqy16al3xN9J3O2bdw
 cH88qRvR2u5HlZn34CCcrrQdHG9wG5xeYDFFKQjdBffgVj8jTnmmw9vPogjq8NMNGf10O
 BfncjyU1v0jSPzPDKBfReeMs8+QHqIIe5D4o3ESkRL92jNQbrk6kygyTXR44GlBV3Jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4596A1F000D9;
 Sat, 26 Dec 2026 18:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798310155;
 bh=iRSK1NJm5K0mmvu4s6Ka6ZNUtvh+FmYpmuwCv/ZRcx8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=nnQ6Dprpd+mUDSwrQhmJzgz3DDYJnYXQYD+4wm9q4T5Ws4k/+eRyrdg7DBvI9ta8v
 W95Gg+TXFzAJ8fpp0XHvyBGrznxDi+vCFbHBSxnyU3Xaoll1eWeAyaVqGUHSQHU1js
 ZcszB/JePsRwQoKkU2B4cgwiX9bdeygXENJmHpAP0RErtrKi0GaRWyW/CKSMrowZjN
 7ZECic+r+iSlI5XEwljgl+NPsOugiIAEHVO9X91sXlgmD6SDYAxyCNTNyqOldWK2sO
 A6R67nNruXjCtf3sMirK/gxPVKrgNAwI/Ru67P91BdIAZXil70n1Cy5evL+E8B4Hy6
 RnGrP7VFC1uCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id CBD2757DF1;
 Sat, 26 Dec 2026 18:35:54 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:35:53 +0800
Subject: [PATCH RESEND v2] drm/msm: Reset per-ring cur_ctx_seqno on
 msm_gpu_hw_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-lumia-10-msm-gpu-ctx-seqno-v2-1-433c36e47c6a@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Simona Vetter <simona@ffwll.ch>, Dmitry Baryshkov <lumag@kernel.org>, 
 David Airlie <airlied@gmail.com>
Cc: Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, linux-arm-msm@vger.kernel.org, 
 Konrad Dybcio <konradybcio@kernel.org>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310153; l=2326;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=UJkPLdmt34ipp6oyGLImzcMHYEdMfly4L3G8u0enKuA=;
 b=kEV6y7vswcs2tTXoUewYFOgz7+S4CxIljQpp0Z2RfZ+/Y2dLoz0LhxlNkkUg7YEdDEVOyI+8M
 fNvg29UxuvoD3zLy31TiyPyySujjpWmV8E4XZl8JUcw8klnwEUyNjbL
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: 0x200kb@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Kong <0x200kb@gmail.com>

a2xx, a3xx, a4xx, and a5xx submit paths skip
MSM_SUBMIT_CMD_CTX_RESTORE_BUF when ring->cur_ctx_seqno matches
submit->queue->ctx->seqno. While a6xx_gpu resets
gpu->rb[i]->cur_ctx_seqno = 0 inside its hw_init(), a2xx through a5xx
do not. After runtime suspend/resume or GPU recovery triggers
msm_gpu_hw_init(), hardware state is reset, yet the first submit from
the previously active context skips its context restore buffer.

Reset cur_ctx_seqno to 0 for all rings in msm_gpu_hw_init() once
gpu->funcs->hw_init() succeeds so every Adreno generation restores
context state on the next submit.

Tested on Nokia Lumia 1020 (MSM8960v3 / Adreno 225) with runtime
autosuspend enabled.

Fixes: eeb754746b14 ("drm/msm/gpu: use pm-runtime")
Fixes: bd6f82d82894 ("drm/msm: add basic hangcheck/recovery mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with auditing
MSM_SUBMIT_CMD_CTX_RESTORE_BUF skipping across runtime suspend/resume
on Adreno 225 and drafting this patch; verified on real MSM8960 /
Adreno 225 hardware (Nokia Lumia 1020 RM-875) running Linux 6.12 and
rebased onto linux-next (next-20261221).
---
Changes in v2:
- Update Fixes tags to point to the commits that introduced runtime PM
  re-initialization and GPU recovery instead of later context-tracking
  refactorings.
- No code changes.
- Link to v1: https://patch.msgid.link/20261227-lumia-10-msm-gpu-ctx-seqno-v1-1-660c6d08d9be@gmail.com
---
 drivers/gpu/drm/msm/msm_gpu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 1fa22d3d1..7a0690201 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -169,6 +169,10 @@ int msm_gpu_hw_init(struct msm_gpu *gpu)
 	disable_irq(gpu->irq);
 	ret = gpu->funcs->hw_init(gpu);
 	if (!ret) {
+		int i;
+
+		for (i = 0; i < gpu->nr_rings; i++)
+			gpu->rb[i]->cur_ctx_seqno = 0;
 		msm_perfcntr_resume(gpu);
 		gpu->needs_hw_init = false;
 	}

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-10-msm-gpu-ctx-seqno-37f0c132adae

Best regards,
--
Bin Kong <0x200kb@gmail.com>
-- 
Bin Kong <0x200kb@gmail.com>


