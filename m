Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A568606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NziB7/EA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C53710E9B1;
	Thu, 17 Dec 2026 07:52:20 +0000 (UTC)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B63210E9B1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:52:14 +0000 (UTC)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so252591b3a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797493934; x=1798098734; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ke6PwZKPriGKTAc56qkNZdpzZ3OB2WZE0AhOlodI+d4=;
 b=NziB7/EAvVl9SWM+9NDbTCkNsmZVQQ8B64ERFIq0ukezQJIIfsoJwZb4+ATyYPhHtv
 a0TUuWXjDddf3kqELDzro9eAeonbpPm3k4SyqeVn5hgEwWlmRns/V+uw2o2stlU+Nd+Z
 Pwaxeg5ubHWO5sJIaJkmExGdVPmv8nZT2dkn3GSZPhGds3C5qo70YbZwdEYTp5eSGrjH
 jlkKb32PC4t7pS1b/brRzi4mJosMNCUhaq6dIC7IwhNlSdnOPeWDo6pq43NSyCU35AkZ
 CkynJAhCrujVSOAnQmnc/0JqvmmCkbv3HQv+vG4D7dmbWdyBf/rQuLnBgErthcSbKEbd
 tOHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797493934; x=1798098734;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ke6PwZKPriGKTAc56qkNZdpzZ3OB2WZE0AhOlodI+d4=;
 b=cJPIOAW9bvMROkw2fjrjihe9v+vTqFWU97CxefQSRL7kt7nstu4XvbyAA3UWdEYr7F
 RuNGrIZOf6qZcbOaHAD/smVsw6U0FUPAj7abpbylEt/g3CRHKSPQaiQIoEMmiOwlMNFI
 Abj35Hc5uoN00tUC5mGheCglcDjKcHZGtWKDaBaIPednVFVxC5gkF+3y/e/P3nWdoweh
 ckyfbjzl7LtNklC71kRD+jBnP7N49YErRvLdo0zkPL32gYVThtShXCqM6flbICBllNhz
 1BnUtyFI+6gxY82MgfisujYzFAKe/C9Zdr6bGfjryGy48IIXX5bHxhQeO90iRDVxxmpT
 eaxA==
X-Gm-Message-State: AB4q+uHJEVLiS9X6KaaGVGjCZDFn/DLPUAaBkxJRlNvHe+1FdsJ44gio
 0+bgTDWQSdpFY9V6BOQNkX72MxiXw6RslkY1oW8VLesGVJLvhqmndqS3
X-Gm-Gg: AZFdTZemqBxbxvIfXdDeznKJ/6jltNeTsnZxPlTu1gZ3st7Oq0jkiDxdvlHboLj15/5
 mfLW78DUkJpHOEVlwCC+iYb8aaSxx9w3PbNPQdf0FDAbafGboBYzTN+fNWYM9QDGceChpzkuqGJ
 vw3BXzkg1UOLkAw2L1IylK88+wmeQF2MMFjxg0bRdzbMQRA9ZwrBGP7a4minkmqJOU/0wznieYA
 XVbPV2MAVQj9oqhSpMS1N0VELDOfr4XnIqKdoJaadmjDvocGWz4Mzq55e+TcEyo2ApVmjhGnsfw
 9fnjmOWFW5lp16t71S3hm9JHhofpxSteFsrFBHpg8qMrrEeI3q2UTywbtUlZgOpLPOUvo08LZ81
 S8a6TYc7AQMracEeWJ8tCOnNdLIHqeBLamHMMwAqBrege8+fJYZQCUID+X9BjhjvMMmZ5pl4zNt
 UzaqSnaih3M0PpjxsTWqIVlQIJEkhnk9EcV2LwgvJiBOwSc1TCoo8kzaVzIRilqx24N/J0y5W/J
 aDEIv1xRZbJp8egqRzX5GlJvijU6uxUFagJy0EYUos3xpxDLtEVhXsOyYzH6YuRNnOKrDVgz82w
 r3JG5+xyPNPwAp89hJagobplIwc+44t/DGPggLrSyBvjt/NXGYjqv+tklYvNbgHpTobrobRbUmr
 c2Ibvq1/gip++nloPJZ3xniJhY51e8ziWHdPNUiEyxV1MjBY=
