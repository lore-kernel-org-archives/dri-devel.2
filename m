Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDEE606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdRlbXw1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9B4110E19A;
	Sat, 26 Dec 2026 18:11:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 841EF10E19A;
 Sat, 26 Dec 2026 18:10:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1E79F611CF;
 Sat, 26 Dec 2026 18:10:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798308654;
 b=NdsZU5fAVbhGN8VzlluYIL17iugumK4UB9LPJwHRznktARN6pmJMvk9yDy3VdkO6sv12
 FR4L0nPMN0FIdNI5g6cm4CeasI1PjQ4mSrTOIBae+3oHXFsMOgfAoQdaTax71wtbcC+6r
 XnMcrp4AMTbXomOxaHlGGv/iRMpWZ7TSX9sRrTEm2RZ1SRIJFzVLrCGc3zY4NBPesdRWx
 Kmkz9JRXebn9CZ/qRDIA/wvHmMoUjgunRE7kRgPvrVF8m+w447pbx4tQF/cJb1KpNOCGL
 Cp85jHYy0ynZRDEG8DZYUx6hoqjhwY6/WrG0HzTyxR1F7QCql0H44gOiQx4nyam9I6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798308654;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jATq3ADdrqb0dGHSr3MrAv+/b+NGMF5c/SEjGrd/+W0=;
 b=qkIikANtcxXUwq5IqR4+ZPD33fzKMNoalTgSjFrub4YwlBfq90BoAhA9Z/O+3McJC8Qp
 4K2efEJ34lygQsdNUlh05axlge/8WZUk4PMoF9JQ6PDkzvbPHiXOEF+If65xgEyY3RBcq
 fXSGnzDiM5CqRyd95AUGCUEt3fOz6JN/pZ7JkYrcljR9ikz6k5LlIEluw0COJjiBZG0kr
 /stRgzlQHwbWS5lDdxSNtJnfMTEdgJTp5xJ9CQzwfCn9EqW/ie2zXI/LGbyIOSdEjhWll
 /7zYpMWySnpgEXnbMKfccVEDphysbux3uFGuz7LAKOQ6v+8q3z+9F6hlrLTYUUhH/0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4E7B61F000DA;
 Sat, 26 Dec 2026 18:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798308654;
 bh=jATq3ADdrqb0dGHSr3MrAv+/b+NGMF5c/SEjGrd/+W0=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=gdRlbXw1Hn1Z4ihFjgU/nn8oMmxhpKaZeem8FdRpx9iDcSIliBvvOjG3jTxEboNSs
 HEUIDav3FkLNQLKCxvRz3mfrXsozdYmXm2TV2XmmpVaCvmrWXzExmtgdVDxM6A1PeC
 FxkNWkWKbIDh9hjb2A0N2lczTSFnUTVbyZImP8iViA1TlosR/miq9dwYwYqkS8Cl2x
 wB/bD7o82TiN95K8Q/tc+j3r8Px+bJxTtd7FS3e6XKVddYLWSqcz6FHrg6rmdPArZH
 JuwGtdiuSOv4+PwJ1FYDvUY0DwZ1Erm9oXPHHoZIZUOHOEYWHCazyU0qYhNaxLahIH
 X8kBxUOQGsXGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D161057D9F;
 Sat, 26 Dec 2026 18:10:53 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:10:51 +0800
Subject: [PATCH] drm/msm: Reset per-ring cur_ctx_seqno on msm_gpu_hw_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-lumia-10-msm-gpu-ctx-seqno-v1-1-660c6d08d9be@gmail.com>
X-B4-Tracking: v=1; b=H4sIACoDMGsC/yXMwQqDMAwA0F+RnA20ESbsV8YOtUaNrNU1VgTx3
 9dtx3d5JygnYYV7dULiXVSWWGDrCvzk4sgofTGQoZslavGVgzi0BoMGHNeMfjtQ+R0XbNrBeNu
 Q6x1DCdbEgxy//PH8W3M3s9++I1zXB00RGyt+AAAA
X-Change-ID: 20261227-lumia-10-msm-gpu-ctx-seqno-37f0c132adae
To: Dmitry Baryshkov <lumag@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
 David Airlie <airlied@gmail.com>, Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, Konrad Dybcio <konradybcio@kernel.org>, 
 Marijn Suijten <marijn.suijten@somainline.org>, Sean Paul <sean@poorly.run>,
 linux-arm-msm@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, linux-kernel@vger.kernel.org, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, freedreno@lists.freedesktop.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308652; l=1986;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=MATWRX5fON4mbcN2TEr2d5knATh2g5aNIh+BSJXvZMI=;
 b=DitOwps+DteidGzaiHAvUqWiQ+0vBzcKbVsJdPTOyU5iLxthExnIoXWprOYG7OlAvsTJaEeFP
 qtoSglIZ8W/DndRJ56XkmpCWLxuy7xqEvJvoTTOH+NGICZ9ojQzMW9K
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

Fixes: 1d054c9b8457 ("drm/msm: Drop priv->lastctx")
Fixes: 3241504ea261 ("drm/msm/a6xx: Track current_ctx_seqno per ring")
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


