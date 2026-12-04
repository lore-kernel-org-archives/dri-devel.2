Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99546606A330
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=J3EeG8NO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDD8B10EC4D;
	Fri,  4 Dec 2026 17:40:36 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B0F410EC4D
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:40:30 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8b5a6f2f27fso648935b3a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796406030; x=1797010830; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
 b=J3EeG8NOJsPKakBqx58oyea8b7Vq/6dctUDYOlpfbdPY8hS71C82sjGE7RQgNznI5g
 IsnTzFP1jdlKYn//7BX8yVRAbBnm5BLXU/Sw4eTxBAk6jzXsvRXPMh8s9bKPpXPl6/ZE
 86T+zS2gHCkQFRuZPx3wPb4fLGxbk8H6vb4rE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796406030; x=1797010830;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
 b=ztPr90zOcxiIy1Aj4JjNXo0Zs0zp65fR3vvrECp+hSj/53Yp/pFWkbb63UqTFAT3cx
 ufioqNxah3GPHGuefepI+gG2NKcm42Td1rLFNzM1PYtt5g0OyUhrjj12rH5jNRcplfFu
 myRn/k3IH3D8WNzCO+Pmcd3efxBW8ugqUj8x81SK1wnxrm7FMm6OnBPDvce6WkoJlQhj
 vvDaC0NRs+2qIrf/TSCjrTFyoDLvq5ba0r//FQY8nq7EdAF9gRGsYS+Gl7ImiKCjKmhX
 7QRitq9YJgiMYoaAhDC39zOmUCO8kr8owmT4E1A0lDzjhe01RGRiesdewD3tv9yf3ijb
 umGA==
X-Forwarded-Encrypted: i=1;
 AL+hErHscrOlk+PNg1FPzKaiTFXQILCsDFy2n9kK+IvshTEoZsMsKNb9MnwXdKY6dHWMYWclJwPxu0nl4Bw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z81K2xVhcxLjs0aoJc26ERaAuJJnmXFDvUU5K6NXA6XwoYT/9rV
 HaI4S1C2VAyjFyESoJYWhAdHfqgJRaqmQZalS6aXT2uUPLWXFGW15Tdu1ulPborHFes=
X-Gm-Gg: AZFdTZcOSKc29sycpkvS8fBHr5+F5VduuoJ437ToTjf7GMOISnTkyv0pGu9wGY4iGWU
 7UTWaWKL8VsuLtKQTkkirylDxxSsLgeZaLFc058Y5TlOGZm8S11kqoBhtOGKcJtqB3cdW0Nz36s
 yw+FIO7gK3+RupNXaEdBMzIH5/3JXcX/ljkUZqmzV/BlhGvPhmW6TrhpGu9dqGwXUC6g4OjJwIs
 t32LQm1XpjZArXMD2W9q4q1YSSylIPCiNUMZwRnJw2rpqR6tAEKtSxxruztA5SO4fk/9A46QJ1D
 Rgl8m00j7G/bswSknN1bLZALiXtXw0aO01m3sEifTkV3NA37yVV9tI7c5NiCcolVjpgB2Itdmfp
 ipU24nnWes0G9MYTHl6N42qXeUHgOUlpeyLPxEN2w7m1KbZrXEdIAbp9LV0sDWSKgK5wQNV84xm
 EWK00DUEJWJPOYmGF0WqUJPs6f7uNnu6VecRXZDZWhSCYXM95NN9tH83LFiWXcGlVAMFA1AaJw/
 u3O7b2RgEqotbuVMoffUR6uiIHlwIjBmUYS4HurkCw8mYUoi+F3cwl4s14ZchUgmRLdhsvx2bs4
 i2xYvhjIS67UoPi/RhOBzIoHQEDlVvbzzQrYG57lEKsDtzMwPtAzGxpxR6bOdxUGaOmi0TbnuvD
 Mg+swvQ4qBCtq
X-Received: by 2002:a05:6a00:2d0b:b0:893:1336:4816 with SMTP id
 d2e1a72fcca58-8de2ebaf3d3mr2884908b3a.57.1796406030068; 
 Fri, 04 Dec 2026 09:40:30 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:40:29 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Haoming Gao <Naixumogu@whut.edu.cn>, Hu Xinyao <huxinyao@kylinsec.com.cn>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 1/3] accel/rocket: Fix iommu_map_sgtable() return handling
 in create_bo
Date: Sat,  5 Dec 2026 02:40:07 +0900
Message-ID: <20261204174009.274509-2-sidong.yang@furiosa.ai>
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

iommu_map_sgtable() returns ssize_t, not int. Storing its return value
in int ret truncates any mapping of 2 GiB or larger (reachable via the
__u32 args->size) to a negative value. The error path then removes the
drm_mm node without calling iommu_unmap(), leaking the IOMMU mapping and
causing subsequent allocations at the same IOVA to fail.

In addition, if iommu_map_sgtable() ever returns a short mapping, the
error path fails to unmap the already mapped range, and the drm_mm node
was sized from the unaligned args->size rather than gem_obj->size.

Store the return value of iommu_map_sgtable() in ssize_t, size the
drm_mm node from gem_obj->size, propagate negative errors directly, and
unmap partial mappings before returning -ENOMEM.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e0f1..c50b685bf6df 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -66,6 +66,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
 	struct sg_table *sgt;
+	ssize_t mapped;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -77,7 +78,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	vm = rocket_vm_get(rocket_priv);
 	rkt_obj->vm = vm;
-	rkt_obj->size = args->size;
+	rkt_obj->size = gem_obj->size;
 	rkt_obj->offset = 0;
 
 	sgt = drm_gem_shmem_get_pages_sgt(shmem_obj);
@@ -94,19 +95,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
-	if (ret < 0 || ret < args->size) {
-		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
-			ret, args->size);
+	mapped = iommu_map_sgtable(vm->domain,
+				   rkt_obj->mm.start,
+				   shmem_obj->sgt,
+				   IOMMU_READ | IOMMU_WRITE);
+	if (mapped < 0) {
+		drm_err(dev, "failed to map buffer: err=%zd request_size=%zu\n",
+			mapped, gem_obj->size);
+		ret = mapped;
+		goto err_remove_node;
+	}
+	if ((size_t)mapped < gem_obj->size) {
+		drm_err(dev, "failed to map buffer: size=%zd request_size=%zu\n",
+			mapped, gem_obj->size);
+		if (mapped)
+			iommu_unmap(vm->domain, rkt_obj->mm.start, mapped);
 		ret = -ENOMEM;
 		goto err_remove_node;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
-	rkt_obj->size = ret;
+	rkt_obj->size = mapped;
 	args->offset = drm_vma_node_offset_addr(&gem_obj->vma_node);
 	args->dma_address = rkt_obj->mm.start;
 
-- 
2.53.0

