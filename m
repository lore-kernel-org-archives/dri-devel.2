Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4761606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=H5p/C61I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DEBC1130D9;
	Fri,  4 Dec 2026 17:40:39 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3059D1130D9
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:40:33 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so857533a91.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796406032; x=1797010832; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Rfmyun7YDA3cp3oLOvS63YzGW7WbIR0UYnU0V34ung4=;
 b=H5p/C61IulbeaBbdoFPaTL0b+V/gxYipE7hQ93yixVJ5aXNnXsN+7QI8YHYF/kqKYM
 oO7pNdz8mE+z9DYwWlR6fIWDL61gyyTxz8aOVPugAziIkfMgVo8l9nPWWKsyfPkMKdDN
 +PQAyK2jfQvsVXw/Mti4xrgv2MKA9MdcgM8YU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796406032; x=1797010832;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Rfmyun7YDA3cp3oLOvS63YzGW7WbIR0UYnU0V34ung4=;
 b=mSKVNWrKpfzi5mtgXD+ZMrFYfCLuHpgoinLYgl2miJJno81JC1amWzeXsxfOzO2qn4
 e+2UA1qpuGk+62hWr7aCBKXUuckHWMXsez433VoTIRJuvXoEVtKLBuehNclRBdEK+hsr
 LEqY+ULK/3tDjREOTMkLaQzwvmwYbGRFapCRnag2Bb66sJc8LcszM+Npej5DlIrWoG3o
 Zf1AHnOckT/z8TgTBS5aau79UwVGxYRwSd1Gv666PXDPdmtQBbOdiN7JSsCrDORATfEb
 Tz9x+CutAIrcqGfexAfj5DPChRZCIGiQojMtO0Pcs+Br7rP0y/tt7GDMMQyi1B2y5yxb
 huvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEoS6VfjXZuqOWqj8sKPDQrkJFsg9LNswq1eHYpKcDL3RUe4GxWiBJT6ohMeatOttLnz+YyLD5+so0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uED/Txi2W4wn5UFvzjBFxJzlhBY3GglMSdpWdClTa/El15FC/lB
 6tRldmTYBwHnMa0uzGj9v4BQT+nGlycIWX/E0XA7T2qQFUQQUkZYgD+36TLntsMAAwI=
X-Gm-Gg: AZFdTZftqSby+60SgyVC5ozxp6eC8NAp8jfVa7QRJ4OZW1Fy7EO7Sq4VC/YGN83IIag
 GfNZmN4JblceEN++hWLPJNK+sdER7yS/V3r9U9hw4xHf42EYxbTY6Z17GZlF266JvJH+lkmBXL5
 0EOB0ffdUMIepAO8jmOAXBWBsQhq9KuH6Zr7XTD4/K8alNRj2W/vFdP/UvYpt3FrEEijGuEkrEa
 Bk1/TPpsLGr1YZgqpngr7OWBEyCxOQrK0Z1DqZVPULBII+UBZKLjdSom/lCKlQn3ZI+1oYSiwn5
 yfARa6gzgylYzVpavi8wZi6gA/x+VBqJWvVScXC4OjUegtXXVpMOHDMjHku9+fu7A2XFNRSOwIW
 iSb0NytzbEbslevO3ti73t0hO57eW6ziM/w6lXtpuuxJD+5rU84s1hZjir4zgd2Dg25fRpqBfGP
 YWgzxEL+B2RqKsfvYJNZ/YskEAS457y7M28sZZ3rRrxIYuZI6PSryDyRgKRJFBdGcydhh0oWJ/R
 a5otX14INAfc6jpSItxeYrJnBmpDMyym3wAafIqOKjwrj2CFPbui500xlwJlM213ONDY6vCC0Tw
 H2rLicVZAk/8JigZ8z7cp6iONorkwTYflqbHv9Z+mR4tfuNlabVEtNSQgvugy3IwgtyxBXRrNPX
 heGt5AUhz3aLBa2ASFbs0GwIRlH3baTSInw==
X-Received: by 2002:a17:90b:224e:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b5e063ee1amr2398872a91.19.1796406032419; 
 Fri, 04 Dec 2026 09:40:32 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:40:32 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Haoming Gao <Naixumogu@whut.edu.cn>, Hu Xinyao <huxinyao@kylinsec.com.cn>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] accel/rocket: Skip CPU cache sync when prep_bo wait
 fails
Date: Sat,  5 Dec 2026 02:40:08 +0900
Message-ID: <20261204174009.274509-3-sidong.yang@furiosa.ai>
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

rocket_ioctl_prep_bo() calls dma_sync_sgtable_for_cpu() unconditionally,
even when dma_resv_wait_timeout() fails with -ETIMEDOUT, -EBUSY, or
-ERESTARTSYS.

When the wait fails, the job may still be running and the device still
owns the buffer, so it must not be synced for CPU access. The caller
gets an error and cannot use the buffer anyway.

Only sync the buffer for CPU access when the wait succeeds.

Fixes: 525ad89dd904 ("accel/rocket: Add IOCTLs for synchronizing memory accesses")
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index c50b685bf6df..2fdf9cf6548b 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -167,9 +167,11 @@ int rocket_ioctl_prep_bo(struct drm_device *dev, void *data, struct drm_file *fi
 	else if (ret > 0)
 		ret = 0;
 
-	shmem_obj = &to_rocket_bo(gem_obj)->base;
-
-	dma_sync_sgtable_for_cpu(dev->dev, shmem_obj->sgt, DMA_BIDIRECTIONAL);
+	if (!ret) {
+		shmem_obj = &to_rocket_bo(gem_obj)->base;
+		dma_sync_sgtable_for_cpu(dev->dev, shmem_obj->sgt,
+					 DMA_BIDIRECTIONAL);
+	}
 
 	drm_gem_object_put(gem_obj);
 
-- 
2.53.0

