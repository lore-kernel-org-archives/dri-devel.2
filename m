Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9548C606A68A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WG6B3xg0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 069F110E54A;
	Thu, 24 Dec 2026 01:36:05 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4EA310E54A
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798076158;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5kklgHPVDSUd8dEbDz10DuCfCyAvHG4fPjZl95VBhwo=;
 b=WG6B3xg0y3unB7mwghbYJ0hVU5Ixw1NZQ6C76REDNp7GdXcanMxS/+b6JXsPKvcz7gfazE
 YfJ58daOiAz5P6nC1V3gCbLiajE6mht2bGxeuhHx+qXd9l80t60jOG9ajDG0tUdB0hLEFc
 Yx0Kvsv0CSBcsdAhXl5vcSnzLsDp6mk=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-362-eZ3ntYVsP3CZts1j-MRBlA-1; Thu, 24 Dec 2026 01:35:43 +0000
X-MC-Unique: eZ3ntYVsP3CZts1j-MRBlA-1
X-Mimecast-MFC-AGG-ID: eZ3ntYVsP3CZts1j-MRBlA_1798076142
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bb69d84053so22426355e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:35:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798076142; x=1798680942;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5kklgHPVDSUd8dEbDz10DuCfCyAvHG4fPjZl95VBhwo=;
 b=xoDUS1yKDo/reXalOvhJXyTw2LregCEsoVswp1GqryO3My0MuKvAuci8r5vFCycuY5
 qVy6ZiZxZjF1AosPaIy37L66b8wnzALv0d3N0VgWzy4X9jOaRJ1LA5SXCQAq3my1NR8Q
 YOmHbultTnfpW5WJGRnYZ4xG9q4W/+pwluboN2Cuq6yOrfwVxBEHYSXg+Mw1GFuOneSk
 CppEstlzHCZhspYXitCmLG1yceecISo9jRPKj29FSt21tNPv2vfPXgUbN4WOJ2YGcI1p
 KWIbUlCb7xZKOLNVAtdZNdOCb7jsRIy7x0sRz4aApMYDRWco7SkGmV+MCL7UjXJdbMVI
 fXEg==
X-Gm-Message-State: AB4q+uEetXmnVrQTeIxc9mUOaL3oWT6huSEamyzKgbANbujFxMBZKKaE
 WdB2ciOsRxGJAUoza4HY2imrJwL18wcBLAqwfJnMs2Mbv+86hlZZCfUAMc19dQxF7EVaJ3P7D2s
 5f0Zls/fyk2pDtcS/EpnhFnO6sR9vngI3xQQI1N0gxBDMa977IgNBo+Zm+AMJTnxpmye663kl4O
 5Ii1BtD3ng6y+uz5MrT+qlToS0+08ViMXqKn7W1doC04laNDF5RPhW4oA=
X-Gm-Gg: AZFdTZcjNGdtkyiEUwD+03mjQqMuLA3o4oE61RJIj23iGxCKFpjb0Fx8eutL1IH1rmL
 jXjCoxvhteFyzgLQKTXA3rCABeVIcf34ZKNd3IiJxTQIwpolaDlJcwPKeSMDnAKZk/tSBPiDXfn
 mezyJvdcFVYUo1h+3hfFMbmJR1gQAh+/SML4Wffv6b7lX7a3KWFhHeJo1Iz+c6W7qWwmOSeAGM9
 OR9eXolgPQnS2IR0R06XjCABnvM5SrudMRyqtOAGZZW29ji/QOpvN0zP8Bex0mqJdxyZsVqrA0B
 0sYC+tIfR4sONVAmQBueAcOn7mqTWg9pVmXcC1qEBZ2hKZEaCXjjwJjr42OGZkafOF3J12HNlQS
 mwITTGDOExTyc3mMkdCCo5gt6cfuSs/4Htn8+ZAMn37JQr1y4n/lfB1EHvxB5pQWglP6WljUOst
 9ttJxivVIhqymgMUwXmhFS0J9YqUHsEiO3fCjfgCNff2RliVdv5nmBC7Z8jyuMxi3GBb6i5fnvy
 OCS
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id
 5b1f17b1804b1-4bdcf8dc9a2mr121792245e9.32.1798076141765; 
 Wed, 23 Dec 2026 17:35:41 -0800 (PST)
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id
 5b1f17b1804b1-4bdcf8dc9a2mr121792025e9.32.1798076141469; 
 Wed, 23 Dec 2026 17:35:41 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb
 ([2a02:830a:b201:7a00:f3a2:3756:f33a:f586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda363559csm277797315e9.0.2026.12.23.17.35.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 17:35:41 -0800 (PST)
From: Dorinda Bassey <dbassey@redhat.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org, slp@redhat.com,
 mripard@kernel.org, echanude@redhat.com, aesteve@redhat.com,
 Dorinda Bassey <dbassey@redhat.com>
Subject: [PATCH v3 2/3] drm/virtio: Hold reservation lock in vram_mmap
Date: Thu, 24 Dec 2026 02:31:53 +0100
Message-ID: <20261224013529.3536069-2-dbassey@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224013529.3536069-1-dbassey@redhat.com>
References: <20261224013529.3536069-1-dbassey@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Bm65PYlAeXAHUcL-WyxjmfkwM3-UHbvGF-dcCehRNJg_1798076142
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virtio_gpu_vram_mmap() calls virtio_gpu_vram_map_deferred()
and io_remap_pfn_range() using vram->vram_node without holding
the reservation lock. Any concurrent operation that modifies
vram_node can race, causing stale BAR mappings.

Hold dma_resv_lock_interruptible around deferred map and io_remap
sequence to serialize against concurrent vram_node modifications.
Lock ordering is now safe: mmap_lock -> dma_resv_lock is the
standard DRM convention.

Signed-off-by: Dorinda Bassey <dbassey@redhat.com>
---
 drivers/gpu/drm/virtio/virtgpu_vram.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 20bba087e8f5..8b9674eac027 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -45,14 +45,20 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object *obj,
 	if (!(bo->blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
 		return -EINVAL;
 
+	ret = dma_resv_lock_interruptible(obj->resv, NULL);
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

