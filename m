Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CF0606A336
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRmKUZzs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE6EF112C13;
	Wed, 16 Dec 2026 20:48:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CF50112C13
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:48:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8D50860612;
 Wed, 16 Dec 2026 20:48:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026341F00936;
 Wed, 16 Dec 2026 20:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797454095;
 bh=OKos0lgWzS6Gt3Ze8e8cHkoBxqakPuIBURO7emNSe8U=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=IRmKUZzsBFtFPOMKzOGTi/eyE9qpc8m9sFNQanwT9SlMSPuhrTrZZuM0p2+VqAEJR
 TIE5xTNj/9u0XZtUG0LCJxti3G2KmGoxSw2WH8NUrtAKTDmO38vHf2FvdVnzp0utu5
 YhYHKWevTaBB8DcGbttxJlLP7Dq0VDEzZZk2hoZJcuO6BRHipF9aeM7JTps0T4KwI7
 xiAPc5cCcH8Nm/K0ne3HkaQpW6oSYaJ4rzaFVseIiyiYWpJl9YN6/zMWyU/5urjq2R
 De+Pir0QARDJw/eSLrFUmxxF7OyGJHTMHX4EM+V99ipaDjm1ijb6YF7Gal4wvlv1DP
 4tKH+8aYr9tRw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 21:48:05 +0100
Message-Id: <DNMGANF4EAH5.17YNEI1ZWS6F5@kernel.org>
Subject: Re: [PATCH v7 7/8] rust: pci: add StandardBarIndex and
 Device::from_raw()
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
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-8-xinmengs@nvidia.com>
In-Reply-To: <20261215012447.2730289-8-xinmengs@nvidia.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 2:24 AM CET, Simon Song wrote:
> The Rust VFIO PCI abstraction needs a checked type for standard BAR
> indices in its BAR length callback. It also needs to borrow a
> pci::Device from the struct pci_dev pointer that the VFIO PCI core
> keeps, to read the resource length.
>
> Add StandardBarIndex for indices below PCI_STD_NUM_BARS and
> Device::from_raw() to borrow a Device from a struct pci_dev pointer.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>
> ---
>  rust/kernel/pci.rs    | 16 +++++++++++++++-
>  rust/kernel/pci/io.rs | 29 +++++++++++++++++++++++++++++
>  2 files changed, 44 insertions(+), 1 deletion(-)
>
> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
> index 706e8d8907477..1cbd61353c7b5 100644
> --- a/rust/kernel/pci.rs
> +++ b/rust/kernel/pci.rs
> @@ -59,7 +59,8 @@
>      ConfigSpaceSize,
>      DevresBar,
>      Extended,
> -    Normal, //
> +    Normal,
> +    StandardBarIndex, //
>  };
>  pub use self::iov::{
>      SriovDisable,
> @@ -690,6 +691,19 @@ pub struct Device<Ctx: device::DeviceContext =3D dev=
ice::Normal>(
>  );
> =20
>  impl<Ctx: device::DeviceContext> Device<Ctx> {
> +    /// Creates a reference to a [`Device`] from a pointer to a `struct =
pci_dev`.
> +    ///
> +    /// # Safety
> +    ///
> +    /// `ptr` must point to a valid `struct pci_dev` whose reference cou=
nt remains nonzero
> +    /// throughout `'a`. The caller must uphold the guarantees of `Ctx` =
throughout `'a`.
> +    #[inline]
> +    pub unsafe fn from_raw<'a>(ptr: *mut bindings::pci_dev) -> &'a Self =
{
> +        // SAFETY: By the safety requirements, `ptr` is valid for `'a`, =
and `Self` is a
> +        // transparent wrapper of `struct pci_dev`.
> +        unsafe { &*ptr.cast() }
> +    }

This should be a separate patch.

I also think it would be nice to avoid having this function. I wonder if we=
 can
just do

      // SAFETY: The `IoContext` guarantees that the PCI device remains
      // registered and alive for the lifetime of this borrow.
      let dev =3D unsafe { device::Device::from_raw((*self.as_raw_vfio()).d=
ev) };

      // SAFETY: The VFIO device was allocated with the embedded struct
      // device of a PCI device.
      unsafe { device::AsBusDevice::from_device(dev) }

where usually AsBusDevice is used with a generic type, but vfio::pci::Devic=
e
obviously always has a parent pci::Device.

> +
>      #[inline]
>      fn as_raw(&self) -> *mut bindings::pci_dev {
>          self.0.get()
> diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
> index 953e16735c6ed..e4e6e36a99d24 100644
> --- a/rust/kernel/pci/io.rs
> +++ b/rust/kernel/pci/io.rs
> @@ -158,6 +158,35 @@ fn as_view(self) -> ConfigSpace<'a, T> {
>      }
>  }
> =20
> +/// The index of one of the standard BARs of a PCI device.
> +///
> +/// # Invariants
> +///
> +/// The index is less than `PCI_STD_NUM_BARS`.
> +#[derive(Clone, Copy, Debug, PartialEq, Eq)]
> +pub struct StandardBarIndex(u32);
> +
> +impl StandardBarIndex {
> +    /// Creates a standard BAR index.
> +    ///
> +    /// Returns [`EINVAL`] if `index` is at least `PCI_STD_NUM_BARS`.
> +    #[inline]
> +    pub const fn new(index: u32) -> Result<Self> {
> +        if index >=3D bindings::PCI_STD_NUM_BARS {
> +            return Err(EINVAL);
> +        }
> +
> +        // INVARIANT: `index` was checked above.
> +        Ok(Self(index))
> +    }
> +
> +    /// Returns the index as an integer.
> +    #[inline]
> +    pub const fn as_u32(self) -> u32 {

I'd rather name this into_raw(). Also, most PCI functions use int instead o=
f
unsigned int I think.
