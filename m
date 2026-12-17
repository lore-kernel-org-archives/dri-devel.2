Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D058F606A33C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8jaWjIt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A3B7112B19;
	Thu, 17 Dec 2026 07:52:38 +0000 (UTC)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52D01112B19
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:52:32 +0000 (UTC)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so302572b3a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797493952; x=1798098752; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
 b=c8jaWjItxJweifw2PwxrmzJ4rZxBMA2npVZiiRR5ChnOnhvL4/TXp7D3rgQywg9eze
 77fo/gYsTShDI7iJvGZgCCSgWhtmef74U96bgJmF7hLNMwKUVT/JnYXGGAchL0BFgDH/
 PGbwX8LvRbWjkOTC9a4zxTjdPttLhFS2PlSGphv/tRGpq01hraZB/rKuhuz9J7TfGW2P
 4nI5GQVw22qVR/TgOpq95DlT8ikwoodZt/BL8cm6rE0/HBqkvQkIYsRCRdIU7kO/ID5M
 ObacWtPRExf7F2QGxK0IOClu1+czxZU8dcbLoDoh7fHqQJVblg7ifh117e7pKLWr2EuZ
 yliA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797493952; x=1798098752;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
 b=nGOhajrkOUJnZ2Q5VlVU3P9fJ9eNhPgJ3w4vmJ22/Aujltwf7mkcINkyoAnOdc6qpH
 Cez4D6y3hpviVdaTIX0DPzsAwCQjmcVvl8s0pUNiD2CJBb44kMf6M6/rMLWoO6r/Jgjq
 RgGmWDqcgMZ2AzR6VZLwVDL1eKezYi4CXrcbTI5cvuYH034FMA8Wb8BcrTFOxS961mDK
 dtoIeWh2mnAgGe2iWQboPS0QZPlHU9etlmsrALvMhTq1Q8Vh1+V1/ILBGeVZu1HrItDP
 Yk8/F9V1t+xeGqo7Qk1BsbfbchIRiqHpycg2HBs+ZK9j5mCwzcM1l3j1WJpzopB0itNP
 /0LQ==
X-Gm-Message-State: AB4q+uG8VGZydaOLmCcZpAC1fQWFqg2c8lxVHipDBxRxMisFqelRAKyL
 NeK6JbZ3RyjU3OicfvE4Fk26zmloNHpS900Bi0slfL+4bYH8sDGNMicn
X-Gm-Gg: AZFdTZds9Iv46yUp4a3BxbLDIIGlG4w3cALxRUj/+/5Sj/UD6vfFNUrOW6neqpPINXL
 14rhmto+aa/CYrWUyV2iUx1kHV9TJqPI5l6ooC2AF6385Gv9Bj/PQRMxEdWhf4/42CXlV2nALJv
 18PIVZFBcq0uJXFfXelNiz0NNM9t1dShBGtBcqELR4S/XNs5aYZNCkvaN5StQAMmhHXA5NyDHqr
 8rmFlNPUsrZ2wFhYv3aO12Wc8huYtKPFmwt/9qdZ9aADGujqwW2aoY88uf4ub7rxqMBNpITVDTr
 Tl4WnaH8fB8HJhvETqvvDx5s11r8ZglWztXL3v1jdj7VOzg7n7AiDm4mKu6yESrd81wfo/uRZRB
 16kErt7/lkur6yxMoGaPc5KntAYif1cmO056COQ7AOU1waWlNVasySbBvD+10UeWF45AWKVvBJ3
 P3EkeNVfXaiCmatcXZHu53odfFg1IkzG5ZAkkiOxiOdjqAJmXU6HZ0uiPOL/haKc3NJXhIWLzMg
 bdQRDzwW9QW9b8UyVyvHtTIyhgWywGTn+okkgD+v1Mr73QBSmb5lx2XCpYSjGtmzLLgx0rNgffW
 y0qkZDAb4v2eCuvl6EBHM2xWHgj85kWbGA8jm9g7u29je3xUG32YuCuru9+2Bte6h8+DDAgOE7m
 slTeTWmtA2zXQmBhlzF436CLbxbcZ3wPfViX97YsMXha110g=
X-Received: by 2002:a05:6a00:1798:b0:8ef:5962:8c4d with SMTP id
 d2e1a72fcca58-8f211bdfb0amr774231b3a.38.1797493951733; 
 Wed, 16 Dec 2026 23:52:31 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.52.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:52:31 -0800 (PST)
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
 driver-core@lists.linux.dev, stable@vger.kernel.org
Subject: [PATCH 3/3] drm/tyr: synchronize firmware sections for device after
 loading
Date: Thu, 17 Dec 2026 15:51:29 +0800
Message-ID: <20261217-batch4-work-v1-3-03b589fbc5e2@gmail.com>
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

Firmware BOs are DMA-mapped when they are inserted into the MCU VM, before
the section bytes are written through the CPU mapping. Return ownership
to the CPU before those writes and synchronize the completed section for
the device before the MCU can fetch it.

Use the same DMA_BIDIRECTIONAL direction as the shmem mapping, and obtain
the scatterlist through sg_table() to validate the mapping device. The
firmware BO is private and the MCU has not been started during this
ownership transfer.

Fixes: 44e7e7f7cffb ("drm/tyr: add Microcontroller Unit (MCU) booting")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Backporting requires the DMA ownership synchronization API added
by patch 2 of this series.

 drivers/gpu/drm/tyr/fw.rs | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index aea151ff1f93..59d94c70522d 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -19,6 +19,7 @@
         Bound,
         Device, //
     },
+    dma::DataDirection,
     drm::{
         gem::BaseObject, //
     },
@@ -166,7 +167,7 @@ fn drop(&mut self) {
 }
 
 impl<'drm> Firmware<'drm> {
-    fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
+    fn init_section_mem(dev: &Device<Bound>, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
         if data.is_empty() {
             return Ok(());
         }
@@ -179,10 +180,22 @@ fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) ->
             return Err(EINVAL);
         }
 
+        let sgt = mem.bo().sg_table(dev)?;
+
+        // SAFETY: This is a newly allocated, native shmem BO. `sg_table()` checks that
+        // `dev` owns the BO and keeps its DMA_BIDIRECTIONAL mapping live. The MCU has
+        // not been started, and no other CPU user has access to this firmware BO.
+        unsafe { sgt.sync_for_cpu(dev, DataDirection::Bidirectional) };
+
         for (i, &byte) in data.iter().enumerate() {
             vmap.try_write8(byte, i)?;
         }
 
+        // SAFETY: The mapping, device and direction are unchanged. All CPU writes
+        // above have finished, and the MCU is only started after all sections have
+        // been loaded. The CPU does not access this BO again before it is unmapped.
+        unsafe { sgt.sync_for_device(dev, DataDirection::Bidirectional) };
+
         Ok(())
     }
 

-- 
2.43.0