X-Received: by 2002:a05:6a00:2342:b0:8e7:3a0:a7ff with SMTP id
 d2e1a72fcca58-8f2120c5c31mr817017b3a.35.1797493933524; 
 Wed, 16 Dec 2026 23:52:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.52.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:52:13 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abdiel Janulgue <abdiel.janulgue@gmail.com>,
 Robin Murphy <robin.murphy@arm.com>,
 Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev
Subject: [PATCH 2/3] rust: scatterlist: add DMA ownership synchronization
Date: Thu, 17 Dec 2026 15:51:28 +0800
Message-ID: <20261217-batch4-work-v1-2-03b589fbc5e2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
References: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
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

Add unsafe wrappers for dma_sync_sgtable_for_cpu() and
dma_sync_sgtable_for_device(). A borrowed SGTable does not retain the
mapping device or direction, so callers must establish the mapping and
ownership requirements.

Use the DMA API through C helpers so that configuration handling and DMA
debugging remain in the common DMA implementation.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 rust/helpers/dma.c         | 14 ++++++++++++++
 rust/kernel/scatterlist.rs | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/rust/helpers/dma.c b/rust/helpers/dma.c
index ff8f24dae9df..a574fa6fd6a8 100644
--- a/rust/helpers/dma.c
+++ b/rust/helpers/dma.c
@@ -54,3 +54,17 @@ __rust_helper unsigned int rust_helper_dma_get_max_seg_size(struct device *dev)
 {
 	return dma_get_max_seg_size(dev);
 }
+
+__rust_helper void rust_helper_dma_sync_sgtable_for_cpu(struct device *dev,
+							struct sg_table *sgt,
+							enum dma_data_direction dir)
+{
+	dma_sync_sgtable_for_cpu(dev, sgt, dir);
+}
+
+__rust_helper void rust_helper_dma_sync_sgtable_for_device(struct device *dev,
+							   struct sg_table *sgt,
+							   enum dma_data_direction dir)
+{
+	dma_sync_sgtable_for_device(dev, sgt, dir);
+}
diff --git a/rust/kernel/scatterlist.rs b/rust/kernel/scatterlist.rs
index 3a5250f85000..a95ebc75640c 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -152,6 +152,39 @@ fn as_raw(&self) -> *mut bindings::sg_table {
         self.inner.0.get()
     }
 
+    /// Synchronizes the DMA-mapped buffer for CPU access.
+    ///
+    /// Before the device accesses the buffer again, call [`Self::sync_for_device`].
+    ///
+    /// # Safety
+    ///
+    /// The table must have a live DMA mapping for `dev`, with the same direction `dir`.
+    /// `dir` must not be [`dma::DataDirection::None`].
+    /// The device must have finished accessing the buffer, and the caller must ensure that
+    /// neither the device nor other CPU users access it during the ownership transfer.
+    pub unsafe fn sync_for_cpu(&self, dev: &Device<Bound>, dir: dma::DataDirection) {
+        // SAFETY: The caller guarantees that the mapping, device, direction and access
+        // ownership satisfy the requirements of `dma_sync_sgtable_for_cpu()`.
+        unsafe { bindings::dma_sync_sgtable_for_cpu(dev.as_raw(), self.as_raw(), dir.into()) };
+    }
+
+    /// Synchronizes the DMA-mapped buffer for device access.
+    ///
+    /// Call this after CPU access and before the device accesses the buffer. Before accessing
+    /// the buffer from the CPU again, call [`Self::sync_for_cpu`] or unmap it.
+    ///
+    /// # Safety
+    ///
+    /// The table must have a live DMA mapping for `dev`, with the same direction `dir`.
+    /// `dir` must not be [`dma::DataDirection::None`].
+    /// All CPU accesses to the buffer must have finished, and the caller must ensure that
+    /// neither the device nor other CPU users access it during the ownership transfer.
+    pub unsafe fn sync_for_device(&self, dev: &Device<Bound>, dir: dma::DataDirection) {
+        // SAFETY: The caller guarantees that the mapping, device, direction and access
+        // ownership satisfy the requirements of `dma_sync_sgtable_for_device()`.
+        unsafe { bindings::dma_sync_sgtable_for_device(dev.as_raw(), self.as_raw(), dir.into()) };
+    }
+
     /// Returns an [`SGTableIter`] bound to the lifetime of `self`.
     pub fn iter(&self) -> SGTableIter<'_> {
         // SAFETY: `self.as_raw()` is a valid pointer to a `struct sg_table`.

-- 
2.43.0

