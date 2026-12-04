Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE169606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTDEv6zj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BDE510FBC9;
	Tue,  8 Dec 2026 15:43:42 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1388B10ED04
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 23:11:07 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so908059f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 15:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796425865; x=1797030665; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ti5jXHhgcMUfDFget8qpzo6hdaxER6DZ39hX9J8tyc4=;
 b=PTDEv6zjnjTQUNvbrUHXgVibs4A1+0Xxb5Ni9qZKMMeZJvDz0c0jh9kwk2rMVSXwt5
 jteuPU1fi05J32O7uMB7xH+6pqnUOLxMOBZMvGExuxg/xhuGqt7+YMu4knbQofnRxGu1
 HdBwvlZH0BZHDJt0FkAGXd50qWBw76feI3nlN6yAvtXFpPQzyfYuFFqh53RzBrr+W8VK
 8BKr7aCr2gdRYHMLudeuMtEGyPDruj58iLEBFSRfFdvj8fNvymvg9rE/2fa9AP2nrWhC
 wMUfTR+Y5Z2QU0Wad7NBm2sIU0JNwIOa6pKmKEPGpolqRpVb5gisSAj5YQQG+L3pU1v0
 BpXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796425865; x=1797030665;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ti5jXHhgcMUfDFget8qpzo6hdaxER6DZ39hX9J8tyc4=;
 b=OEj24Mez4464se3CQldwumLVqo8OrzLGtqusjJFzkX8h0zs0ELukxp0ernInEyzafl
 xzGwW9kqo3nP53QtmmVXZGghJbEQ9p3z+M24p9MFeApLqRUEwQsF/lhht8mZxSQdK4Ip
 kYQ8MRVXSqWq4NTiGF6J1fuwXjH1lkOWHVvCZ/pYmVNO/DfH2eG7Oh7B3SwCZ4aQgNt2
 NGrw14MEuY3uk2+d01zRElEJrmDs7yO8vKJjyvBtHLP2YxW4uaDYazWcom9w0HEe5Neo
 62afssWZl5N6pbQn5cEKGcCDP+zk8wkMtO7OTgmMvTqGtgi+D1j19baYQl8DxBBIhB02
 hAVA==
X-Forwarded-Encrypted: i=1;
 AL+hErERSNmKLiKcrcL6mu426ZzSC/hdGwyC2WZz0SBvxthXq4UQiI6LbiZVD82rNqxeDGSgBz0JFm6kJG0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFnbQaU9WPvavUfLipLXoN5S0OdCZJD3CeO5tJeR8yvNslHFArp
 hT7H6S3uX2EEqj/KRgetzuUvEl5ii4jnTBG6UuIhlTUTPdNdUB1xeO/E
X-Gm-Gg: AZFdTZcwa7zlHbvoyPRafrx4b0tu97eFJRL7kefbQ8OkCoyySfKXL1I43fvz1yOf9zX
 eLoruqXR6l1queiTWgcyJCwY6rTtsOmQJPz94so1+1W1L8xUYk482MAQaUgL20KWF0dvpg9H6PW
 ICIn0QTyNPl+LKWqP2+1lF7KeuiKgCccBMh11QrtysYuogxArZW/0RyTzTAgfke6xRfhBMyLJyy
 czp6hgtfXBrDIjdFaPqxgLJCOAVKDMHKhs1gOc9K9B7B/WUHYjIl+zVxACRQxMtCaWk+CBeo5oK
 9VaZkGUIhvS7MjND3wQQYigf70gP5dEGCM41nHvHu6DdK38ZV80Ov+lzuzRiixKkKTizt6PBOQ0
 p6WOUV1txWSMAZg8NadsCI7NPSZ9fbZF5T1prPRzmZi7dwsF5oloHVeJ5p8KQ48Ie/T1fjCQ1HD
 PPgW9hqSWeij5wMcVMzVe8vYxj3TqO1rNIlfhx1pyMXrpM086sFx9QqIzUPMmjMG8Jd9MeQ4fTw
 r1h5i1DpUNsGnZF0Q/mYeDuDUOF9MHxOKVKb+i4DRncMRxQudq+r+FyoV29bag/vNxeCS4VCKC6
 XlB3U1rxAHFXyf/Hhk8/8XMh/6AazuWhJxj3EqHI9a++aE4dRAzNGkmzH25///Sw7649oy4CC8g
 AU9yADtN1s/qY7Tp99b7+
