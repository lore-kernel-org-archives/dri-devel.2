Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFB0606A337
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilhsl32Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A908210E2DA;
	Sun, 20 Dec 2026 11:04:06 +0000 (UTC)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com
 [209.85.208.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2ABD910E176
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:39 +0000 (UTC)
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-6b86fcbd647so1624784a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797630697; x=1798235497; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
 b=ilhsl32ZXwqZI9nach6AEBBpC5RKPY4OC2Y3rxWyiNmIRMMLZAKeRMivmCzor7PgoL
 tg2p3EHhbv0NOdpeMA+7CEc8DiyHUjdyEmwVaw6VdVd2W4YN7QiC2lMKtAY31PjDQtGd
 MM+6IP6t9ZT22Z1RP3/k+InT9LnAx6IKA6xnzg2YU57qOYosz16l+NeKx4LyXXYLcqa8
 GljYoHhdaHAW2NozVth1C4UeS/KnrlenvNxOisKTCa85rMwsrEakXv5xRSjxDiqLNETH
 h/FpbC6yv3sO0NQ9NpHGpKiCyxFuWDKM7lQjxduAvTW+tf6jv3IwHqww7G4Y8l3PbhYt
 sd3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630697; x=1798235497;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
 b=1jronR5kFNeUa4sPZY+2/1qnD9YpX5JTThe7vCSkmnr2rN/K7TzvTaNCHuyPe5ytY6
 uEgTOAPwxwopgAItGmhsHFY5iVC6/SuQ1Y6g48YKbyql14+X8IZ1sc8u+e9lYkStf7Bj
 vo3bWy1c+iHTn0vYbBx7mrv8uTWS/sZ7zYPeXGzthYYcXEiaqOHnSYwemrJzeBUZnM9R
 bhr5Dp/gJUfm8fGTtwiXMm2jA86jiV2crJPuSHv/pwbeXXOpWTNd/LQH1Fioj9uY6F5r
 hUoBNv0DGdTYQgK5Az7zeS9N3lVHLos8tl5cggu8o0D0QIQHeJdtZBiVI827hunHCDTJ
 7k1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHWUoqDfwWnR7l60pC3hJSetWIlX7XKvvW0ub6DwPhtxilEG6Ze5Wdk3PyaDqndm3hrs6h+BH5VL84=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFDbk6SJDD6kQSgteVHoX+0YWyB9jo818DGs2GqyC18xH0jqdyA
 zK9E7qncUlnfoK5j3mHietsOuDC4UeGO27MWQwUe0iEb/5rUtSPvJsCX
X-Gm-Gg: AZFdTZfUQ2n29SYrTZfWQV9QkdSOV1Ymr/aR6UjIZDME0oP7azXzMM+j4QBNFvHZwAE
 OUp6kMdsLL5PauqlFW/2+Yfg/HBQaNBF28VvgeYvuKrqaGKtayDM+yY77ahMFqUfYmLMEwUBQbN
 RXHtc+msZZ/ISiaQUofgeM9+cyjHW/Xh+MpIhezhTrdvPvickVTjjW+PoArJWmEMWGYn3TH3oQn
 n2UtGJuZZ/nLDfyGC0k2XLjwqs64OXdzif3jnBo9Yvxzc2PrPid12TXH4T54iMlYq9saHGh8cQ5
 QsOnwhvjHgKvCch46TbaIz9lZ5jnsuW2agIHvUL4RLT64vAxHle356gtQ5bgEZS5SUXsaHe3cdZ
 VH73hDCNm/R9OVaNY6U/FxQSVueP3U8OagwV/ez47CxFA+bht/CYfCuCIVGMtnYsFSdCrfGBHuv
 ID4181Bkc8A8EpgGCufTT7UPH25Su0zlY9UA0i34aQ8aMob53BpS5QIv7AT/pEdfLVF4zCiHoW4
 fWK0y4lcUQ2enkTc4RZBlUbD7Ifos0n4W9qheiLMA69Ilv5jwpgDsu4btKdtav8U36NGqfMtHt4
 DBZchbb1o7H/i5wF8Ito1kJs/GnImkCs5J+NGdgg3CGRfEOljTtFQwstMECmz3nlTDDoUb0Lthi
 U82gOCpz1eHCW9HEdBgWV1pXAWIPMpLHwv2hqvShyZl8Flg2eEAzRO73F1mtw8qfWdW0D9NFi3e
 AOdesMVKxQR78FJ2rublX/Vwtbsg+Qlj9DzA==
X-Received: by 2002:a05:6402:548c:b0:6a9:8863:ada4 with SMTP id
 4fb4d7f45d1cf-6cdb43a8ef7mr763634a12.3.1797630697480; 
 Fri, 18 Dec 2026 13:51:37 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:51:36 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 nouveau@lists.freedesktop.org
Cc: Ben Skeggs <bskeggs@nvidia.com>, Dave Airlie <airlied@redhat.com>,
 David Airlie <airlied@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Timur Tabi <ttabi@nvidia.com>,
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 Jan van der Lugt <janlugt@gmail.com>, stable@vger.kernel.org
Subject: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its first
 backing
Date: Fri, 18 Dec 2026 22:50:26 +0100
Message-ID: <20261218215027.21486-4-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218215027.21486-1-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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

Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
reservation object, which also holds the fences of all GPU work
submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
unconditionally, so moving such a buffer waits for all outstanding GPU
work in the VM, even when nothing on the GPU can be using the buffer:
when it has no backing memory yet, or when it moves from SYSTEM to TT.

ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
long-running job is in flight, creating a new buffer therefore fails,
and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
in NVK).

Skip the wait when the buffer has no previous placement, or when it
moves out of SYSTEM placement into TT or has no pages allocated yet. In
those cases the GPU cannot have pending accesses to the buffer's memory.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
benchmark whose compute jobs run for more than 15 seconds failed with
VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..a5bfeac0870b 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
+	if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
+			 (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			goto out_ntfy;
+	}
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
-- 
2.50.1 (Apple Git-155)

