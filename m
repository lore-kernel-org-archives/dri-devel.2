Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B974606A32E
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 22:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEYt/kcZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51F2A10E5C8;
	Sun, 27 Dec 2026 22:24:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A133D10E5C8;
 Sun, 27 Dec 2026 22:24:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F0CE543AF8;
 Sun, 27 Dec 2026 22:24:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83E4E1F000D9;
 Sun, 27 Dec 2026 22:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798410276;
 bh=zDQBM3SXtGd5Qo8KrFtFEIhXdvZfShnQHeQwbxjlC4E=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=gEYt/kcZ5jEdNndWtakDYySM40yIcisqO+m38kALT1m/LrHvAl97dvXWnJeZcErnN
 n/IOuN3EB1kBIDvpdujnzETUutbOwLOgnYnQolSEzPdGy1XYFnMNrY++iPEwUE3C9I
 iDgCfGkmO+EUeypUYc2JRwfHGeGO0hQQWMT4m/VJii4DLYtRe06hkiHnLe1A+7Pi9C
 4yGxVNQpF8fRqDs+tTGlJCIoj3EFQE8d8QgAGlhM4er5P5rKy0mgG+dhliqt9fDu+b
 xTYdjyW0T8fdCBJOuu5nZu/4SJznbtXVtnm1vg6XqlPfZpWNvJF2GN7tET+iJhhQ1A
 R2hHT2cADwcxQ==
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 23:24:32 +0100
Message-Id: <DNVV8HI4CQ1P.1W0P51QHXOF91@kernel.org>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Cc: "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Silas_M=C3=BCller?=
 <github@silasmueller.de>, "alex@shazbot.org" <alex@shazbot.org>,
 "jgg@nvidia.com" <jgg@nvidia.com>, "kevin.tian@intel.com"
 <kevin.tian@intel.com>, "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>, "simona.vetter@ffwll.ch"
 <simona.vetter@ffwll.ch>, "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "nova-gpu@lists.linux.dev"
 <nova-gpu@lists.linux.dev>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "nouveau@lists.freedesktop.org"
 <nouveau@lists.freedesktop.org>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "zhiw@nvidia.com" <zhiw@nvidia.com>
To: "Arthur Rasmusson" <arthur@vgpu.io>
From: "Danilo Krummrich" <dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
 <1725902202.211188.1798014227305@webmail.strato.de>
 <dJvMI4I5o5J2-6pnZQMOriQjOIDf7YnXqItGHJVC9rqrQ4UFUq6xu58W_-fWZItSWdRtI3R0F3ajAFnrXJOMM1Fj6iIanCX0ktjK7xIGpfM=@vgpu.io>
 <DNSK6003BFIG.FBZX2NJH6V8L@nvidia.com>
 <FF7qWc06EUKtNuXR4Zg5oDfwS4JpH2HAEkxBUZKeaDXawI-32JyjfK9BGzysZ_B8UDV0SwnhY71FiQqRIdDwRxo_lJrwgf9zNmIRlb24ORs=@vgpu.io>
In-Reply-To: <FF7qWc06EUKtNuXR4Zg5oDfwS4JpH2HAEkxBUZKeaDXawI-32JyjfK9BGzysZ_B8UDV0SwnhY71FiQqRIdDwRxo_lJrwgf9zNmIRlb24ORs=@vgpu.io>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 24, 2026 at 7:09 AM CET, Arthur Rasmusson wrote:
> Kernel governance calls for judging architecture on technical merit and
> community benefit (Documentation/process/code-of-conduct.rst,
> Documentation/process/3.Early-stage.rst), not vendor SKU boundaries.  A
> blanket refusal from an employee of the vendor enforcing that restriction
> warrants open technical review by the broader DRM, VFIO, and Nova
> maintainership.

I do not plan to engage with this any further. For the reasons below, I don=
't
think this is a good use of time.

However, since this is going in a questionable direction, I want to say a f=
ew
words from a broader kernel maintainer perspective that also goes beyond th=
e
Nova project.

There seems to be an expectation that maintainers, reviewers, contributors =
and
the broader community (have to) engage with, technically evaluate or even
eventually accept proposals or code.

Maintainers have to consider many aspects beyond pure technical evaluation.=
 For
instance, it is important to consider whether a contribution fits the statu=
s of
a project, and whether the maintainers and core contributors find a contrib=
ution
valuable enough, have the capacity to guide it, and are willing to take
responsibility for its integration and long-term maintenance.

Especially when a contribution reaches a certain size and complexity, trust
becomes increasingly important, as maintainers might not even have the capa=
city
to maintain the proposed code themselves.

The obligation to convince maintainers, contributors and the community that
something is worth spending their time on is on the contributor.

It is their responsibility to prove that they can produce something that is
considered valuable for the project and that they are capable and willing t=
o do
the necessary work to earn the trust of the maintainers and the community.

In this case, we are talking about a proposal to consider inclusion of a pr=
oject
which is neither aligned with the Nova project nor _anywhere close_ to the
standards the kernel and the Nova project expect. It is presented in what r=
eads
like an LLM-generated mail from an author who, AFAICT, has not previously
participated in the kernel community.

Considering the above, none of this is convincing in any way. And immediate=
ly
following up by questioning the integrity of maintainers and contributors -=
 who
have spent many years growing and improving the driver, the ecosystem and t=
he
kernel in general - after receiving pushback is a good way to burn trust fo=
r
good.

One of the reasons I asked Alexandre to step up as co-maintainer back then =
was
that I trust him to help steer the project towards becoming a gold-standard
upstream driver, with the upstream community's interests in mind. His NAK i=
s
entirely consistent with those goals.

Thanks,
Danilo
