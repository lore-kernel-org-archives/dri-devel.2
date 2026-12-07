Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886AB606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Grd2Okd4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D783A10E890;
	Mon,  7 Dec 2026 20:09:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3672810E890
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:09:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E31ED434A8;
 Mon,  7 Dec 2026 20:09:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2791F00936;
 Mon,  7 Dec 2026 20:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796674148;
 bh=jGYEjXa0jco8we+woYB7ZJirllYqhuKTxna9xcME4ls=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Grd2Okd4CW7eReMeNJ+K+Ee3tvPAnyolNV7223HkAaJaajwkjo9/uvoR9RirPPbQP
 FYdF8WVCt5F37ulYm6JqjgLaIzqL2PO054hN8ZLlWMAwyjzQAdxCX8vjyIBNu9etne
 H2FKn8EH3iZAQUFeT7bIfWXlxqBcC3eiDIuAQD078ltWISdTEtOuNu3C9mwrJKTO8y
 zj4WBSBExKIkTNpUrSC0mtVk6dWW55hFUfjNI0t2rrUl/ASeDBtfW6NHYUsFcjRy/T
 uWrD1c/OmOyRRCudj2d+VUBAJy0c+MFlktVXeBU0JbmuCazlc7hBmAKQ/W8nwsrU2P
 CEBjVjory1XcA==
Message-ID: <sashiko-outbox-254977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/34] gpu: nova-core: mm: replace BarUserAccess
 accessors with typed MMIO view
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com,
 joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com,
 "Alexandre Courbot" <gnurou@gmail.com>
In-Reply-To: <d66142f9490422fdb22b6fe76ea946d930bf924c.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <d66142f9490422fdb22b6fe76ea946d930bf924c.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:09:06 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nova-core: BarUserAccess::view() uses doc(hidden) OffsetLoc
  internal API
--

commit 593055bbc6127076df6f1fdfd34c46038d279fb9
Author: Alexandre Courbot <gnurou@gmail.com>

gpu: nova-core: mm: replace BarUserAccess accessors with typed MMIO view

This commit replaces the width-specific fallible accessors on BarUserAccess
with a single view() method returning a typed Mmio view at a given offset
within the mapping, and updates the BAR1 self-test to use it.

> diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core=
/mm/bar_user.rs
> index 2e8bd2a8ed911..f82372ccab6ea 100644
> --- a/drivers/gpu/nova-core/mm/bar_user.rs
> +++ b/drivers/gpu/nova-core/mm/bar_user.rs

[ ... ]

> +    pub(crate) fn view<T>(&self, offset: usize) -> Result<Mmio<'_, T>> {

[ ... ]

> +        // This also checks that the `T` is within BAR1 and properly ali=
gned.
> +        Ok(io_project!(self.bar_user.bar1, try: OffsetLoc::new(bar_offse=
t)))
>      }

[Severity: Low]
Should BarUserAccess::view() rely on kernel::io::register::OffsetLoc
directly?

OffsetLoc is marked #[doc(hidden)] in rust/kernel/io/register.rs as an
internal helper for the register! macro rather than a public driver API.
Using it here extends nova-core's dependence on undocumented kernel::io
internals (also used in pramin.rs) that may change without notice.

Consider exposing and documenting a public runtime-offset projection API in
kernel::io instead, such as unhiding OffsetLoc or adding a public helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D8
