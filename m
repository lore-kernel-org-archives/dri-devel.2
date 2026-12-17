Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FF5606A332
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPHb7xWT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8417E112E8C;
	Thu, 17 Dec 2026 09:34:45 +0000 (UTC)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFABA112E95
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:34:39 +0000 (UTC)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-cd61cef87f1so252416a12.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797500079; x=1798104879; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=APujz2JEwJ88XE0kAb4QGTV1/jfW49D6Elne7E0XGX4=;
 b=MPHb7xWTO/vybnmkPHJjlKAnRTJOIeUEhWLoA6WX/sGstzSKlzp7VUI+1Gu+Sz+uZG
 c0EwAvUVcnMQgQAgy2PJLp5Srn84qcWSDyNswBzFqJJy48YA3x50xK2matK22Hyo1KFi
 nxqz/DKpRleaLc/Y3l//kotM2h9B7/yhqOpnwycmzd6MC4bCPaJpoVzqn1wYMSVYYx3b
 8CmbKG6I43p4KEdpzAY1aNrktCFVpxX/h++F20at2MuJYIl2jqSmIsk2og0f2dNEWClX
 7xZL0OsS7+B8k/KXjmmEP6TxrW8PBRdkyAjJAT5z2n7s0iVMzj53HXQH4LG2Ef1NKHJL
 /saw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797500079; x=1798104879;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=APujz2JEwJ88XE0kAb4QGTV1/jfW49D6Elne7E0XGX4=;
 b=WY00pk4bwhff7VoWGm/K68QExmsFoMrD/9jj90ejCol5Y98OvGpARU94eD0KgpTNZa
 MV3QeoiRuiOhexzDJK1SxTVQ62vLpj1OAHetSOj1AxD2KcQrw1H+2SAfRgutS0P3BTtR
 nOQqx2tv3UhApq2eIA4dKPks6BXr12Q2pWkmHAD84bG+0KKrLd58jlkOwv3bixTloQBg
 sKRjHhNmN/75XlhWf+oJfzM/xg4vODqeb8SMZDSfxx1x33hgT3bJr1OJRT+77TWubDgF
 YDTT9nh3pKxM/ppaFWEKV3jGU+g1fVKtYMLaILBIic/hMH8b38I78FeddbIkFMgShd+5
 7H7w==
X-Forwarded-Encrypted: i=1;
 AL+hErHP+l+A3u4R40OcpaVFQDv04tKzxQT/y7NUqgLYAkA/EHsJq1LRil12E9NHeN8kQJO6Ohvh9ZnYYyg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFtW60QSdpegrSxcmuJxhpCfCc0JYZzQJp14rnqdqgDXkyLIJxT
 jOkRhy4E5jyOWPYxVuseZIJr0tHKeUuw6KWpSOstHOGDscIPHjD2NY1/
X-Gm-Gg: AZFdTZcrXqRkuCrdEkuUOnVwcmjy3Q5720uJZ2K6ijxYonn6majKesOuZyzk9WZ/xnM
 oMhBwR3rAIcBD47zmZzpmSVtlO2AEy2rc7QWDm1jrmooebW231G3Wkfm2gLK9GWjmREiY9ePTQ+
 cGtNS+Hl1au7JvI4cGzzWdHcxCIdLB7JDGnt6pHrUlpYweKOc1LC+MXsffwwxCgzqPoFMLKvZVe
 r8DDtkXdF6pX6RLsAa8erZkUtyBDiLffhATzBeZphE65zTYx2p8yqrdfNjSDdaZ4hDfO4b1qqTj
 Di6VKd7fdtriCxHK3LQjUlGwyYdQ6Tc3qiGKu1vKhlN5SVGDxvzmHxCjADPPlyJbv/gr4tJQlvB
 Iv2CfFmmPTi5Dz5hozzE67DfTAXakST1sB4+4/tafByPT1+0EoloX07yHI85fWwPNWi1UTA3mtb
 L7gBb8Lj/qh2mpkJhVWGzWNCmas4CTXNXv2/BbSqLFxItALGNUCOgKkggMG9a2gbzDStrWdryeg
 YiRizAo/rvxowPI1f+GMJLMj0ZnV9+L+BQYJOKw4rkHkvBRQXJAkiCpFpA+CuiUZGn8JvybA6am
 bmiHRsuz8xjC2Pvmdb3lF3xHzE/dkIEZGd5mY9YeXRv7xJaC2dPpstqmCr9doZDDsEqNzUrj6Ke
 yeCo4H62aaERC/U3TkBS7Ivh7MnXkXapAkL7OFCoS+hJ2qd0=
X-Received: by 2002:a05:6a20:4310:b0:425:87e4:3a8d with SMTP id
 adf61e73a8af0-429e7fb2ef3mr1427691637.31.1797500079106; 
 Thu, 17 Dec 2026 01:34:39 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.34.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:34:38 -0800 (PST)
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
 driver-core@lists.linux.dev, stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/tyr: synchronize firmware sections for device
 after loading
Date: Thu, 17 Dec 2026 17:33:07 +0800
Message-ID: <20261217-batch4-work-v2-3-f1f3d101d82d@gmail.com>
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

Firmware BOs are DMA-mapped when they are inserted into the MCU VM, before
the section bytes are written through the CPU mapping. Return ownership
to the CPU before those writes and synchronize the completed section for
the device before the MCU can fetch it.

Use the same DMA_BIDIRECTIONAL direction as the shmem mapping, and obtain
the scatterlist through sg_table() to validate the mapping device. The
firmware BO is private and the MCU has not been started during this
ownership transfer.

Use a cacheable mapping for kernel-owned firmware BOs. SWIOTLB copies
through the cacheable linear mapping, so a write-combined vmap alias
would not remain coherent with bounce-buffer synchronization.

Fixes: 44e7e7f7cffb ("drm/tyr: add Microcontroller Unit (MCU) booting")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Backporting requires the DMA ownership synchronization API in patch 2.

 drivers/gpu/drm/tyr/fw.rs  | 15 ++++++++++++++-
 drivers/gpu/drm/tyr/gem.rs |  3 ++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index aea151ff1f93..3c9ae8010fa9 100644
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
+        // SAFETY: This is a newly allocated, cacheable native shmem BO. `sg_table()` checks that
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
 
diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index 3bf3787f5c3f..b0ffdb7e914e 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -118,7 +118,8 @@ pub(crate) fn new(
             ddev,
             bo_size,
             shmem::ObjectConfig {
-                map_wc: true,
+                // Match the cacheable linear mapping used by SWIOTLB bounce copies.
+                map_wc: false,
                 parent_resv_obj: None,
             },
             BoCreateArgs { flags: 0 },

-- 
2.43.0

