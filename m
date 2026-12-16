Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB32606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4fWTiGy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B48A410E3B2;
	Wed, 16 Dec 2026 01:26:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6A5E10E3B2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:26:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5A07F401C8;
 Wed, 16 Dec 2026 01:26:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AB461F00936;
 Wed, 16 Dec 2026 01:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797384403;
 bh=VTt6rV0ZBhLJHcmhgND7uXKpD1hvMSCp+DR8nIbwtbI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=j4fWTiGy/auv+u7OvyGM83ssXNaA9b1paDJojXij/QcKZMRqmaxJfRtks7WbYBtzd
 xNfLVkJQVRRsZjp1lyTf4BbReH+OqMd8KuB0AN+88zUiTgpff6l20zyvuXL4SKzq/t
 35QJsPYglIJtbPMBxAI9BDmcY1XN7n4yFK6jkedlE5BMjxL4RLDn7Q6hLCOAzW+bET
 jAsOo6AfLd84yGWzxfbuSPz/naNHNjQaIu5TSR1ozo20RB+Y2TOeqb1+yp3BifAlgM
 loTMJhcZWIuAdWwgz5ABitgVB6PvAySAv1vezFU392w4UBMiF3tYodfV8zNL4SKYRc
 7HskCFf6Qo/cg==
Message-ID: <sashiko-outbox-271778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/8] rust: vfio: add common VFIO device handling
To: "Simon Song" <xinmengs@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: "Zhi Wang" <zhiw@nvidia.com>, alex@shazbot.org, jgg@nvidia.com,
 yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com,
 airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com,
 boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com,
 lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
 tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com,
 aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com,
 zhiwang@kernel.org, boqun@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com,
 kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org,
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 "Lorenzo Stoakes" <ljs@kernel.org>
In-Reply-To: <20261215012447.2730289-3-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-3-xinmengs@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 01:26:40 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: vfio: inc_ref() accesses private vfio_device::device field
  directly
--

commit 114c3727cd739910b44cce49f4996b6a5e01171a
Author: Zhi Wang <zhiw@nvidia.com>

rust: vfio: add common VFIO device handling

This commit adds the core Rust VFIO abstractions, including DeviceBase,
callback-data lifetime handling, and reference counting for struct
vfio_device.

> diff --git a/rust/kernel/vfio.rs b/rust/kernel/vfio.rs
> new file mode 100644
> index 0000000000000..1744bca3f70c5
> --- /dev/null
> +++ b/rust/kernel/vfio.rs

[ ... ]

> +// SAFETY: VFIO uses the embedded class device's refcount to own the ful=
l allocation.
> +unsafe impl<Raw, T: Operations> AlwaysRefCounted for DeviceBase<Raw, T> {
> +    #[inline]
> +    fn inc_ref(&self) {
> +        // SAFETY: A shared reference keeps the initialized VFIO device =
alive.
> +        unsafe { bindings::get_device(&raw mut (*self.as_raw_vfio()).dev=
ice) };
> +    }
> +
> +    #[inline]
> +    unsafe fn dec_ref(obj: NonNull<Self>) {
> +        // By the type invariants, `Raw` begins with its `vfio_device`, =
and `raw` is the first
> +        // field of `Self`.
> +        let vdev =3D obj.as_ptr().cast::<bindings::vfio_device>();
> +        // SAFETY: The caller owns the VFIO reference being released.
> +        unsafe { bindings::vfio_put_device(vdev) };
> +    }
> +}

[Severity: Low]
Should inc_ref() avoid accessing the private vfio_device::device field
directly?

include/linux/vfio.h marks struct vfio_device::device (along with the
other fields below the private comment) as internal and not for driver
use, while dec_ref() goes through vfio_put_device(). Reaching into the
private member leaves inc_ref() and dec_ref() asymmetric and risks silent
divergence if VFIO changes its internal refcounting implementation.

Adding a paired vfio_get_device() inline helper in include/linux/vfio.h
and wrapping it in rust/helpers/vfio.c would keep both operations within
the public VFIO C API.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012447.2730=
289-1-xinmengs@nvidia.com?part=3D2
