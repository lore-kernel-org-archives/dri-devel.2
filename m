Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C339606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=epgl87iz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 735DF10E1DA;
	Mon, 21 Dec 2026 15:03:10 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 236DD10E1DA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797865383;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=SQY5COGVC2bgISzyre4gWC3ljOT3SGavVmkjEvxrWSo=;
 b=epgl87iziypSIx5Y/ivajdqJZqhMz/I3QXe+QfH8rh61xAknTQsu2Iyl+1vOSPwpe4VRgu
 YwhqQlzCPEYmnY0P+d+cOnwynsYPt5nJwkbo3e6GUWO0ESQ0lmI0mrxV6oM0SWjutxtxzI
 W+ph8wzHZs59nk6NC2K8bMcVTkoid14=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-322-yilkPL7wNZGlmuF6Vhqx3Q-1; Mon, 21 Dec 2026 15:03:01 +0000
X-MC-Unique: yilkPL7wNZGlmuF6Vhqx3Q-1
X-Mimecast-MFC-AGG-ID: yilkPL7wNZGlmuF6Vhqx3Q_1797865380
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4ec819f6442so2426391f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:03:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797865380; x=1798470180;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SQY5COGVC2bgISzyre4gWC3ljOT3SGavVmkjEvxrWSo=;
 b=iSOi5TP3OiWFn6nH+NvxZEHRLBpCHlogIy7RV6hC2Rm/g4ygY7E2T5xSQ1pstfDQkc
 XN+Xrpqe99141inbNBXnpWl/ynRMBdcSDjGWRt4uwFP13cYquLB7DB7kIrCVFEziR2ZF
 N8s2DMBLeMMD/JvcjIeHJyrxZZIeW8DeuIffwocKXf7MqvjRJBc1Ut6Pgz8GOyBECEqW
 uWOt4oe+5EAWOQL/zDc14LrNqbaWxSkmJ1j0WYFgFYLfYkummdj9pnZIR8krZDGy0z9X
 iNz3mkyJYYs7DP0dpFVr9PiwjANi9V6vM8TfuLP8LQXwQgTpjTtcVkQSXEcurEVwDQ4R
 h3lQ==
X-Gm-Message-State: AB4q+uE1P8tlNFYzyvpINqStO5fdXlmo9RsWJ/+QnO0fXgJk2pkiTvpW
 DYleSalJrqKKkYK+PYy4D09COV6eBNRTHq1fLW87DyCFhiqXemdPWCqtbeJUy28gM1gM9Nn2UCB
 OSrlNT4yo52OOsR3iaU+6esyLTPtzaN7o7MBARz1Y3ExKuHJ15F1s4cnLFW6ZR2QAJef+vJ9LdF
 sXMMToSuOH8QjZg35Kk5x+tIP/Sy8s7gBtpTE9fIcRrpYuAKdJDKlWT6M=
X-Gm-Gg: AZFdTZcPHtF4RCfNLlShZ4UpZFtbEGrJV3ob0SwdaUzIgrYxvICUPY33iXqoWXiY0fG
 2pAqOf1sANNxjrvwBkPpCQuvWaRRWtbj0Ql677Ypssv4xWNctuwFEUXSI5R7/CZdYyN0IIDd8i/
 HkZ8Y+k1mqhpA8clNrHo9b8QdNEuu+5C8LM6q9++fS0hSP1wEciEgqVwGL04ZL8KQ8PXhZGi4GC
 GVDI+YfGxkNR8tMHK9zpoRmdcSJ/IHn8KqX87Tzmvr8ma7i6iFhsj8lo452RjVh/7XRtqY5ZhKH
 hArsbQlzXw3S5p3BwAytFf++uaMa10ccsUlZexH9N+omY/P8TBDGvGuHlNqzc2iMUBODldeJZIx
 Xu+CsmUZwqkyTlKeHKf5uW8zcrtE7t9wG0os2nkHu4fxYbzkNJc5G1CvdZbamPszPwFUDijYjCR
 CZ8kR4ZYpAXbveQMoVbz66v78lTZ2YRUrYw9RdYiJHlDpeXADkyksgqSbfgW3ZK61Bly9Y08xP
