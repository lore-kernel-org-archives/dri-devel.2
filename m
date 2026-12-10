Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C60606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTtvLnXH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5700C10E3DE;
	Thu, 10 Dec 2026 23:01:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9500410E71A
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:01:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 46EFC45514;
 Thu, 10 Dec 2026 23:01:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841F41F0092B;
 Thu, 10 Dec 2026 23:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796943692;
 bh=egDrYaT9eKOwFAYV6hrYohc8Edsq9qir9RlAH6bHE3Q=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=TTtvLnXHPT/L6hLVMTaAuSCMcxw9BBs2piNSpTKD9RR8peSsaCbMpIG9ok0N9wdBM
 SwxOE2l4gIiQOxQX6R/vDSMqTdqWlt5J9RzZWwpAevD26RwctIdV8EpK55p6RD3UDC
 nNTrhXNNICuM27OTfjL3LtnZoO8gF8KoGp/UDxe0RAM+YyBpNcqAKxxJfXayFoiMmA
 p0kZVXKl74UCFtWBXw22XZ3Oz6aTY0FGWmoHXiPDD8L9NHooLBYqVXr9clGPuarUFU
 uAB24VgQyD3UpXSonf3Bggj1+P0OLzmiDaCSP4AIUHWx9bX25gEeqHj9aGF0Y+wPUe
 QPpN+xiyN2lsQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:01:22 +0100
Message-Id: <DNHFDFAPNFQ3.A06BYZA8L3S4@kernel.org>
Subject: Re: [PATCH v6 6/7] rust: vfio: add PCI variant driver abstractions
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
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-7-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-7-xinmengs@nvidia.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> +impl<'a, T: Operations> Registration<'a, T> {
> +    /// Allocate a VFIO PCI device for `pdev` and register it with its c=
allback data.
> +    ///
> +    /// Initialization fails with [`EINVAL`] if the PCI driver bound to =
`pdev` does not manage
> +    /// DMA ownership, or if it provides an SR-IOV configuration callbac=
k, which this abstraction
> +    /// does not support.
> +    ///
> +    /// # Safety
> +    ///
> +    /// The returned initializer must be run with `pdev`'s device lock h=
eld on the current

We can avoid this safety requirement, see below.

> +    /// thread. If initialization succeeds, the `Registration` must rema=
in in the bus device
> +    /// private data of the driver bound to `pdev` and be dropped with t=
hat lock held, during
> +    /// unbind or probe failure. It must not be leaked. Discarding the i=
nitializer without
> +    /// running it is permitted.

Please drop " Discarding the initializer without running it is permitted.",=
 it
is not a safety requirement.

> +    pub unsafe fn new<E>(
> +        pdev: &'a pci::Device<device::Core<'_>>,

If we name this lifetime we can use it to constrain the initializer.

> +        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
> +    ) -> impl PinInit<Self, Error>
> +    where
> +        Error: From<E>,
> +    {
> +        // Capture the bound reference without retaining `Core`'s callba=
ck brand. Running the
> +        // initializer still requires the lock stated in the safety cont=
ract.
> +        let pdev: &'a pci::Device<device::Bound> =3D pdev;

This is not needed, as we can capture the pci::Device<Core<'_>> in the
initializer.

With the diff below applied, this looks good to me!

diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
index 9da50b191a83..1915a482a3d2 100644
--- a/rust/kernel/vfio/pci.rs
+++ b/rust/kernel/vfio/pci.rs
@@ -853,22 +853,17 @@ impl<'a, T: Operations> Registration<'a, T> {
     ///
     /// # Safety
     ///
-    /// The returned initializer must be run with `pdev`'s device lock hel=
d on the current
-    /// thread. If initialization succeeds, the `Registration` must remain=
 in the bus device
-    /// private data of the driver bound to `pdev` and be dropped with tha=
t lock held, during
-    /// unbind or probe failure. It must not be leaked. Discarding the ini=
tializer without
-    /// running it is permitted.
-    pub unsafe fn new<E>(
-        pdev: &'a pci::Device<device::Core<'_>>,
-        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
-    ) -> impl PinInit<Self, Error>
+    /// If initialization succeeds, the `Registration` must remain in the =
bus device private data of
+    /// the driver bound to `pdev` and be dropped with that lock held, dur=
ing unbind or probe
+    /// failure. It must not be leaked.
+    pub unsafe fn new<'core, E, I>(
+        pdev: &'a pci::Device<device::Core<'core>>,
+        reg_data: I,
+    ) -> impl PinInit<Self, Error> + use<'a, 'core, E, I, T>
     where
+        I: PinInit<T::RegistrationData<'a>, E>,
         Error: From<E>,
     {
-        // Capture the bound reference without retaining `Core`'s callback=
 brand. Running the
-        // initializer still requires the lock stated in the safety contra=
ct.
-        let pdev: &'a pci::Device<device::Bound> =3D pdev;
-
         try_pin_init!(Self {
             dev: {
                 if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov=
_configure() {
