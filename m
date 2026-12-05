Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D214606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 12:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ld60aqQE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3619B10E181;
	Sat,  5 Dec 2026 12:33:44 +0000 (UTC)
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB4E010E181
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 12:33:37 +0000 (UTC)
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bba5f21b85so11327965e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 04:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796474016; x=1797078816;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BkzxFOyuKjvF/LoqMvGkr6W81rXsGkv8WMrxWiju37g=;
 b=ld60aqQEwC4G5EFFw+V42tr7shrIfq8JkP3ybur/OVpuQ8YNUpyiFaRlRj8U/w0Udt
 j8KULZ2C3Fj5OmT1xPn3pN92Az4awufMCtLQo4FIgVoYvSJoabSTX3bzeCb9Ofj4d7El
 qTFXTkip+yiAlJAnUz5zWAyI4D8qUmAAZDwfVAY9n3Vbgko7A5qcmzVziitaOZm4+P3v
 YzA+7kW0YTt6x9j4g3nzFqE7d4z4BCElLKh8rwba6EQtYGT6zV0urGzBkR1Jqn/T0azl
 lHEE1q6YEaL0NM+bobMTTlYzMEDcoTUm2T6Y93RoZvN4beXQMiFVhQbZ5eUmag9hgh7L
 InuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796474016; x=1797078816;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BkzxFOyuKjvF/LoqMvGkr6W81rXsGkv8WMrxWiju37g=;
 b=1RAIDso+JDQm9pJ4wOxr2DvVHlwWyWuytTP0/IIQD/Pa2WJUiyljWj7kffFvWxprSN
 8Nv0XX3KysctoelnSJ7ukxYZI2QtCei5fEK6SRziZ2xmoo6rDYuL7Vl42/7U0aCKxTSN
 dOKKvkL7V7yfI8bjCtCG5oP658MpnVurhJhN05m9WewXh5T+WDJyyP8Pcy6j4SpUHLmr
 h6DnsuYRFQGRcY16842Pb2msBWYy7FlBV51YTbKLgNm8g11JrGQtGc1W9CL7gnC7lsz6
 fBNud8vDBhgGSSWlsDhmr5T93pLDTEqHa/UwKl8HjYzF0wPuyz0QD2sbGdd3RqmV/U84
 71hg==
X-Forwarded-Encrypted: i=1;
 AL+hErFr0sMK2fmasoWbSz+R9cuYsDhrOr/lF11cpjYIOU2Xbg4Zj/O+sTANIJ/KG18yENfP154kfYUkmQE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z91l0M3F8WFbw/fAMSURo38RZvRqSC4SX/H1crixhY649OtHpw7
 YCRSdR27q7PizYZSfVzemtWhgMpO0qMvTTM7WPSlBs8qlo3165ubW0MhQkZFKfS/wwC6IUvGmYz
 AXQYo+72DjbEXl2yKnA==
X-Received: from wmbf9.prod.google.com ([2002:a05:600c:5949:b0:4bb:609a:3944])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3ac4:b0:4bb:e68d:786a with SMTP id
 5b1f17b1804b1-4bbeb8bb2ebmr101343315e9.14.1796474015899; 
 Sat, 05 Dec 2026 04:33:35 -0800 (PST)
Date: Sat,  5 Dec 2026 12:33:34 +0000
In-Reply-To: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205123335.312569-1-aliceryhl@google.com>
Subject: Re: [PATCH 0/4] drm/tyr: fix partial 2MB block unmaps on GPUVM remap
From: Alice Ryhl <aliceryhl@google.com>
To: Sami Tolvanen <samitolvanen@google.com>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 "=?UTF-8?q?Thomas=20Hellstr=C3=B6m?=" <thomas.hellstrom@linux.intel.com>,
 Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 "=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 "=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>,
 Boris Brezillon <boris.brezillon@collabora.com>, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 19:32:17 +0000, Alice Ryhl wrote:
> Tyr configures its ARM64 LPAE page tables with 4KB and 2MB block sizes,
> but arm-lpae rejects unmapping part of a 2MB block. As a result, a
> partial unmap or overlapping remap that splits a 2MB block in
> GpuVmData::sm_step_remap() fails in __arm_lpae_unmap().
>
> This series ports the remap fix and supporting accessors from tyr-dev
> onto drm-rust-next, along with a defensive bounds check in pt_unmap():
>
> 1. Add the GpuVa::data_ref() accessor.
> 2. Add the IoPageTable::iova_to_phys() accessor.
> 3. Expand sub-block unmaps in sm_step_remap() to 2MB boundaries when
>    the swept head/tail fragment is physically contiguous, widen the AS
>    lock over the expanded range, rebuild the surviving fragments, and
>    take the preallocated GPUVAs before mutating page tables.
> 4. Check the remaining-length subtraction in pt_unmap() against
>    underflow.
>
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>

Applied to drm-rust-next. Thanks!

I folded in Danilo's suggestion to rename GpuVa::data_ref() to GpuVa::data() on apply.

Alice