X-Received: by 2002:a5d:594a:0:b0:4a3:d77e:4659 with SMTP id
 ffacd0b85a97d-4d1e2b0795amr4536410f8f.6.1796425865408; 
 Fri, 04 Dec 2026 15:11:05 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0c9sm7707857f8f.28.2026.12.04.15.11.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 15:11:04 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] drm/msm/gem: defer shared GPU VM teardown until last
 VMA user
Date: Sat,  5 Dec 2026 02:10:57 +0300
Message-ID: <20261204231058.699120-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204231058.699120-1-vlwwwwww@gmail.com>
References: <20261204231058.699120-1-vlwwwwww@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On GPUs without per-process pagetables (a2xx-a5xx), every context shares
priv->gpu->vm.  When a buffer is shared between two processes (for example,
an app and a compositor via dma-buf), closing the handle in one process
calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
down the single shared GPU VMA while the other process is still rendering
with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
faults and display corruption.

Skip the per-handle teardown in msm_gem_close() when ctx->vm is the shared
priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() once
vma_ref drops to zero -- matching how the shared priv->kms->vm is already
handled.  Check has_vma() before waiting on fences or locking priv->gpu->vm
so GPUs with per-process pagetables pay no extra cost.

After waiting unlocked for fences, re-check both vma_ref and fence
signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces()
so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/msm_gem.c | 58 ++++++++++++++++++++++++++++++++++-
 1 file changed, 57 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..aac5926fb 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,21 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	msm_gem_lock(obj);
+	vm_bo = drm_gpuvm_bo_find(vm, obj);
+	drm_gpuvm_bo_put(vm_bo);
+	msm_gem_unlock(obj);
+
+	return !!vm_bo;
+}
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +82,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (!ctx->vm)
 		return;
 
+	/*
+	 * Without per-process pagetables, all contexts share priv->gpu->vm,
+	 * so tearing down the VMA on handle close would break other users of
+	 * an imported/shared buffer.  Leave it to msm_gem_vma_put() once the
+	 * last user is gone.
+	 */
+	if (priv->gpu && ctx->vm == priv->gpu->vm)
+		return;
+
 	/*
 	 * VM_BIND does not depend on implicit teardown of VMAs on handle
 	 * close, but instead on implicit teardown of the VM when the device
@@ -105,6 +127,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
 		return;
 
+	/*
+	 * Without per-process pagetables, every context maps the object in
+	 * the shared global GPU VM, see msm_gem_close().  Drop that mapping,
+	 * and the reference it holds on the object, once the last user is
+	 * gone.  Check has_vma() first so GPUs with per-process pagetables
+	 * don't wait on fences or lock the global GPU VM.
+	 */
+	if (priv->gpu && priv->gpu->vm && has_vma(obj, priv->gpu->vm)) {
+		struct drm_exec exec;
+
+		for (;;) {
+			dma_resv_wait_timeout(obj->resv,
+					      DMA_RESV_USAGE_BOOKKEEP, false,
+					      MAX_SCHEDULE_TIMEOUT);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref))
+				return;
+
+			msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref)) {
+				drm_exec_fini(&exec);
+				return;
+			}
+			if (dma_resv_test_signaled(obj->resv,
+						   DMA_RESV_USAGE_BOOKKEEP)) {
+				put_iova_spaces(obj, priv->gpu->vm, true,
+						"vma_put");
+				drm_exec_fini(&exec);
+				break;
+			}
+			drm_exec_fini(&exec);
+		}
+	}
+
 	if (!priv->kms)
 		return;
 
@@ -112,7 +167,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	struct drm_exec exec;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
-	put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
+	if (!atomic_read(&to_msm_bo(obj)->vma_ref))
+		put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
 	drm_exec_fini(&exec);     /* drop locks */
 #endif
 }
-- 
2.43.0

