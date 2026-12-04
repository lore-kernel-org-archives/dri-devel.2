Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11234606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=PH3gjQu2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 650A51130D4;
	Fri,  4 Dec 2026 17:40:42 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 461B31130DA
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:40:35 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so916305b3a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796406035; x=1797010835; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tpqdnSuB+znhrxcoUMf2zcADv34Ykf58TmOPlqIPuWk=;
 b=PH3gjQu2HMPghm2EFtPQM/4qANnq2atkFA4CqHt3F18PwYPSnunys8fEJKYu/k6p16
 +CxzMdcVCrkcRVEIvi7alMmK2yfe8s78cl9g3YrCwugPni6XoYa61gCSi2kguL92xp/C
 VaMikwSKmFdWcvC38kxTMpTWYum26QfSSbE+Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796406035; x=1797010835;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tpqdnSuB+znhrxcoUMf2zcADv34Ykf58TmOPlqIPuWk=;
 b=GPwft/3Y/7yl7RxBa2VsIzECWg8xgR0nWDreVl2qR20URBaIjrtX52+0V3bIwq7O5x
 EJIn5KcZwFNWbnePR2NczlHAedL0OfxCFPslGFdsn0ydPY/ppAFfTtDDXhjPfaDp7kXo
 9EW3Y+v73lvzgnVgLYo4cpKHei0iketgLEhdzLzxRL7wUrWaQVw6HOl+FtsAURSqx75I
 gU8xjcGVMDyqWGDTgTl4VxbGWRPhFOmrf0X2VJp8DL/HmB5FTjrBKWoW8ER5q82CT6bK
 Md+ZcjGWdWHISITFhylOec4goP+LIAw8gJpzbyDb4HXnnnk0D/vQIG23nE6XEGH3vyZz
 VP4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGPq1ugun+nHLn5HNJ5X6QOqEM19eaZ3U4kQBZQjCU6VFlldNsx8k8/okgr0e+qAhGadCSn4SDTm9k=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9SMerXTRZqMlfqHlijTQX2I4Rj4C4TQdzmYp5iPCv5EmwweDRP
 nfjVnKxn/eNwpU7RKvSs2PzVlZBHXWIgk6EUWkreQWkV8rEad/wW+vlWHUXdzN7PT0w=
X-Gm-Gg: AZFdTZduLvI+FC6MQ6+qEV9zIIyRV3TEVdJeBOErm3xtAO/PmM3dUaus6y+cY4SPafh
 uwZIpDyfsGWPPY1ZLzlUwRl4XTa+p3wHJVIfdvKJcjxrEPWVTi4FbNoPGMkMCpvzZEMnWgkwCQ0
 8Tb/vgZxqJXBXb3D8JoYb+3QlUZ2qubAyhmtueWuwp6VKSt8w2GQnexILQ1os2RgAqaW57h2qyJ
 IpBp1f1LI+fe4MtklW68HdV1RcvhJf+rPD/RkwbMcREVBbYyugzd+xl4k1bmOneaV1b7VJjVgb4
 wWUodU90IPbuITNjvqSzpy+H4FNGUeSvuaMd7MhvQMmTIccJhWhEgmU9Xb4/0kqM0ZTbmoc8NqQ
 ntavVzb3Pdbz/WTZoJjT3JK+5O6qeXa2ZSmvfe0/IlnbtooIVZhZG1gUVW3yNp7a4lZ2VxCYYkW
 4bzDBG9zqRKTc8CJDLBV0QI6kD3FDQol5yurdlklS5GX4KiS3v63j2z0K5GmWTvglIaDv0FLOBp
 I0hnuqOuYkb6mEB/TxKr2RG4QosoLsxuHJRbwLVSi+ly29IkZxwyOSkWeQBriYzgSHnFSulQ750
 iBrgsaP1Qe2dWbvCbtnr//+Dq0D15o9yMDZelS+9C7Nth1kQsNK40UT9CzB1ppDeNfT2Acplpo2
 Rh2vK+MsY0Q6J
X-Received: by 2002:a05:6a00:3020:b0:8a0:2cfd:87cb with SMTP id
 d2e1a72fcca58-8de2da10397mr2765416b3a.43.1796406034737; 
 Fri, 04 Dec 2026 09:40:34 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:40:34 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Haoming Gao <Naixumogu@whut.edu.cn>, Hu Xinyao <huxinyao@kylinsec.com.cn>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] accel/rocket: Wait for read fences in
 rocket_ioctl_prep_bo()
Date: Sat,  5 Dec 2026 02:40:09 +0900
Message-ID: <20261204174009.274509-4-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DRM_IOCTL_ROCKET_PREP_BO begins CPU ownership of a BO and has no
read/write direction flag: userspace calls it before reading an output
buffer as well as before overwriting an input buffer for reuse.

Since commit 4d8cb7be620e ("accel/rocket: publish read fences for input
buffers"), in-flight jobs attach DMA_RESV_USAGE_READ fences to their
input BOs. Waiting only for DMA_RESV_USAGE_WRITE therefore returns
immediately while an NPU job is still reading the buffer.

Wait for DMA_RESV_USAGE_READ so PREP_BO waits for both write and read
fences before transferring ownership back to the CPU.

Fixes: 4d8cb7be620e ("accel/rocket: publish read fences for input buffers")
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 2fdf9cf6548b..586b7230872d 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -161,7 +161,7 @@ int rocket_ioctl_prep_bo(struct drm_device *dev, void *data, struct drm_file *fi
 	if (!gem_obj)
 		return -ENOENT;
 
-	ret = dma_resv_wait_timeout(gem_obj->resv, DMA_RESV_USAGE_WRITE, true, timeout);
+	ret = dma_resv_wait_timeout(gem_obj->resv, DMA_RESV_USAGE_READ, true, timeout);
 	if (!ret)
 		ret = timeout ? -ETIMEDOUT : -EBUSY;
 	else if (ret > 0)
-- 
2.53.0

