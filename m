Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4529606A692
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 11:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TXa4I97X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E25210E7A1;
	Sun, 29 Nov 2026 11:38:11 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FB0010E6F9
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:37:27 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso87881835e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952246;
 x=1796557046; darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O90SDAjujySEWta2fpOrIIjtiqcHlwW+H3zC7B8gxpI=;
 b=TXa4I97XGqmiDAZoZwbyXqX55jw1Fj6X1Hnh5Y+8mNSE77B9DPKnKSc5yePqH+4k7I
 XD3tJm2VPWADRUkoKAOEvvJsSxm5aSgF/vsUlBD8J5cJGP2bR1aOQqa5mf2I6gOeMdjL
 3rMKJNX0Hy6WIriy+6VRYVat2IkQ/04lCvMXIRyZ17ov5PbUWJquS3qAXP9/FFkfqZrw
 Lmevrlj7lrLDRWTlhpVNCIkPBbVeRbQHlaHW7MZDR+VzBYHNYPNA0Q90wAPRo20CdSft
 8wNPhmB/f4BksB56PyJhn/OPa8NzykCb63SRHKSPkLXwRzVMYbPkw/EsW099yQkCQv4R
 s85g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795952246; x=1796557046;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O90SDAjujySEWta2fpOrIIjtiqcHlwW+H3zC7B8gxpI=;
 b=ln7T1AEnQBitBYs9LC70LLMTbWlXrDDeEaufTepwzCpcFhkOo9JH1vtlbvxDUxiuOD
 p/DRlhT1NJYtKVoIeiQxaBOAZBTF/M1ZsGQT76bkU3svycvsu3013raTiuQnhj8mvTU/
 WnwBKPWzXp0OGQr0uO3EwVM9cvDJ9DOB31kEnXo+9JhesAwbY05IIS1a97oQ27oyBzSP
 64uSZaEyARIvb7V0lEt0plmbIOLedpGL4YF0Xr1qN77LHqLdKrylCFKR9FUjKoYySyFH
 lyFrkOFD03iTBusfWQEUEgtpZYRgYTnBVADrUIxTQq5ODidkHTB/QRnKVWWrNcHcJn6p
 dUvg==
X-Forwarded-Encrypted: i=1;
 AL+hErF6dgJ00kxzIieZ+/F6iQUS4r0x+qk+JZCUh685gwjHlKpKfc9uiL6+1cC+6M0OdCvM8VGvXIv+l9o=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+d2dQT55SYuaoQTWPEuzrmFg+k2x/iziSkb0prL8p1gX/rytJH
 bCibj+F2PX5MJmPPpTT3s5NY2DU+XFbSTugYlWfBrlfNPy58XaaGuu4ia/vllyXt788=
X-Gm-Gg: AZFdTZch+DTrW0EGI3jMK/6mn7VCR/zeFQB9SsN8JWKKLBLUVcBBd+KOwIX0TYUpLUR
 NU12Eug1LOxpPEcSINBsNa7lpbehheuu2wfp+aT/SASwhyXy6iOUn/+50ZbHm6gkBYL6azK0lUV
 MRr1mntfvtaRvGm/E7qgrIQIUOfvAf8rIoHhQmrwGOod5Tu+++n98qXBspNCEI9l5p7YhChydUy
 GpPHybTGLFNWbdu0hVP3xJEOIGYbI4w8wadG3C2QLrmcIT5OkLu8a8QwEuGqi2KkhvZTcSTok/b
 JLR4LTROsbQD5F+hCg9z6onB3/jMtU1chF7EL1xi85h6Rs5ymg3OlR+8dgW+ttzQmHpu4bT41wy
 a9LLpsf3+XrfU/W7s4RPRk50rY/P/EHGMWBrXSN2T/Ul13D+IV+MfWO8vjDUwDv48N6VQobOFGA
 iAauI8QO/mHnDajnH9RNaeyiDgopE7PiCYCpZBMqI/Fxw8en6cKJ1aTZ/HJvY6JfpG9kisTVUe7
 jvuN0cEJNnVzJx0FtQv91BADjVgIrkJwloT4y8UPsfzYhsnNJ+SNms4nDewzTx6JQ2H0MSEGFTk
 8sIrlAlNwaGXzjmHFvHt2s0bC4781hZbJCixHWK/9EpxPmUrgGTrJSMZy6mbum+shok4FcfJb+I
 hM5yQLXe0vPPO5pCQmTCdCWsm7pUsFxdjje2Zdhr/PBM2QkK5SQ==
