Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808E4606A338
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdSQlj68
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9BDD10F952;
	Tue,  1 Dec 2026 14:23:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82C8D10F95E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:23:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B2FA62583;
 Tue,  1 Dec 2026 14:23:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755581F00893;
 Tue,  1 Dec 2026 14:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796134985;
 bh=8COV4fdRES6x85LLbxi5QIdFmPRhyEU2oaCFQ8LUWDQ=;
 h=Date:To:From:Subject:Cc:References:In-Reply-To;
 b=PdSQlj68plTrdSlgppcjIbY5VPweKAzw1hzaXjZEVN8JCchJ+ZcR0VuJSkWAnGES2
 gy5m3GB1Mgxa7MWXi6Mdfj9wsJpp4DCzhyBtXvCU8qI7SGUz0ShHErPjwPRzh26zjM
 +YtS24V7gduot59s7SMq45XHmWZJ2VIv3x4YrRW4bsfyt1uqmjqhamq+5vD/66332y
 gYl9OzCGQfbTxc6POUPjjozuYHftyTazt//MYm4OFaMIb88hn/Gp2VmAcA1thQrJhu
 Stcp/ZmS60IM1YIVA3us9G3iJ7QOfiiSC9nkzq3BJOu+fGibBzHX1k0XIBeraH0PRr
 WLcLfyh0zsqIQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:23:01 +0100
Message-Id: <DN9GPNMXYWZJ.1OKDW515NF4UT@kernel.org>
To: "Alexandre Courbot" <acourbot@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v4 0/6] gpu: nova-core: gsp: preparatory patches for the
 r000 firmware
Cc: "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
In-Reply-To: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 9:15 AM CET, Alexandre Courbot wrote:
> These patches come from John's series switching nova-core to the r000
> GSP firmware [1]. They do not depend on the switch itself, and both the
> rest of the r000 work and the vGPU series build on them, so I would
> like to get them in soon.
>
> Patch 1 adds the r000 queue element header. It has no user yet and was
> previously posted on its own [2].
>
> Patch 2 moves the loading of the file referenced by a TLV into the TLV
> parser, so the r000 ucodes loader can use it.
>
> Patches 3 to 5 prepare the log buffers code for the extra buffers of
> r000, without functional change. Patch 6 adds the LIBOS3 log buffers and
> the state monitor buffer. These buffers are valid for r570, which still
> boots with them.
>
> Based on drm-rust-next.
>
> [1] https://lore.kernel.org/20260918010719.1176945-1-jhubbard@nvidia.com
> [2] https://lore.kernel.org/20261117-msgelement-v1-1-b918ffae5e7b@nvidia.=
com
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

I left two nits, otherwise

Reviewed-by: Danilo Krummrich <dakr@kernel.org>
