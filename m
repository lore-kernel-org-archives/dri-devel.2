Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5820606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKcPuTLT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4845D1129F4;
	Wed, 16 Dec 2026 15:00:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEB3A1129E0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:00:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D1CA662868;
 Wed, 16 Dec 2026 15:00:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A401F01566;
 Wed, 16 Dec 2026 15:00:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797433205;
 bh=GoSqRclEk9L975ouIwvgJe3R1NLyBGuuDgIXk3JlDg4=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=lKcPuTLTv9JIFBGfdBTaxGAQYdAkzMEzQunRH2ojRz1ZhU0c7N8QyA7k7jeDNxUat
 LkBht+EoiP7PNc5TylLbFrtkJgWlc62MI4Jldp2vgrwzDvNg6eNunUk5HoOCo1YNFe
 NmEQymHeXFXgpjqCnhpFfLIMcOSwmYC/uOL8okx9q8/3Rlz7cfPa5aVHBJt5YPcte1
 nh/Rns3QX9s408aKKmRzsUt2newzsr1DuWWxlcfcbAAMb6Yb5wud+s4+Ji8hpYJVbD
 I09vIENjmnn0Oi38aSJ/xOxFGMGSexbhZAKmOOfJKhbVk86Ak9rxSExUKex3gWoGIB
 PvK7JYs00uXeg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 15:59:59 +0100
Message-Id: <DNM8W4HR1LD5.2ZMJL2C7XTJGH@kernel.org>
Subject: Re: [PATCH 6/7] rust: drm: add bridge producer abstractions
Cc: "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 "Gary Guo" <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Rob Herring" <robh@kernel.org>, "Saravana Kannan"
 <saravanak@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Igor Korotin" <igor.korotin@linux.dev>,
 <rust-for-linux@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <luca.ceresoli@bootlin.com>
To: "Albert Esteve" <aesteve@redhat.com>, "Maxime Ripard" <mripard@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-6-6d6239c260c0@redhat.com>
 <ayJZZTkXJJR-2kD1@houat>
In-Reply-To: <ayJZZTkXJJR-2kD1@houat>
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

On Wed Dec 16, 2026 at 10:55 AM CET, Maxime Ripard wrote:
>>  impl Bridge {
>> +    /// Allocates and initialises a new bridge, together with its drive=
r
>> +    /// data.
>> +    ///
>> +    /// The bridge is allocated with `devm_drm_bridge_alloc()` semantic=
s: the
>> +    /// initial reference count is dropped when `dev` is unbound, and `=
T` is
>> +    /// dropped at that point too. Use [`Registration::register`] to ad=
d the
>> +    /// bridge to the global bridge registry.
>> +    pub fn new<T: BridgeFuncs>(dev: &Device, data: T, type_: ConnectorT=
ype) -> Result<ARef<Self>> {
>> +        // SAFETY: `dev` is valid by its type invariants;
>> +        // `BridgeFuncsVTable::build()` returns a valid, static
>> +        // `drm_bridge_funcs` pointer.
>> +        let container =3D from_err_ptr(unsafe {
>> +            bindings::__devm_drm_bridge_alloc(
>> +                dev.as_raw(),
>> +                core::mem::size_of::<BridgeContainer<T>>(),
>> +                offset_of!(BridgeContainer<T>, bridge),
>> +                BridgeFuncsVTable::<T>::build(),
>> +            )
>> +        })? as *mut BridgeContainer<T>;
>> +
>> +        // SAFETY: `container` is a valid pointer to the block allocate=
d by
>> +        // `__devm_drm_bridge_alloc`, whose `data` field has not been
>> +        // initialised yet.
>> +        unsafe {
>> +            core::ptr::write(
>> +                core::ptr::addr_of_mut!((*container).data),
>> +                ManuallyDrop::new(data),
>> +            );
>> +        };
>> +
>> +        // SAFETY:
>> +        // - `dev.as_raw()` is a pointer to a valid and bound device.
>> +        // - `container.cast()` is a valid pointer to the initialised
>> +        //   `BridgeContainer<T>`.
>> +        to_result(unsafe {
>> +            // `devm_add_action_or_reset` calls `drop_bridge_data` on f=
ailure,
>> +            // so `data` is dropped even if this registration fails.
>> +            // Registering after `__devm_drm_bridge_alloc` ensures devr=
es LIFO
>> +            // order: `drop_bridge_data` runs before the initial bridge
>> +            // reference is dropped, and thus before the container is f=
reed.
>> +            bindings::devm_add_action_or_reset(
>> +                dev.as_raw(),
>> +                Some(drop_bridge_data::<T>),
>> +                container.cast(),
>> +            )
>> +        })?;
>
> I don't think that's correct. In their data, bridges might have two
> different types of data: the ones used related to their underlying
> device (clock, interrupts, etc.), and the ones to make the DRM driver
> work (things like mutexes, workqueues, timers, connectors possibly,
> etc.)
>
> The two kinds have different lifetimes. The device ones indeed need to
> be dropped when the device goes away and their access gated by
> drm_bridge_enter()/_exit(). But all the "framework" ones need to remain
> there and be dropped only when the last refcount to the bridge is
> dropped.

Yes, there's two lifetimes that need to be decoupled. The lifetime of the c=
ore
data structure and the lifetime of the associated private data of the drive=
r.

The core code should take care of this by synchronizing core callbacks that
provide access to the associated driver's private data, such that they can'=
t
reach the driver anymore after the bridge is removed.

As Maxime mentions, drm_bridge_{enter,exit}() and drm_bridge_unplug() shoul=
d be
used for this. Currently, the C code leaves this synchronization to individ=
ual
drivers, but eventually it should be done by the subsystem, as this is a co=
re
lifetime constraint of the kernel's driver model.

In terms of implementation details, please have a look at how the driver mo=
del
is implemented in Rust. I.e. we use Rust's native lifetime and ownership mo=
del
to represent the corresponding constraints given by the driver mode.

The implementation of the drm::Registration [1] should provide a good refer=
ence
for that. I also recommend my Kernel Recipes talk [2] from this year, where=
 I
also talk about how this compares to the options we have in C to express th=
is,
and the follow-up from LPC [3].

(Sorry for having to reference talks, I'm also working on a document to
summarize everything; I hope to get to it when things cool down a bit towar=
ds
the end of the year.)

Thanks,
Danilo

[1] https://rust.docs.kernel.org/kernel/drm/driver/struct.Registration.html
[2] https://kernel-recipes.org/en/2026/schedule/enforcing-device-driver-lif=
ecycle-rules-at-compile-time/
[3] https://youtu.be/3A2vGbc_rxs?t=3D672
