Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DBD606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8fyEdCK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22A0010E9C4;
	Tue,  1 Dec 2026 14:22:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41CDA10F962
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:22:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F16B642AA2;
 Tue,  1 Dec 2026 14:22:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840E31F000C1;
 Tue,  1 Dec 2026 14:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796134939;
 bh=WsRwamN/CUptz2F+2P7sj6AMuzSUXTffitNCFMShC9Q=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=D8fyEdCKs+s6GZUNT8vrJDHHdS4ddPzp5tlM6qFXdhTBjxCI3ZGf7u9qyuQUOnmon
 Hu+wO60czPZQsYNwry/lFtpRZL9MfVx2pHfRrWEt2P02NgqI5iWEkPZJrFkBFzqNQv
 KuTzUS1hHkl0z3H1M1sH+DEaFMgZPf5G+Ytjf9al70uA4VTtTJpbjy65wCSzXy7t/r
 OGXXU5/LM1Y8uv/X5uhdKP771aC3kT8XAtuwFUfGEeM8m3PcGqBweXzT8+GfKmTiGU
 1LIMD3dsjeip8IoJpkrE/j1guHt9AHmifDrZeW+PJZgAZzpVtkOj8n8GpXWbc42UkW
 B3VWnrQb2iLfA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:22:16 +0100
Message-Id: <DN9GP2K1ETF3.1M0LPHV0Q5LXV@kernel.org>
Subject: Re: [PATCH v4 3/6] gpu: nova-core: gsp: logbuffer: add
 LogBuffers::init_arguments()
Cc: "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
To: "Alexandre Courbot" <acourbot@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
 <20261201-nova-r000-staging-v4-3-de45770a47a1@nvidia.com>
In-Reply-To: <20261201-nova-r000-staging-v4-3-de45770a47a1@nvidia.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 9:15 AM CET, Alexandre Courbot wrote:
> +/// Writer for the `LibosMemoryRegionInitArgument` array passed to the G=
SP bootloader.
> +struct LibosInitArgs<'a> {
> +    buf: CoherentBox<'a, [LibosMemoryRegionInitArgument]>,
> +    len: usize,
> +}
> +
> +impl<'a> LibosInitArgs<'a> {
> +    /// Allocates a zeroed `LibosMemoryRegionInitArgument` array for `de=
v`.
> +    fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
> +        Ok(Self {
> +            buf: CoherentBox::zeroed_slice(
> +                dev,
> +                GSP_PAGE_SIZE / size_of::<LibosMemoryRegionInitArgument>=
(),
> +                GFP_KERNEL,
> +            )?,
> +            len: 0,
> +        })
> +    }
> +
> +    /// Appends an entry to the array.
> +    fn push(&mut self, arg: impl Init<LibosMemoryRegionInitArgument>) ->=
 Result {
> +        self.buf.init_at(self.len, arg)?;
> +        self.len +=3D 1;
> +        Ok(())
> +    }
> +
> +    /// Consumes the writer and returns the underlying coherent DMA allo=
cation.
> +    fn finish(self) -> Coherent<'a, [LibosMemoryRegionInitArgument]> {
> +        self.buf.into()
> +    }
> +}

NIT: Should this be named LibosBuilder instead? Or since it's not exactly t=
he
builder pattern maybe just LibosWriter?
