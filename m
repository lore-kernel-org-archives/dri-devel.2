Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5238606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UHubGKi8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50BE3112566;
	Wed,  2 Dec 2026 22:22:55 +0000 (UTC)
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA3D1112566
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:22:49 +0000 (UTC)
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4915ba023d4so8943375f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796250168; x=1796854968;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
 b=UHubGKi89Axcn06jS77v/k/XgL/v9wUO50jjBo/kPjuWSrDRBoW8jNRcWYU2VtBcAV
 j5eOvqQoKV26J2z4UNkTnn1vJvnkvkyhKrfrueTzpciG4AXoYmVDaO1tIT87mnMMn62q
 Rv9trZZsYA9q1Um4V9KaBHoyqdXxtvsPT6P6ZJBBEjKPGx8Ib6bjJqJATmhwekm2qObp
 PwHdpOqGz4ptl8n/q5Sow6a6y3eWNUYDRTVDehY4XLnh7juNKVAcaPIbBaZJW1APE4Xk
 7bC7OSgbVsa8pEw1L+CSX2sz5Abfg9dHxTQJqedrhM+yc64MOfxfiECKmr7FbBhLnseN
 R8Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250168; x=1796854968;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
 b=ioeWV9TdTd1R8HTU4hujvTDnmCfko4y9JBurXIh+Ju0ISAUMYqEpSTrv0g5ubPTPrU
 cBnQZ+kqm1tgv4fKqA5jfK3TZ3jlsC28bTOtyfZ+00QmaGm1Jaw1Dih9MNmA8N4k3IVD
 XHi5ATrcCuQL/NbAltZdmMgI70loL9ryb4YWDn2KWl3zJtbuA4bnKL1hFsseK39smSBk
 9kLB8cSRW+CFesqkotqn9dCA8z38ncicOEYIVHuwq10+vYVizYV1oCEVfoT+dGVKy60f
 +jk6BLijTcI91ERIrk1cY/sLTAh4PNbAoHDM0YdeLkEu3u6FvXUq8kC8/9GWD8ZRbKtD
 LHSw==
X-Forwarded-Encrypted: i=1;
 AL+hErHwrBiuO4xd6+rJOPdK52iYGXzto6jzDxo6FH+Y3Jtomjf+5+R11wMQxNKhE3fwmCyzVCfpOE5h1jc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9MR8yZlUxNCT0j+/g6ylMVK8kfLtEGhWjMrRNkpEZRqk4aE2QU
 KhZoqJVYQ3uOn6mFs3Dd0Mebx02zrPKqSDprw4cpoUxgP4Y9a/jMligCuHy6Ayvwt+ZgksoqsYK
 cmE8P876qZPvrSNdn9g==
X-Received: from wrmt15.prod.google.com ([2002:adf:e44f:0:b0:4a3:da3d:b9a6])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:1841:b0:48e:6f76:de9d with SMTP id
 ffacd0b85a97d-4abb4c7ac1dmr95714269f8f.46.1796250167516; 
 Wed, 02 Dec 2026 14:22:47 -0800 (PST)
Date: Wed,  2 Dec 2026 22:22:46 +0000
In-Reply-To: <20261127224928.1511382-3-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
 <20261127224928.1511382-3-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202222246.1094722-1-aliceryhl@google.com>
Subject: Re: [PATCH v4 2/5] rust: mm: add VmaRef::size() and VmaRef::pgoff()
From: Alice Ryhl <aliceryhl@google.com>
To: Simon Song <xinmengs@nvidia.com>
Cc: Alice Ryhl <aliceryhl@google.com>, dakr@kernel.org, acourbot@nvidia.com, 
 kvm@vger.kernel.org, rust-for-linux@vger.kernel.org,
 nova-gpu@lists.linux.dev, 
 linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
 yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
 airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
 boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
 lossin@kernel.org, a.hindborg@kernel.org, tmgross@umich.edu, 
 jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, 
 kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, 
 kwankhede@nvidia.com, targupta@nvidia.com, linux-kernel@vger.kernel.org, 
 zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, 
 daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, 
 jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
 dri-devel@lists.freedesktop.org, peter@colberg.org, 
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 02:49:14PM -0800, Simon Song wrote:
> The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
> lengths for mapping bounds checks. Keeping these queries on VmaRef
> confines unsafe field access to the MM abstraction and avoids repeated
> length calculations in callers.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Looks good to me!

Acked-by: Alice Ryhl <aliceryhl@google.com>

Alice