X-Received: by 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id
 5b1f17b1804b1-4bb88820bfamr653132665e9.30.1795952245584; 
 Sun, 29 Nov 2026 03:37:25 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz.
 [46.135.55.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 03:37:25 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:43 +0100
Subject: [PATCH v4 10/14] accel/thames: Add IOCTL for memory
 synchronization
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-10-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These DSP cores have their own access to the memory bus, and it isn't
cache coherent with the CPUs. Contiguous buffers are mapped
write-combined and need no cache maintenance; the others are cached.

Add IOCTLs so userspace can mark when the caches of a page-backed buffer
need to be flushed, and wait for every Job still using a buffer, readers
included, before the CPU accesses it. A wait that fails returns before
any cache maintenance.

Initially based on the same IOCTLs from the Etnaviv driver.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- No cache maintenance for contiguous buffers, which are write-combined.
- A wait that fails returns before any cache maintenance.

v2:
- Add thames_accel.h UAPI header (Robert Nelson).
---
 drivers/accel/thames/thames_drv.c |  3 ++
 drivers/accel/thames/thames_gem.c | 62 +++++++++++++++++++++++++++++++++++++++
 drivers/accel/thames/thames_gem.h |  4 +++
 include/uapi/drm/thames_accel.h   | 60 +++++++++++++++++++++++++++++++++++++
 4 files changed, 129 insertions(+)

diff --git a/drivers/accel/thames/thames_drv.c b/drivers/accel/thames/thames_drv.c
index a51938ed492d..1b34e1269f19 100644
--- a/drivers/accel/thames/thames_drv.c
+++ b/drivers/accel/thames/thames_drv.c
@@ -253,6 +253,7 @@ static int thames_ioctl_##func##_entered(struct drm_device *dev, void *data,	\
 
 THAMES_IOCTL_ENTERED(bo_create)
 THAMES_IOCTL_ENTERED(bo_mmap_offset)
+THAMES_IOCTL_ENTERED(bo_fini)
 THAMES_IOCTL_ENTERED(dev_query)
 THAMES_IOCTL_ENTERED(job_create)
 THAMES_IOCTL_ENTERED(job_submit)
@@ -263,6 +264,8 @@ static const struct drm_ioctl_desc thames_drm_driver_ioctls[] = {
 #define THAMES_IOCTL(n, func) DRM_IOCTL_DEF_DRV(THAMES_##n, thames_ioctl_##func, 0)
 	THAMES_IOCTL(BO_CREATE, bo_create_entered),
 	THAMES_IOCTL(BO_MMAP_OFFSET, bo_mmap_offset_entered),
+	THAMES_IOCTL(BO_PREP, bo_prep),
+	THAMES_IOCTL(BO_FINI, bo_fini_entered),
 	THAMES_IOCTL(DEV_QUERY, dev_query_entered),
 	THAMES_IOCTL(JOB_CREATE, job_create_entered),
 	THAMES_IOCTL(JOB_SUBMIT, job_submit_entered),
diff --git a/drivers/accel/thames/thames_gem.c b/drivers/accel/thames/thames_gem.c
index fd1ee8429e0c..3c2846bb5297 100644
--- a/drivers/accel/thames/thames_gem.c
+++ b/drivers/accel/thames/thames_gem.c
@@ -972,3 +972,65 @@ int thames_ioctl_bo_mmap_offset(struct drm_device *ddev, void *data, struct drm_
 	return 0;
 }
 
+int thames_ioctl_bo_prep(struct drm_device *ddev, void *data, struct drm_file *file)
+{
+	struct drm_thames_bo_prep *args = data;
+	struct thames_gem_object *bo;
+	struct drm_gem_object *gem_obj;
+	unsigned long timeout = drm_timeout_abs_to_jiffies(args->timeout_ns);
+	long ret = 0;
+
+	if (args->reserved != 0)
+		return -EINVAL;
+
+	gem_obj = drm_gem_object_lookup(file, args->handle);
+	if (!gem_obj)
+		return -ENOENT;
+
+	ret = dma_resv_wait_timeout(gem_obj->resv, DMA_RESV_USAGE_READ, true, timeout);
+	if (ret == 0)
+		ret = timeout ? -ETIMEDOUT : -EBUSY;
+	else if (ret > 0)
+		ret = 0;
+	if (ret)
+		goto out_put;
+
+	bo = to_thames_bo(gem_obj);
+	if (!(bo->flags & DRM_THAMES_BO_CONTIGUOUS))
+		dma_sync_sgtable_for_cpu(ddev->dev, bo->shmem.sgt, DMA_BIDIRECTIONAL);
+	/* Order the cache maintenance before the CPU reads. */
+	mb();
+
+out_put:
+	drm_gem_object_put(gem_obj);
+
+	return ret;
+}
+
+int thames_ioctl_bo_fini(struct drm_device *ddev, void *data, struct drm_file *file)
+{
+	struct drm_thames_bo_fini *args = data;
+	struct thames_gem_object *bo;
+	struct drm_gem_object *gem_obj;
+
+	if (args->reserved != 0)
+		return -EINVAL;
+
+	gem_obj = drm_gem_object_lookup(file, args->handle);
+	if (!gem_obj)
+		return -ENOENT;
+
+	bo = to_thames_bo(gem_obj);
+	if (!(bo->flags & DRM_THAMES_BO_CONTIGUOUS))
+		dma_sync_sgtable_for_device(ddev->dev, bo->shmem.sgt, DMA_BIDIRECTIONAL);
+
+	/*
+	 * Order the cache maintenance before a later submit hands the buffer to
+	 * the DSP.
+	 */
+	mb();
+
+	drm_gem_object_put(gem_obj);
+
+	return 0;
+}
diff --git a/drivers/accel/thames/thames_gem.h b/drivers/accel/thames/thames_gem.h
index eb58193644e5..18b170820944 100644
--- a/drivers/accel/thames/thames_gem.h
+++ b/drivers/accel/thames/thames_gem.h
@@ -45,6 +45,10 @@ int thames_ioctl_bo_create(struct drm_device *ddev, void *data, struct drm_file
 
 int thames_ioctl_bo_mmap_offset(struct drm_device *ddev, void *data, struct drm_file *file);
 
+int thames_ioctl_bo_prep(struct drm_device *ddev, void *data, struct drm_file *file);
+
+int thames_ioctl_bo_fini(struct drm_device *ddev, void *data, struct drm_file *file);
+
 int thames_ioctl_bo_bind(struct drm_device *ddev, void *data, struct drm_file *file);
 
 int thames_context_create(struct thames_file_priv *priv);
diff --git a/include/uapi/drm/thames_accel.h b/include/uapi/drm/thames_accel.h
index 2c2d997415cd..74d340f368da 100644
--- a/include/uapi/drm/thames_accel.h
+++ b/include/uapi/drm/thames_accel.h
@@ -54,6 +54,12 @@ enum drm_thames_ioctl_id {
 	 */
 	DRM_THAMES_BO_MMAP_OFFSET,
 
+	/** @DRM_THAMES_BO_PREP: Prepare a BO for CPU access after DSP writes. */
+	DRM_THAMES_BO_PREP,
+
+	/** @DRM_THAMES_BO_FINI: Finish CPU access and prepare BO for DSP access. */
+	DRM_THAMES_BO_FINI,
+
 	/** @DRM_THAMES_DEV_QUERY: Query the device's capabilities. */
 	DRM_THAMES_DEV_QUERY,
 
@@ -144,6 +150,56 @@ struct drm_thames_bo_mmap_offset {
 	__u64 offset;
 };
 
+/**
+ * struct drm_thames_bo_prep - ioctl argument for preparing a BO for CPU access.
+ *
+ * Waits for the DSP to be done with the buffer and invalidates the CPU caches,
+ * so that what the DSP wrote is visible to the CPU.  The DSP is not coherent
+ * with the CPU, and the wait and the cache invalidation are deliberately the
+ * same operation: userspace has no way of skipping the wait and keeping the
+ * invalidation, so a mapping is never handed out with stale cache lines.
+ * For a buffer created DRM_THAMES_BO_CONTIGUOUS there are no caches to
+ * invalidate, and the call only waits.
+ *
+ * Returns 0 once the buffer is ready for CPU access, -ETIMEDOUT if
+ * &drm_thames_bo_prep.timeout_ns passed before the DSP was done with it, or
+ * -EBUSY if that timestamp was not in the future at the call, 0 included, and
+ * the buffer is still in use.  It must never return -EAGAIN: userspace reaches
+ * this ioctl through drmIoctl(), which restarts on both -EINTR and -EAGAIN and
+ * would spin forever.
+ */
+struct drm_thames_bo_prep {
+	/** @handle: Handle of the buffer to prepare for CPU access. */
+	__u32 handle;
+
+	/** @reserved: MBZ. */
+	__u32 reserved;
+
+	/**
+	 * @timeout_ns: Absolute CLOCK_MONOTONIC timestamp at which the wait
+	 * gives up.  A timestamp in the past, 0 included, makes the ioctl
+	 * return without blocking.
+	 */
+	__s64 timeout_ns;
+};
+
+/**
+ * struct drm_thames_bo_fini - ioctl argument for finishing CPU access to a BO.
+ *
+ * Flushes the CPU caches, so that what the CPU wrote is visible to the DSP.
+ * Userspace has to call this after writing to a mapping and before the buffer
+ * is used by a Job, as the DSP is not coherent with the CPU.  For a buffer
+ * created DRM_THAMES_BO_CONTIGUOUS there are no caches to flush, and the
+ * call only orders the CPU's writes before the Job.
+ */
+struct drm_thames_bo_fini {
+	/** @handle: Handle of the buffer the CPU is done writing to. */
+	__u32 handle;
+
+	/** @reserved: MBZ. */
+	__u32 reserved;
+};
+
 /**
  * struct drm_thames_obj_array - An array of versioned objects passed by pointer.
  *
@@ -741,6 +797,10 @@ enum {
 		DRM_IOCTL_THAMES(WR, BO_CREATE, bo_create),
 	DRM_IOCTL_THAMES_BO_MMAP_OFFSET =
 		DRM_IOCTL_THAMES(WR, BO_MMAP_OFFSET, bo_mmap_offset),
+	DRM_IOCTL_THAMES_BO_PREP =
+		DRM_IOCTL_THAMES(WR, BO_PREP, bo_prep),
+	DRM_IOCTL_THAMES_BO_FINI =
+		DRM_IOCTL_THAMES(WR, BO_FINI, bo_fini),
 	DRM_IOCTL_THAMES_DEV_QUERY =
 		DRM_IOCTL_THAMES(WR, DEV_QUERY, dev_query),
 	DRM_IOCTL_THAMES_JOB_CREATE =

-- 
2.54.0

