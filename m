Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFD9606A336
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 23:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hB12Fwg5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01C5310E317;
	Sat,  5 Dec 2026 23:04:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 077C310E317
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 23:04:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9D1AF44DC7;
 Sat,  5 Dec 2026 23:04:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CD7E1F0092B;
 Sat,  5 Dec 2026 23:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796511892;
 bh=yM/nzBnVf+sowkybOtB+PxAmKSFDXLh6tUBUTtbaXQQ=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=hB12Fwg5Q6JaKfEo2UU55EwLqdPBVweAKx9N9keovwGfMRzOelM1ANS4/v9JeUdNC
 Aub/RyKUAZvWGtHcnI++op+AHRudYJDY9jKnNRvQXtiKK0u8RvAf6mlQljmwNzWZ41
 gcBe0um9ib4LoizqSdJnIDwaDSniSaRIPHuh0gf+0QD8DVFqnvqM2dEit8EXOCuhm1
 8RK5vsUDmq7uvX2gPFsyCDERGgmFMcD563JfV4CmSrU2yBnzNUZcnk2skJQvi3yDk1
 6tugese7nkLqtRZhhTo4i2ZO0SV6w8IcjsPH7dfqjWdgWAwNORuKZ1S/72WrzwOr/V
 EsfuOOldpUahA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 00:04:43 +0100
Message-Id: <DND6B9O7ZGHY.1SWL0VIRY2ZZU@kernel.org>
Subject: Re: [PATCH v3 7/9] rust: vfio: add PCI variant driver abstractions
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>,
 <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>
To: "Maurice" <mhi@mailbox.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261119215046.2892839-1-xinmengs@nvidia.com>
 <20261119215046.2892839-8-xinmengs@nvidia.com>
 <DN4P1UAAVP8G.2TUW0Q8UEQVCG@kernel.org>
 <DND68WYGTG91.3CLX14DX1QXDM@mailbox.org>
In-Reply-To: <DND68WYGTG91.3CLX14DX1QXDM@mailbox.org>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun Dec 6, 2026 at 12:01 AM CET, Maurice wrote:
> Danilo, Simon: if neither of you plans to resend it, I'd be happy to pick=
 up
> your "rust: fs: add new type file::Offset" patch from last year [1].
>
> [1] https://lore.kernel.org/rust-for-linux/20251022143158.64475-2-dakr@ke=
rnel.org/

Please do, thanks!
