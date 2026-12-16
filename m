Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EE7606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqY6K887
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC10210EF2A;
	Wed, 16 Dec 2026 21:58:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3105010EF32
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:58:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B1B80435FF;
 Wed, 16 Dec 2026 21:58:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2CA61F01562;
 Wed, 16 Dec 2026 21:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797458285;
 bh=G6ML7KReew4GNj3qds+d+nBAGoaFNFrilWm7TA+bFTo=;
 h=Date:Cc:To:From:Subject:References:In-Reply-To;
 b=mqY6K887hRhh6z8JFyUSi+HKteD/za6PJOyZMXoedkISQNQGQ0XAOc+ksK6YkpwrM
 1xopRLr1sPvBG/QajVzuxH733qjBN5a0LWNOBrLAiUZQ+SgWORiEMEw+eA47Gb2rR9
 6yWqJhvFm6hG4sk4ICpT/upOnWAj1wJ6I//1S7Pmh1ykwO8uO68e2qkisntOONNEog
 fnsFYz7kB3UBVgra7E4RYtBI2UYkdZmyDO/vOKcEYoJ1cCO/3sz6qJ4r/oGMLSw8qh
 kyyu6Hl0gfTgEHeuTRwaKKn1bLBpFhMd3lGVNri3PcEToZIqrNjYTSs3GkO9bStHD6
 hrjJ0wsqgRyRg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 22:57:55 +0100
Message-Id: <DNMHS49P9L1X.24FRKECZKP438@kernel.org>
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
Subject: Re: [PATCH v7 7/8] rust: pci: add StandardBarIndex and
 Device::from_raw()
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-8-xinmengs@nvidia.com>
 <DNMGANF4EAH5.17YNEI1ZWS6F5@kernel.org>
In-Reply-To: <DNMGANF4EAH5.17YNEI1ZWS6F5@kernel.org>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 9:48 PM CET, Danilo Krummrich wrote:
> On Tue Dec 15, 2026 at 2:24 AM CET, Simon Song wrote:
>> +    /// Returns the index as an integer.
>> +    #[inline]
>> +    pub const fn as_u32(self) -> u32 {
>
> I'd rather name this into_raw(). Also, most PCI functions use int instead=
 of
> unsigned int I think.

I was looking at C functions, but I think this is for use with Rust APIs. I=
n
this case I'd use keep it as-is, but rename it to into_u32().

I think an unconstrained bar index could also be a new type BarIndex, and t=
hen
we could add a corresponding From impl, but this could be a separate follow=
-up
and doesn't need to be a prerequisite of the two remaining patches of this
series.

Thanks,
Danilo
