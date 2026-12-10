Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCED6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N95gm+5c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48DC8113050;
	Thu, 10 Dec 2026 23:45:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32C5F11304D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:45:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 293A4626DE;
 Thu, 10 Dec 2026 23:45:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8531F0092B;
 Thu, 10 Dec 2026 23:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796946302;
 bh=nRWTd2INAKZ5ZLTve5+ylXcCaThaaVMnkNlT8p0cyLE=;
 h=Date:Cc:To:From:Subject:References:In-Reply-To;
 b=N95gm+5c7er1HmCjbYVcJLFmVrxDV2FOroUPWkU23bnuoqxSMwPsTtJpTM+B32juY
 M2fb+MN11Gq5r19I0jlY8QMe0dpy94ZZXh0WhgHBb+3bKB+55UB2TFSE0NctP60j0S
 W0jLJ+VVaWB6tLg9yp2cy7uZn52YmNEKerCLTj21Mb7PMpczkWvtcD1Hxoo8/ik1ft
 EZZco2kNTlEPWrz1+TCf4k/nQU6EDs1SrMa8UhHEt214uk/uDMINFGbrE95wbvcsHe
 bEqgLrHW241RunoYHjGo3G1eF6flgsf2hjJy90guUsi9I9KbpKPn9Fg3kdIWAN0Hw9
 eizMtvnQbFrzA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:44:53 +0100
Message-Id: <DNHGAQY4DNC5.3160IK87MIZDJ@kernel.org>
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
Subject: Re: [PATCH v6 7/7] rust: vfio: pci: add Operations::bar_len()
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-8-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-8-xinmengs@nvidia.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> +    #[optional]
> +    fn bar_len<'res>(
> +        _reg_data: &Self::RegistrationData<'res>,
> +        _open_data: Pin<&Self::OpenData<'_, 'res>>,
> +        _bar: u32,

IIUC, this is already guaranteed to be < PCI_STD_NUM_BARS, so it would be n=
ice
to capture this invariant with a new type, maybe pci::StandardBarIndex in
pci/io.rs with a re-export from pci.rs.  It can have both an unsafe constru=
ctor
and a fallible safe constructor that checks the range.

> +/// Returns the size of BAR `bar` as userspace sees it: the size from [`=
Operations::bar_len`],
> +/// capped at the size of the PCI resource, or else the size of the reso=
urce.
> +///
> +/// # Safety
> +///
> +/// `vdev` must belong to a registered `Device<T>` whose open data exist=
s and is not destroyed
> +/// before return, and `bar` must be the index of a standard BAR.
> +unsafe fn presented_bar_len<T: Operations>(
> +    vdev: *mut bindings::vfio_pci_core_device,
> +    bar: c_int,
> +) -> bindings::resource_size_t {

I think the function can be safe, consider this signature.

	impl<T: Operations> Device<T, DataQuery> {
	    fn presented_bar_len(&self, bar: pci::StandardBarIndex) -> ResourceSiz=
e {}
	}

> +    // SAFETY: `vdev` is a live `vfio_pci_core_device`, whose `pdev` is =
the device bound to
> +    // this driver, and `bar` is one of its standard BARs.
> +    let physical =3D unsafe { bindings::pci_resource_len((*vdev).pdev, b=
ar) };

If we add

	impl<T: Operations, Ctx: DeviceContext> Device<T, Ctx> {
	    fn pci_device(&self) -> &pci::Device {}
	}

this just becomes

	vdev.pci_device().resource_len()

Thanks,
Danilo
