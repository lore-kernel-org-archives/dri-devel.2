Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A309D606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PICQIBTp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEEA210EECC;
	Thu, 17 Dec 2026 10:48:00 +0000 (UTC)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D89C6112F1D
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:47:51 +0000 (UTC)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b413f6dda6so12722a91.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797504471; x=1798109271; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZUrEnr08fkUnl9Dmq7HXqgIII7SeRps6+HiYnkfDI5o=;
 b=PICQIBTpx2TrzSSh078/lRXJrLLq0n/Hc4wXm6hAj6RJ7VymBBscrqk8xs2MZWjWFM
 F4nh+B/wIudb9Azspuh63P2a0lAjk2Fkcdt5HgYfCvdeYAEp4TRVBW3VaDIF6Z7C4/Td
 uoQsewgWI/q7ctFoAsebP+5yOOL5TsyjiJ6RVxAXOr9kUvhxyqpV0uaRCaKhEcKnhvPc
 y/tr5Foxbqyv3PWX/Nam5xcaq6Y0YL1Q/1cE0s/fCHS85mMAs1iQMOPfVixLzOy8L2Tw
 X3fJ5EzGUzaiSaQ21wDPlans+4QpLIX4g9jwtd9U2judGf9/1yqnLH85XT1zp4BTytEl
 eRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797504471; x=1798109271;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZUrEnr08fkUnl9Dmq7HXqgIII7SeRps6+HiYnkfDI5o=;
 b=WILRNN0rBH/k0Vd6WvQ5ZH2dfVJtPeSgxEw80VbZZlL0W47skV0BnQHC1TnALRPou4
 VzQh8PPEGfKOgk12iFlfrO4CXAngUtdRte1umEgUelC+A9OjcxQBTLtQk7SjJHpe980l
 pAs98/rLowPUxpdA8/FXZ0ksoDYsSRnq9YJPvhXd6Py4nj1NKdzKQ5G+LDHyvOTNKobL
 xWDhVpu3lBM5l5TB9IdxZs2md+3N9pj7zlynl5TI/nVLBbghZfSqivZLLh3EFLqoBrMO
 gmcSrQ69lomQWRP8Yvlfq+YvMqzMPwI+3kI3B6fP3u1fbPdw4V0CtkyiLBhiWzwPfBwf
 qzjA==
X-Forwarded-Encrypted: i=1;
 AL+hErFrcFeErMM6hi+U3zRtDZYBZiRL33H/Z3mIO+U1TuO+yaZB39ZUmI0HAhDvIC3qD1kePry3x7fYc1w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFOxx2TuuI1W4sW23jDqzvK2gx0KAmnNu1qfv195qaE573fH8QM
 tzUMTeTZ867JCoqnty5y5uFebkdNSoBTWypbxg9fsYM8i2RFhL48C94n
X-Gm-Gg: AZFdTZfJbk/w0hMJBb0+WcUt7o2iRnWWfdtnCZLNrfc/2MoMs6cRCdP504KfFi76E0r
 hERf9wAvQRjZZR6HtM8xQ0IDfX0QbE7Y+oHczBJaS+HYaAqFy4MjvS1jMZMK5dl1BHcJmponxxA
 zTZPmJvOMLtRqC84zzUnBNoyBU0NoOWMH0cKQnMwA4CQ+XOlkK5PmNiNqOSuRwVbJeUClU5FZ08
 rqZeV0pmc/XjmXexHwT+h2diGj9gFDhqvyZzc+4GT0eKiWwQKwVCtWrIbDWZHaRDKG6omB5W7fP
 jP/5rgOkG9Gm5EjEmjhyn5wS+Oye16UA1oAppV/mh6Y4vnNCmc+CuDiOcDtEnvee2Np/t2vEEoL
 N+brih+xNG3rJr7kytNGROgg++W1yubaD6R88pilOrSJb9Pcr14kzijzISSn4GpVc3zatKgYOhK
 VuNIfKdPO3DTkXqQbEdmGbet6s6D38vzOcjFs8zplWIYycZdU1zl7pf+0UFsGhsZrgaLKi1inT/
 mU75oIpBfO3wgR4Q6h15E1deRGU/OhcY6+XZUwlSUcbCYX+29jbEesDUVlelHmKHifSTO7SjExN
 /+VCld0S6SXvNC52WQMPkHbQAggIqxXdmgclGr62xblhGfs=
X-Received: by 2002:a17:90b:590f:b0:3ae:629:ca12 with SMTP id
 98e67ed59e1d1-3b96fe7c6e5mr2020345a91.3.1797504471241; 
 Thu, 17 Dec 2026 02:47:51 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d7715sm15537209a91.3.2026.12.17.02.47.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:47:51 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2 1/2] drm/amdgpu: split eviction fence allocation and
 installation
Date: Thu, 17 Dec 2026 18:47:44 +0800
Message-ID: <20261217104745.583789-2-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217104745.583789-1-wirsbf@gmail.com>
References: <20261217104745.583789-1-wirsbf@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_evf_mgr_rearm() allocates the new eviction fence, publishes it on
evf_mgr, and validates each locked BO inside drm_exec before attaching
the fence. To let the userq restore path check userptr MMU notifier
validity and install the new eviction fence atomically under
adev->notifier_lock without allocating memory or sleeping under that
lock, factor allocation into amdgpu_evf_mgr_alloc_fence() and fence
publication/attachment into amdgpu_evf_mgr_install_fence().

