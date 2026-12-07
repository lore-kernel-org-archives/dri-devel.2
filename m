Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C64B606A335
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjlI0314
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 732AD10E5BD;
	Mon,  7 Dec 2026 15:58:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAA2510E5BD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:58:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6AF1741462;
 Mon,  7 Dec 2026 15:58:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44A01F00936;
 Mon,  7 Dec 2026 15:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796659094;
 bh=Gn919W6KL1goFRDIb/e1hAS03pivfcI5TgvvgZdXWgA=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=ZjlI0314iW1lMXemdZIKiYpkLezSgOIenZfQO67JdAHrB+zJuChBXLSDKwWhyzBDi
 UlitgtBxr71p03BHOmuzB3tiO5y9DtGUI3uEb7+4UXNJOeoiCIqvgc0KOp0x9qHMF3
 HZWTXBCinvjK97971IYkn0yd1RK7DeCwYPf0MhLjunseDvJZPMAI1LHdC7nEYsbrg3
 6R0E39ccClNFMWQ3RmZ6HmpzEh7gnxAD4Aef4gUdXdY/j5mfU1+v87sRAw5XYxpatP
 cAyrGWgixp0B4Jqa4/zHRmK3EitNOrqcTjsyGwNCSX/6T93gRgrD5Kgd9EKgCnm0ml
 5bp8SKUeyBuwg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 16:58:04 +0100
Message-Id: <DNEMHOUF4F6Z.3EZ8AAA26YW9@kernel.org>
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>,
 <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <jhubbard@nvidia.com>, <ecourtney@nvidia.com>, <cjia@nvidia.com>,
 <smitra@nvidia.com>, <kjaju@nvidia.com>, <alkumar@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
To: "Gary Guo" <gary@garyguo.net>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
 <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>
 <DNELYPQW9PSO.R54RDG8332UH@kernel.org>
 <DNEM4DWRHNGF.3GR53MYIVPCR4@garyguo.net>
In-Reply-To: <DNEM4DWRHNGF.3GR53MYIVPCR4@garyguo.net>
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

On Mon Dec 7, 2026 at 4:40 PM CET, Gary Guo wrote:
> On Mon Dec 7, 2026 at 3:33 PM GMT, Danilo Krummrich wrote:
>> On Mon Dec 7, 2026 at 2:51 PM CET, Gary Guo wrote:
>>> On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
>>>> +/// The registration of a VFIO PCI variant device.
>>>> +///
>>>> +/// Owns both the VFIO device reference and the registration data, ty=
ing
>>>> +/// resource lifetimes to the PCI binding scope `'a`. The device is r=
egistered
>>>> +/// on construction and unregistered when the `Registration` is dropp=
ed.
>>>> +pub struct Registration<'a, T: Operations> {
>>>> +    dev: ARef<Device<T>>,
>>>> +    reg_data: Pin<KBox<T::RegistrationData<'a>>>,
>>
>> This should just be T::RegistrationData<'a> and Registration should be
>> #[pin_data].
>>
>>>> +impl<'a, T: Operations> Registration<'a, T> {
>>>> +    /// Allocate a VFIO PCI device for `pdev` and register it with it=
s callback data.
>>>> +    ///
>>>> +    /// Returns [`EINVAL`] if the PCI driver bound to `pdev` does not=
 manage DMA ownership, or if
>>>> +    /// it provides an SR-IOV configuration callback, which this abst=
raction does not support.
>>>> +    ///
>>>> +    /// # Safety
>>>> +    ///
>>>> +    /// The returned `Registration` must be stored in the bus device =
private data of the driver
>>>> +    /// bound to `pdev`, and must not be leaked: it has to be dropped=
 while that driver is being
>>>> +    /// unbound from `pdev`, or when its probe fails.
>>>> +    pub unsafe fn new(
>>>> +        pdev: &'a pci::Device<device::Core<'_>>,
>>>> +        reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
>>
>> This could also be a generic error E.
>>
>>>> +    ) -> Result<Self> {
>>
>> This should return impl PinInit<Self, Error> where Error: From<E>.
>>
>>>> +        if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_co=
nfigure() {
>>>> +            return Err(EINVAL);
>>>> +        }
>>>> +
>>>> +        let dev =3D Device::<T>::new(pdev)?;
>>>> +
>>>> +        let reg_data: Pin<KBox<T::RegistrationData<'a>>> =3D KBox::pi=
n_init(reg_data, GFP_KERNEL)?;
>>>
>>> Eh, why does this need to be boxed? Actually, why do we need to allocat=
e
>>> separately at all? Couldn't `Device` just hold the registration data by=
 itself
>>> instead of having to hold a pointer?
>>
>> Yeah, it shouldn't be boxed, but it also shouldn't live in Device. We do=
 access
>> T::RegistrationData via Registration (see below),
>
> If it's part of the device we could also access it via the device.

It would involve unsafe code though.

>> plus the registration data's
>> lifetime is better represented by Registration having explicit ownership=
.
>
> True, but we also don't have unpublishing methods so the `Device` will al=
ways
> have a reference to the registration data, so whether having a dangling
> reference in the `Device` or having already-dropped-data in `Device` does=
n't
> look like a big difference to me.

In this aspect it is not a big difference indeed, but since you agree that =
it
better represents the lifetime, is consistent with other implementations (e=
.g.
DRM), and saves an allocation, let's keep it in Registration.

> The only mechanism that prevents `DeviceBase::open` from touching
> `RegistrationData` is the assumption(?) that it won't be called after
> unregistration?

This is guaranteed by the subsystem, we could theoretically represent this
invariant with a trait, e.g.

	trait RegisteredContext: DeviceContext {}

but that seems overkill as other than in DRM it would mostly serve a
documentation purpose.

>>>> +    /// Prepare the variant driver's state for a PCI reset.
>>>> +    pub fn reset_prepare(&self) {
>>>> +        T::reset_prepare(&self.reg_data);
>>>> +    }
>>>> +
>>>> +    /// Complete the variant driver's state update after a PCI reset.
>>>> +    pub fn reset_done(&self) -> Result {
>>>> +        T::reset_done(&self.reg_data)
>>>> +    }
>>>> +
>>>> +    /// Signal the VFIO error interrupt and return the PCI recovery r=
esult.
>>>> +    pub fn error_detected(&self) -> pci::ErsResult {
>>>> +        // SAFETY: This owner keeps the initialized VFIO core device =
alive.
>>>> +        let result =3D unsafe { bindings::vfio_pci_core_aer_err_detec=
ted(self.dev.as_raw()) };
>>>> +        // The VFIO PCI core only returns results `pci::ErsResult` re=
presents.
>>>> +        pci::ErsResult::from_raw(result).unwrap_or(pci::ErsResult::No=
ne)
>>>> +    }
>>>> +}

