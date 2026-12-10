Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F82606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXg/LKv3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D03B10E333;
	Thu, 10 Dec 2026 23:03:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20E3B10E333
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:03:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 486D760CC9;
 Thu, 10 Dec 2026 23:03:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D571F00A04;
 Thu, 10 Dec 2026 23:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796943810;
 bh=vo3JZJSvfW5a84jgo20jrtHrDLWkmrdEo9TOP1O7w1A=;
 h=Date:Cc:To:From:Subject:References:In-Reply-To;
 b=SXg/LKv3AtW5vLwFVfe5fkiH2B3UavLtFhclnVeq4XOOnD3HfRpYf1+ripiQvjGbX
 oCLb7lbrpVtWdp1aoz0vzpZv6ethFIPcoLIgwxrM8rTVscl75TxZND17TC4rw4lqwa
 mOrJkB+W+lmY6NDS3uKaJFZdF/lo1Jv9YaXvQy6GFjOX80cN8l5I93z3hwBFiH8810
 9bGMwm1uL/Wtvny/kqh5XKbOKVJj3bhKncPPwzs09mPgSToV8e4hDkz9Nnn1P90SUi
 FWBs0ZbBwcoYh8IPsXqHhLjdecTxbq+hVM68fJ7nMCGBMZvGc5g33FMcahFFmsCuCP
 CG9NBBLvBjJbA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:03:20 +0100
Message-Id: <DNHFEXQRDFEZ.2SSQB383PJ3VY@kernel.org>
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 5/7] rust: pci: add checks on the driver bound to a
 device
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-6-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-6-xinmengs@nvidia.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> The Rust VFIO PCI abstraction has to refuse a device whose bound PCI
> driver does not manage DMA ownership by itself, or provides an SR-IOV
> configuration callback, which the abstraction does not support.
>
> Add Device::driver_has_managed_dma() and
> Device::driver_has_sriov_configure() for a bound PCI device.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Acked-by: Danilo Krummrich <dakr@kernel.org>
