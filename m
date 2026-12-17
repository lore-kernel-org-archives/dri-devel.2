Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD5A606A33F
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvgTWU7l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 448D7112E93;
	Thu, 17 Dec 2026 09:34:26 +0000 (UTC)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6367112E86
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:34:19 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so388332b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797500059; x=1798104859; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nPbDs+PeovfQaWJQbvzdM4hf4NDWDKDyC6+PBI1vimM=;
 b=zvgTWU7l8ea2gOMy5rc7g7kj/GKeSuZRrtaU2+nRh0Aa81bWXWUwmmiVa3sB9J7APP
 +VXIiFQmZAtgNgYjFhYeMUIoBfnqpcRSfEbSxVYoKKyzBPRnCsE31XRygEB8ByuNqFek
 y22bLY5BI5HHCmDoeqfscMxXK2oDpH7a9CRaioV3kDk0P2IKkqVptswQAZNL1gLatvbY
 nDyXIU1Bb9+1ASLS8Aw/X5hMhnZWbWox4wVKLreWPEsSpePpzE/0SLRyfhq+U52WhsbO
 WCSiju44T/JZ+6TmoR4IuyQh42PZpwE6DXZSpqJnPq9ZIg4U49yFNkTRPr3RYDNlPiU4
 UI4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797500059; x=1798104859;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nPbDs+PeovfQaWJQbvzdM4hf4NDWDKDyC6+PBI1vimM=;
 b=lDT6MzwANMZuPJdGhS8jT2RZBzZpG8xsnzWeQMEA70Dj5bGiGCdAqV50IHDHKNgaan
 dhPkj2bdcXDpvJ2AiPXOEiM+VFLECm9XmXfNkWPVotIacnw0aiPwOyQVhTKmxQwsDHmM
 dfWJ2h9dsD+5sqjSvzQ18viwgmYSM5tYk5gHyn4wqrhyCcoO7UUClJ9zULgMMPDfbFB0
 gJT0Heaf5fo+MTSzZhqafQaTu7rX/QYq8dn0dzB6mym24KEDf55tp2BV54p+1e5M+av+
 MNADiAddB5OVjNYlfEfSy2QEBEHW4pm5C4jm+Py8XZXiFNKhTFPLaJCSnpdikkCaJ6xX
 SjlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHAzwn+cWWOFCMa1QZGBZuUabVNHKUhEwRc9LpmMfDGWGWkjWj+V4WmueVM7KN+jpEO1WJ6abyDsBs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHUjUxr8mGfPy6uSGH6Sil6pRAN7cbh0QluOF+jpAx8LhMrrQQ
 xqOJd1lCWERqVPZcrbBnIfofQ+9oloUP9V6kyHkyiqZl1yZhHm8z9EPw
X-Gm-Gg: AZFdTZfIr1j3PMuah7+sNFbkcDk1149LxdmP0qDwOdnrAzkd0pUjhpP+Ya4ca+hqi+C
 Ep7fvf4VnuauZrUOsPYZEBV94FygVlgmwuVqQkTqpGwa3+put/TP+L2Z3osfBMDZQhaLoTjbdx9
 2IB7N7ltKrm3KBu5eIiXWDxprWVMZoQasYJOvv/3dFxC7WONdKgqCx7VgW/lw9+PNfI+Y2n2OCM
 w51fSpNFFDfvfXiDZOK86KNIMNoAwRtk8G7nT7dFSImDYTROscnXHBoxRhyTwtNPMqtUsQtCfkF
 fAgdV2LhQ8X41Xd83OExcDBtanhh5CkinAspGbKFyxWJ+ZSvtVDVVzFJlJn0z6SD7W9a5h/QkDc
 MTTTCN5dsCf2lBq+klPeyIKO731xQUQ5k84jj392b4bKXXXr4IcL8TZQSlhWRAjOvjpTSiEC7sx
 N4dEMUSj38b0RfzetxouedIgn/VmG5wF3pWJzWLY+yOVQCgPlWgLYzRPPSYbCvz729c2HqJh2uW
 ax7OEQMmHiKi4Xi0s+1z3YTKSAeOT9I1m0zC//0I1ldxB8Oq8+f2RkTPMgJzIl9aRG0bjAykGKC
 Sec8Pm1tzVwvZ6QTRgybndAhvCGWIb1j5XHrVSZLC/J29VhiFx3GvUlHQOTOEcVHqPGQehfrY86
 nC5XzMigDzU8lAyLUTGaHP5YsuvH2bKAtNBLJc29urIz7n5w=
X-Received: by 2002:a05:6a00:1d9d:b0:8e1:9359:d4b5 with SMTP id
 d2e1a72fcca58-8f21279d16emr950363b3a.32.1797500058979; 
 Thu, 17 Dec 2026 01:34:18 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:34:18 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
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
 Deborah Brouwer <deborah.brouwer@collabora.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev
Subject: [PATCH v2 2/3] rust: scatterlist: add DMA ownership synchronization
Date: Thu, 17 Dec 2026 17:33:06 +0800
Message-ID: <20261217-batch4-work-v2-2-f1f3d101d82d@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
References: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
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
 rust/kernel/scatterlist.rs | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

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
index 3a5250f85000..f62c5b2cfa3c 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -152,6 +152,41 @@ fn as_raw(&self) -> *mut bindings::sg_table {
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
+    #[inline]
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
+    #[inline]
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

