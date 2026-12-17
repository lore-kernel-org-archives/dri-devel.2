Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40896606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbP/6nw1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A17EE112E89;
	Thu, 17 Dec 2026 09:34:01 +0000 (UTC)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A21D8112E89
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:33:53 +0000 (UTC)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so295443b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797500033; x=1798104833; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
 b=qbP/6nw1lWBHMRx6iHSSm84ea+5LuU2HMMdczk92s+0IGGRj1td6Csi6myTAkFFO8A
 DaZHJmnWdV/tmV0Ud18bgdx1zLkxq4+TtEI0UbQeA5r7Nb114gtSbOeaJfVIo2X37NHz
 yKww1GpMlC7gqPcJM66QC+3g7zJm8pnmLHDvRgud9iigBoo0HdX6hd1YLYQttNARJPQF
 UV7prXo591wT3kyBQjtYv4PjZAaN+UvZe4Q0gRAFdyDsnwrpXigHLU3H7FBx4sXZ0FUt
 aHgwLHmdvGrO3Bj4/FSBOShS3bABecbDJk65VEXVxsENDOm++StO+Z2g+lbngbDLHkIK
 SSaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797500033; x=1798104833;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
 b=YT0hfNcy/l1zdaLcj7ZBa3v4pg0iip8JL6LFgLfsaoyU57fQcs/NQOfV5owW6D8j0u
 QvMeACxpBFEIIazTElDANsDaHxeGaaHfiyogYoXujtDlauD0Yf62e9HvZzdRdbjKh+FQ
 /tHVdimQ9/tO9onFXWsM71p/3CUe54MCfZzjljY63vxVLvi5p1chUSJPqma9L9JCRKGC
 h7aXzvTRwKJwyEGNC6enuiMb+sDGUVsWOV/kCR2dHVK5cylG32/j+RA4zhmmPxwYjYCe
 BYBLyRpZPyiDjLfPIKI6FVOYukXBgP7LBaGlvOqZVHhKColr/JEtrFknNCKTTdJ5PM/3
 gRDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHUjNj8Um2J2Pg8Ft5SWh1bdm56IcCUEVfpB1L3QCiGkfxufXLJBVD8GMZjHS7VAGDxL/ST8CsuXDU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uESQIlvTiRXv16EtcPoGJYEdl+Dk+HlhMa3AnXdVOoTkestp5Xi
 c57OcEXRGxIb9K96nbW24vmpbnef6fDsz50oxjnD6lGw+hnkmV5inIlM
X-Gm-Gg: AZFdTZdSjZTDyei31Ay3gVmRmoVaidSPeQ9/fNtX4tFKdBuBsDOYf39S/Cl6RwaaSHf
 CQjGLSg1VxkTArQW2RWn13f/r+JjnzjfSp4nzBjaGi+lbLePQdON/Sj/KsVOe8O7BeOGIhaLElv
 zQq2nIdpG/LDw+729ajYzEpIZWJ0WSizhLg2jlpsU4Ij4VxfqZOc9Xz3m2cAqognQg8kmEoBrUV
 QJ61N0BhKA800unh0xp49CukN8/HcdCGViCaMoZJGoHkBaF1Q6bgRXvqbqmOhPmLhAUmjYHLQxE
 X4dA7kcqoX8CSn8znLNqN/VGBwIMKWijANzUKPw//Gl9fEdcF3ijBYpai/arF5Po81qFZwWWJB/
 gSepbHVeImHJgDw74kTQMyiNy7li1TOQhZwq2Pr5jbuFWPCUJ5NavhzOOA0u3Ogy0HO1MD7z2Em
 J7kXzUnB0nC2F4nIDJvKptPOQkXM1jQ899mn7AcgAgWPGRMayMLDT4ZVjKlkzzITmopyiPEk3n3
 I0ZSOvQy2ZZGkGJ3jcBAAHHURbSNXsNF/7BB5YYc4iIG/3EjZ1xx05eOZxPrAN9MBcfAX7xe91U
 gMElRnlIajLFhTDtwlpLDgLOIP3d9/9Pz5wC58J3q8SLtd9yqXXKJjphiOsxihHYxfDn/QLyUAl
 1BQVEElaYG8rvjYZUi8qydceclHozhQi9T8LO3RtwH49Hsmw=
X-Received: by 2002:a05:6a00:94e7:b0:8e2:7fbd:c11d with SMTP id
 d2e1a72fcca58-8f211bdd9b4mr1005702b3a.25.1797500032912; 
 Thu, 17 Dec 2026 01:33:52 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:33:52 -0800 (PST)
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
Subject: [PATCH v2 1/3] drm/tyr: declare unlimited DMA max segment size
Date: Thu, 17 Dec 2026 17:33:05 +0800
Message-ID: <20261217-batch4-work-v2-1-f1f3d101d82d@gmail.com>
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

Tyr maps shmem scatter-gather tables into GPU virtual address spaces and
has no hardware restriction on the size of a DMA segment. Set the maximum
segment size to u32::MAX during probe, before any DMA allocation or
mapping, as Panthor does.

This avoids imposing the default 64 KiB segment limit on the driver's
scatter-gather tables and permits contiguous pages to be represented by
larger segments.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/driver.rs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index c2b99d67369f..65bcd3aa296f 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -143,6 +143,11 @@ fn probe<'bound>(
             let pa_bits = MMU_FEATURES::from_raw(gpu_info.mmu_features)
                 .pa_bits()
                 .get();
+
+            // SAFETY: No concurrent DMA allocations or mappings can be made because
+            // the device is still being probed and is not used by other threads yet.
+            unsafe { pdev.dma_set_max_seg_size(u32::MAX) };
+
             // SAFETY: No concurrent DMA allocations or mappings can be made because
             // the device is still being probed and therefore isn't being used by
             // other threads of execution.

-- 
2.43.0