Also annotate accesses to evf_mgr->shutdown with WRITE_ONCE()/READ_ONCE()
since shutdown runs without holding uq_mgr->userq_mutex. Keep
amdgpu_evf_mgr_rearm() working for existing callers until userq restore
switches over in the next patch.

Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 .../drm/amd/amdgpu/amdgpu_eviction_fence.c    | 73 ++++++++++++++++---
 .../drm/amd/amdgpu/amdgpu_eviction_fence.h    |  5 ++
 2 files changed, 69 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
index f8652fd..3e891a6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
@@ -90,7 +90,7 @@ amdgpu_eviction_fence_suspend_worker(struct work_struct *work)
 	dma_fence_end_signalling(cookie);
 	dma_fence_put(ev_fence);
 
-	if (!evf_mgr->shutdown)
+	if (!READ_ONCE(evf_mgr->shutdown))
 		schedule_delayed_work(&uq_mgr->resume_work, 0);
 
 	mutex_unlock(&uq_mgr->userq_mutex);
@@ -119,16 +119,24 @@ int amdgpu_evf_mgr_attach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
 	return ret;
 }
 
-int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
-			 struct drm_exec *exec)
+/**
+ * amdgpu_evf_mgr_alloc_fence - allocate and initialize a new eviction fence
+ * @evf_mgr: eviction fence manager
+ *
+ * Allocates and initializes an eviction fence without publishing it on
+ * @evf_mgr. Callers that do not hand the returned fence to
+ * amdgpu_evf_mgr_install_fence() must drop it via dma_fence_put().
+ *
+ * Return: pointer to the allocated eviction fence, or NULL on failure.
+ */
+struct amdgpu_eviction_fence *
+amdgpu_evf_mgr_alloc_fence(struct amdgpu_eviction_fence_mgr *evf_mgr)
 {
 	struct amdgpu_eviction_fence *ev_fence;
-	struct drm_gem_object *obj;
 
-	/* Create and initialize a new eviction fence */
 	ev_fence = kzalloc_obj(*ev_fence);
 	if (!ev_fence)
-		return -ENOMEM;
+		return NULL;
 
 	ev_fence->evf_mgr = evf_mgr;
 	get_task_comm(ev_fence->timeline_name, current);
@@ -137,9 +145,56 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
 			 &ev_fence->lock, evf_mgr->ev_fence_ctx,
 			 atomic_inc_return(&evf_mgr->ev_fence_seq));
 
+	return ev_fence;
+}
+
+/**
+ * amdgpu_evf_mgr_install_fence - publish and attach a preallocated fence
+ * @evf_mgr: eviction fence manager
+ * @exec: drm execution context holding all target BO reservation locks
+ * @ev_fence: preallocated eviction fence from amdgpu_evf_mgr_alloc_fence()
+ *
+ * Replaces @evf_mgr->ev_fence and attaches @ev_fence as a BOOKKEEP fence to
+ * every object locked in @exec. Callers must reserve one fence slot on each
+ * locked object before calling this function, so installation never allocates
+ * memory or sleeps and may be called while holding locks such as
+ * adev->notifier_lock.
+ */
+void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
+				  struct drm_exec *exec,
+				  struct amdgpu_eviction_fence *ev_fence)
+{
+	struct drm_gem_object *obj;
+	struct dma_fence *old;
+
+	old = rcu_dereference_protected(evf_mgr->ev_fence, true);
+	rcu_assign_pointer(evf_mgr->ev_fence, &ev_fence->base);
+	dma_fence_put(old);
+
+	drm_exec_for_each_locked_object(exec, obj)
+		dma_resv_add_fence(obj->resv, &ev_fence->base,
+				   DMA_RESV_USAGE_BOOKKEEP);
+}
+
+int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
+			 struct drm_exec *exec)
+{
+	struct amdgpu_eviction_fence *ev_fence;
+	struct drm_gem_object *obj;
+
+	/* Create and initialize a new eviction fence */
+	ev_fence = amdgpu_evf_mgr_alloc_fence(evf_mgr);
+	if (!ev_fence)
+		return -ENOMEM;
+
 	/* Remember it for newly added BOs */
-	dma_fence_put(evf_mgr->ev_fence);
-	evf_mgr->ev_fence = &ev_fence->base;
+	{
+		struct dma_fence *old =
+			rcu_dereference_protected(evf_mgr->ev_fence, true);
+
+		rcu_assign_pointer(evf_mgr->ev_fence, &ev_fence->base);
+		dma_fence_put(old);
+	}
 
 	/* And add it to all existing BOs */
 	drm_exec_for_each_locked_object(exec, obj) {
@@ -171,7 +226,7 @@ void amdgpu_evf_mgr_init(struct amdgpu_eviction_fence_mgr *evf_mgr)
 
 void amdgpu_evf_mgr_shutdown(struct amdgpu_eviction_fence_mgr *evf_mgr)
 {
-	evf_mgr->shutdown = true;
+	WRITE_ONCE(evf_mgr->shutdown, true);
 	/* Make sure that the shutdown is visible to the suspend work */
 	flush_work(&evf_mgr->suspend_work);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
index 2a750ad..5828da2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
@@ -58,6 +58,11 @@ amdgpu_evf_mgr_get_fence(struct amdgpu_eviction_fence_mgr *evf_mgr)
 	return ev_fence;
 }
 
+struct amdgpu_eviction_fence *
+amdgpu_evf_mgr_alloc_fence(struct amdgpu_eviction_fence_mgr *evf_mgr);
+void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
+				  struct drm_exec *exec,
+				  struct amdgpu_eviction_fence *ev_fence);
 int amdgpu_evf_mgr_attach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
 				struct amdgpu_bo *bo);
 int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
-- 
2.56.1

