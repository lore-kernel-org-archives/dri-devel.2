Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F49606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hvRAt8rp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9282F10ECF1;
	Thu, 10 Dec 2026 04:27:25 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 222A610ED18
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 04:27:17 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-3874cf36e63so358441eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 20:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796876836; x=1797481636; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UIs3oW4Eeupb8K11d7v0tIZmKs0PtgOWPCNGeJxJF8Q=;
 b=hvRAt8rphX4VDzOrR2t8FQIV0yZShOtht3fFPuPFa2obRyXfMMP54CnP56I/L90X1+
 LU9GGa4bA/qxSXrTedaWEOEPlqrHkHUBxQu8XYtRUE1vI1OX/4Jw4+h85OWducK+Xewe
 XGwxZOvPZm3EaLQ4wxR+BGO8Udkc7u7xFNPJhHHQWA8d0qRjDwGxAFY0a7jPgRBhAgJx
 UkG9IE8oh0KL0nHCEh7MauBWtDodjsM1GHRkbJfrHXUXz7eG8hTsQ78B8GWYUGDt+lCo
 gutROcBjRWVlXGVLVs70OZuyN82Simx9hn0ELx52Oc5pzD4CLRfOF/I8iUEDaLpQ144k
 00Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796876836; x=1797481636;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UIs3oW4Eeupb8K11d7v0tIZmKs0PtgOWPCNGeJxJF8Q=;
 b=qxUW4Zi0esG5jTrwXuQ7/3C13VW8TS7Yx5lZ0fS9IDt7n32ZNWTU6hQFYKLB2fU/ih
 Qdymee6JPtB71cvneIoHZEyaigtEB6XeQHSA0Cp/rDcPj1QECbLAfjt5maWO+5g4qoOl
 NZCbx2QxhEi4fLngR8x1Q2tKg/It3tNPmZJvCFp2nkVAstrGHJFG+iTQfI2UayaoV4PJ
 25ZpYCDYs7Bjy1V9EQJbLlMnacRvRtmeQ63jd6iEYxh+vtmrWG2ysMOfAFiUoeD5TaXp
 mZ8CC8v41+0i6YG7vLyA4kXEEQHPIF4CP3zWNgZbqrfXnxdgruGUjGaGhvfY2UBD9REa
 fzFw==
X-Forwarded-Encrypted: i=1;
 AL+hErH9QcZJKDZOO2LE6+fWesGP+0Ry9Zcv+6GFxmDeezj6uECnvA5tckCro7ztvO1MjshmiV8yLoMNpeA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFnbXgXbcn2pYt2Z4nsnJiENBrbSb9DVNDINCfqaoi/7liBL+j+
 mxRa4Ipa7dxWtC/kktbrzBs5h/pUC8bLXyhyPdrWsDx2gOiNqmCEShKf
X-Gm-Gg: AZFdTZf0KdXkYVtOOETtilsw0Spprg3nhh4UnlLU6dkjbpmHwl7aSPYnETGjPEqDdb6
 by7NTGdqSGLUzXZ/nLQ6OoXlqdxMI9CflrTqbjy4wKaelbbhjOUw/o+kvmqpeFkjyM/lgQ0WkkC
 Bt6HCK0RTf9ewG50rDM20PM+zdr3ASNXMuxxuSHk2ulUfJdn/mF37tP82RYZbZAOrDTqTfFD8P6
 t2bAqyrlcpqQNfMwiB8of/FIU+6uB84xrYjAOk9VgPzt61m2mzxXq0rY/lcei3tRszRkFoGiRLB
 cRj2XAPdA7tP7+JDcmfgFEkgzGn5hPIbF38KVtgBw4WiFMM32go216tM9/geqxwq2gE5xFp6DHZ
 pH/+PsxtkTRN4qh2uHLTsXN+etvqqsdXlZgKDU+pH+BugwBnNDfuU7SpRzxktYzl9tfUFzOtq9B
 odrblik12N9PYdPJMG+zxP12N6rJ2s7DTR/sXB6mmF8gTep6Tf/gO5ovNMXV5XL8/XqJNzFBx3Y
 oK29QJa4QPCBkyrdEgSXuMqStIlwlFnJTqrKuZKEpnSgw8lE6um+WJX3zcXzkVJ7Tl4JzjdVl9j
 UL3csr1OtnC6XaBPnz5jEesLcHi6r9vH5jCk2uIAlQk3ZvtORCbdxfx5q1pTQc6jnH5NkTO07Qx
 UNn+R+4K9Adcc91QD08n/WVXhFgKxiWt+8LbGHLRmKxoEts3KqNmxOAb5JsfTTzDuemk0FdYb05
 3VQQ==