X-Received: by 2002:a05:6000:310d:b0:4ed:e0f1:11e7 with SMTP id
 ffacd0b85a97d-4eee300eef0mr11796687f8f.19.1797865380158; 
 Mon, 21 Dec 2026 07:03:00 -0800 (PST)
X-Received: by 2002:a05:6000:310d:b0:4ed:e0f1:11e7 with SMTP id
 ffacd0b85a97d-4eee300eef0mr11796618f8f.19.1797865379705; 
 Mon, 21 Dec 2026 07:02:59 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb ([212.20.115.140])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f461f8sm19217104f8f.13.2026.12.21.07.02.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 07:02:59 -0800 (PST)
From: Dorinda Bassey <dbassey@redhat.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org, slp@redhat.com,
 mripard@kernel.org, echanude@redhat.com, aesteve@redhat.com,
 Dorinda Bassey <dbassey@redhat.com>
Subject: [PATCH 1/2] drm/virtio: Hold reservation lock in vram_mmap
Date: Mon, 21 Dec 2026 16:02:29 +0100
Message-ID: <20261221150245.3362462-1-dbassey@redhat.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ikpewPw-zfaFCnuposD1ommA1_UQ4N8MTMsSuhStlSg_1797865380
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virtio_gpu_vram_mmap() calls virtio_gpu_vram_map_deferred()
and io_remap_pfn_range() using vram->vram_node without holding
the reservation lock. Any concurrent operation that modifies
vram_node can race, causing stale BAR mappings.

Hold dma_resv_lock around the deferred map and io_remap
sequence to serialize against concurrent vram_node modifications.
Lock ordering is now safe: mmap_lock -> dma_resv_lock is the
standard DRM convention.

Signed-off-by: Dorinda Bassey <dbassey@redhat.com>
---
 drivers/gpu/drm/virtio/virtgpu_vram.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 01241ce4d07c..3067c7ea5b68 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -45,14 +45,20 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object *obj,
 	if (!(bo->blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
 		return -EINVAL;
 
+	ret = dma_resv_lock(obj->resv, NULL);
+	if (ret)
+		return ret;
+
 	virtio_gpu_vram_map_deferred(vram);
 
 	if (vram->map_state == STATE_INITIALIZING)
 		virtio_gpu_notify(vgdev);
 
 	wait_event(vgdev->resp_wq, vram->map_state != STATE_INITIALIZING);
-	if (vram->map_state != STATE_OK)
+	if (vram->map_state != STATE_OK) {
+		dma_resv_unlock(obj->resv);
 		return -EINVAL;
+	}
 
 	vma->vm_pgoff -= drm_vma_node_start(&obj->vma_node);
 	vm_flags_set(vma, VM_MIXEDMAP | VM_DONTEXPAND);
@@ -65,15 +71,21 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object *obj,
 	else if (vram->map_info == VIRTIO_GPU_MAP_CACHE_UNCACHED)
 		vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);
 
-	if (check_add_overflow(vma->vm_pgoff << PAGE_SHIFT, vm_size, &vm_end))
+	if (check_add_overflow(vma->vm_pgoff << PAGE_SHIFT, vm_size, &vm_end)) {
+		dma_resv_unlock(obj->resv);
 		return -EINVAL;
+	}
 
-	if (vm_end > vram->vram_node.size)
+	if (vm_end > vram->vram_node.size) {
+		dma_resv_unlock(obj->resv);
 		return -EINVAL;
+	}
 
 	ret = io_remap_pfn_range(vma, vma->vm_start,
 				 (vram->vram_node.start >> PAGE_SHIFT) + vma->vm_pgoff,
 				 vm_size, vma->vm_page_prot);
+
+	dma_resv_unlock(obj->resv);
 	return ret;
 }
 
-- 
2.55.0

