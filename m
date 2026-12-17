Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EBE606A331
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVPlnYpU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59325112D3F;
	Thu, 17 Dec 2026 07:52:58 +0000 (UTC)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C4EA10E976
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:52:04 +0000 (UTC)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so302372b3a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797493924; x=1798098724; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
 b=aVPlnYpUS7uRUy4sQtfzQ4oxudEgXbHvCarlJ79dPjE2ckoF0KLwZq+evBeTMf5PHX
 gCfmlmQ3WFS1ffAehZELvpcPAn8bQBWUbZ+gqVQtlRT9gagSo0F86VcJFbe0sGUEjjAb
 iIhh4CRgzFf0+LkLFF58kypt/mQjTfIKXyOKVdzt0eZy9svlLlHJvqpgeWCQExBYd3jv
 6mDNHV9GvlkVl4cXu3UrYww5cJVHf4tATfSNE7dOupeAEJQGSd3qcJtylxhDb9IdNvgG
 jD/BK1ZzLg1liZaoQ1uwAWhhxpAemt4fsYCvFhsAaPttAZqQ5+ksFYwWO1RUOzyDL2yG
 PmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797493924; x=1798098724;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
 b=slISlHvC9NziDoCCo5oGmZ1yYrLujT1Na4tzoZujsnv3gxANSFudf7MRt1b0PbvcnK
 X5HQ/LVDGkkrvmFihRpwiVSJHzd2747aG5fcKFz7sHNlAePxExG7n8Eug6PYOkzGuNkM
 5nV6T9Fv2hoV8B7iavYIYB9aZWKxbJMRXCvi2pIysqEGFZnu9g6aQH0Sy2amOAxHYU8y
 pS23hLYOGWGvxBlXGopTWVm2xjWdGBKrVzuh/HBkdwU+AM+jJXr8edtWM3KqF+khwmjn
 BceC2S95MWLEMTHjVzr/GK9VRTD2QVdwpwTr4zqkSEea2V8ijwoEpBhm4ywRLhBrIduU
 Fzbw==
X-Gm-Message-State: AB4q+uF1NTwtl8EuGkGp0U0/0M0RJQOCrLQbf95tY15TC1hsXEGEzAqX
 QvGOdOQfqHdnNed4VyHzpygCoif56okQqYJseETv1EW8uXLnHRYbHBaw
X-Gm-Gg: AZFdTZe4phKxL2FpCZ1w4w8l/ZyEV6FhYldcAWVfVM1sRCdjE/kbdBjbNrROBiQUNVN
 HM/mtlnuAreUc7fTlKizhty68xgFQpzHwGLVYV6mVEJh++e425bBYhRO3aWq++Iy5swDtL9R+T0
 rztbZ9YllroB2FhZNNc/YfLAgWunFNHcWXhDRjW8JMXPxIvnAUAyf2tgclHgIGl2hf3w6SaPAOf
 cyeppUoaGJEy7mCP9diu2WTWnicreYfs1w46qmu0Vu5v+qhq/ATVBM1diWnioQtmHM2vqb2eqbV
 4hch3NXZ9exCVLXypkAb0wkCmTuyeAh61oZSLGEN6wWGELtIs+gmhUCYYc8wBWGc/gxGU3VGsJc
 EcbyerlYMq1a7wVfPndocoQwt/7HF3DAjnjmjoa/htQoAZBWxx1Y0iBv5IZ5ysneYKYfEpavgyn
 epqi+XAvhU/T1ZJ2w+Mqo8oQTxlhzfZb1SXOzFoEHdwXSZYtXcBpieURrUm6eV2/kfGJInGDHDB
 Kc0VHGl3oH76VqlAOjoJz2SRhieUH723OvWZp18qOUJMV8jckAe9QfsAhTfsQZx01npqaosu/Ym
 GnIzTFYgOyMFG33NwHV1eFGDqw7MDi+Q2I3cggnm8IsaLfGTV4EmQJOu+h7yCxJ+ht6G0Gz3nSE
 s/nzz358yafhEmJJn3aaMLSvKaDjaEXIvGOVbppQwpLdhDRw=
X-Received: by 2002:a05:6a00:2347:b0:8e2:b392:2e49 with SMTP id
 d2e1a72fcca58-8f210f2197dmr832685b3a.20.1797493923702; 
 Wed, 16 Dec 2026 23:52:03 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.51.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:52:03 -0800 (PST)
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
Subject: [PATCH 1/3] drm/tyr: declare unlimited DMA max segment size
Date: Thu, 17 Dec 2026 15:51:27 +0800
Message-ID: <20261217-batch4-work-v1-1-03b589fbc5e2@gmail.com>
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