X-Received: by 2002:a05:693c:6399:20b0:387:51ce:d2df with SMTP id
 5a478bee46e88-389bc3aef55mr4414544eec.26.1796876836007; 
 Wed, 09 Dec 2026 20:27:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389be5382fcsm13015162eec.0.2026.12.09.20.27.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 20:27:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH v2 1/2] drm/amdgpu: post the card after the S3 suspend abort
 reset on soc15
Date: Wed,  9 Dec 2026 20:27:08 -0800
Message-ID: <20261210042709.270006-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210042709.270006-1-rosenp@gmail.com>
References: <20261210042709.270006-1-rosenp@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an S3 suspend is aborted, or run as a pm_test, the GPU keeps its
power. amdgpu_device_resume() then finds the card posted and skips
amdgpu_device_asic_init(), and soc15_common_resume() resets the ASIC
afterwards. Nothing posts the card again after the reset, so the IP
blocks come up on an unposted card. Since the reset was enabled for
dGPUs, a Radeon VII (Vega 20, MODE1 reset) shows a white screen with
flickering lines on every output after

  echo devices > /sys/power/pm_test; echo mem > /sys/power/state

Post the card after a MODE1, BACO or PCI reset, as the GPU reset path
does after a full reset. A MODE2 reset keeps the post, original Raven
skips the reset and an SR-IOV VF never posts, so leave those alone.

The UVD rings still report "Fence fallback timer expired" on this path.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/soc15.c         | 37 +++++++++++++++++++++-
 3 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 1ef0d1ef8c18..9cf56877d924 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1210,6 +1210,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 void amdgpu_device_pci_config_reset(struct amdgpu_device *adev);
 int amdgpu_device_pci_reset(struct amdgpu_device *adev);
 bool amdgpu_device_need_post(struct amdgpu_device *adev);
+int amdgpu_device_asic_init(struct amdgpu_device *adev);
 bool amdgpu_device_seamless_boot_supported(struct amdgpu_device *adev);
 bool amdgpu_device_should_use_aspm(struct amdgpu_device *adev);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index b12da3d50be9..e208346efada 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -966,7 +966,7 @@ static uint32_t amdgpu_device_get_vbios_flags(struct amdgpu_device *adev)
  *
  * Does any asic specific work and then calls atom asic init.
  */
-static int amdgpu_device_asic_init(struct amdgpu_device *adev)
+int amdgpu_device_asic_init(struct amdgpu_device *adev)
 {
 	uint32_t flags;
 	bool optional;
diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index b2024d05aa5f..f1916a15a3c9 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -1313,13 +1313,48 @@ static int soc15_common_suspend(struct amdgpu_ip_block *ip_block)
 	return soc15_common_hw_fini(ip_block);
 }
 
+/*
+ * Whether the reset on an aborted suspend undoes the vbios post. A MODE2
+ * reset keeps it, original Raven skips the reset and a VF never posts.
+ */
+static bool soc15_reset_needs_post(struct amdgpu_device *adev)
+{
+	if (amdgpu_sriov_vf(adev))
+		return false;
+
+	switch (soc15_asic_reset_method(adev)) {
+	case AMD_RESET_METHOD_MODE1:
+	case AMD_RESET_METHOD_BACO:
+	case AMD_RESET_METHOD_PCI:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
+	bool need_post;
+	int r;
 
 	if (soc15_need_reset_on_resume(adev)) {
 		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
-		soc15_asic_reset(adev);
+		need_post = soc15_reset_needs_post(adev);
+		r = soc15_asic_reset(adev);
+		if (r) {
+			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
+		} else if (need_post) {
+			/*
+			 * amdgpu_device_resume() decided whether to post the
+			 * card before this reset, and the card had kept power,
+			 * so it did not. A full reset undoes the vbios init:
+			 * post again, as the GPU reset path does after one.
+			 */
+			r = amdgpu_device_asic_init(adev);
+			if (r)
+				dev_err(adev->dev, "asic init failed (%d)\n", r);
+		}
 	}
 	return soc15_common_hw_init(ip_block);
 }
-- 
2.56.1

