Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F5A606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN7CqhUT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 607B310E824;
	Mon, 28 Dec 2026 22:55:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7FE610E824
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:55:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7BBF9437F0;
 Mon, 28 Dec 2026 22:55:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687EE1F000DA;
 Mon, 28 Dec 2026 22:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798498505;
 bh=JpLaRLjP+ZMCnO6oerhK6u4aymmSs7EySiFeb5T2Vas=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hN7CqhUT9fKEWNMGIfZioycy74YWa0WxSGBkiGdFS2FgSuCTYthr4Xm2txuGBMSjD
 /seTynPt/TlleD2k54CWtkpSxgl3Iu2vG4o0RZgA8RX7rLMqIt0VcMZQ36I4AJx6rn
 Oi6lA/m5hizq//fQnc6LbedlzxvKMnE7IZv6oaJcXm5QV3q1geUCENtFk25onTG2KX
 Y2boZxi52RiasKjEGle3NwcbZmqpQWG7cUpxGNAG5VLL2x5IHDo1EQzm3YybxLQH9J
 gdiNexEaFlcdXy93ct3vhksS2ZkVrheJaLj/1XB+pywBIvJJ5dmDT+KDf9AuWdQs/S
 B/PaFOHoJF3XA==
Message-ID: <sashiko-outbox-290963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/7] rust: pci: require an enable guard for
 `set_master()`
To: "Maurice Hieronymus" <mhi@mailbox.org>,
 "Danilo Krummrich" <dakr@kernel.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>,
 =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 "Gary Guo" <gary@garyguo.net>, 
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Lyude Paul" <lyude.paul@maintainer.cc>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Lucas Costa" <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-b4-rust-pci-edu-driver-v6-3-b865661fb8b2@mailbox.org>
References: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
 <20261228-b4-rust-pci-edu-driver-v6-3-b865661fb8b2@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 22:55:04 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rust: pci: Send DeviceEnableGuard::drop() races with Core PCI
  state updates
--

commit d83e7a109fab23dc6fbb56a0a9e079dd5cd9fc5b
Author: Maurice Hieronymus <mhi@mailbox.org>

rust: pci: require an enable guard for set_master()

This commit requires a borrowed DeviceEnableGuard for the same PCI device
in Device<Core>::set_master() and updates nova-core and the SR-IOV samples
to pass their enable guards.

Link: https://lore.kernel.org/rust-for-linux/DLNQ5C9BTIAJ.1XEWLZ13TU1VF@ker=
nel.org

> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
> index 6ba92609a88ec..7b98a85d46f46 100644
> --- a/rust/kernel/pci.rs
> +++ b/rust/kernel/pci.rs
> @@ -875,10 +875,18 @@ pub fn enable_device(&self) -> Result<DeviceEnableG=
uard<'_>> {
>      }
> =20
>      /// Enable bus-mastering for this device.
> +    ///
> +    /// Returns `EINVAL` if `enable` belongs to another device.
>      #[inline]
> -    pub fn set_master(&self) {
> -        // SAFETY: `self.as_raw` is guaranteed to be a pointer to a vali=
d `struct pci_dev`.
> +    pub fn set_master(&self, enable: &DeviceEnableGuard<'_>) -> Result {
> +        if self.as_raw() !=3D enable.dev.as_raw() {
> +            return Err(EINVAL);
> +        }
> +
> +        // SAFETY: `self` is a valid device in core context, and `enable`
> +        // keeps this device enabled for the duration of the call.
>          unsafe { bindings::pci_set_master(self.as_raw()) };
> +        Ok(())
>      }
>  }

[Severity: Medium]
Can DeviceEnableGuard::drop() race with set_master() when a guard is dropped
outside a Core callback?

DeviceEnableGuard stores &'a Device<device::Bound>, which implements Sync, =
so
DeviceEnableGuard is Send + Sync.  Safe Rust code can move a guard into a
Mutex<Option<DeviceEnableGuard>> in Driver::Data and drop it from another
thread without holding device_lock:

CPU0 (off-Core)                   CPU1 (Core callback, device_lock held)
drop(guard1)
  pci_disable_device()
    atomic_dec_return(enable_cnt)
      -> 0
                                  enable_device()
                                    atomic_inc_return(enable_cnt) -> 1
                                    do_pci_enable_device()
                                  set_master(&guard2)
                                    __pci_set_master()
                                      PCI_COMMAND |=3D MASTER
                                      dev->is_busmaster =3D 1
    do_pci_disable_device()
      PCI_COMMAND &=3D ~MASTER      <-- races with __pci_set_master()
    dev->is_busmaster =3D 0         <-- data race on pci_dev bitfield

Neither pci_disable_device() nor __pci_set_master() holds a lock around its
PCI_COMMAND read-modify-write or dev->is_busmaster update.

Because is_busmaster:1 shares a 32-bit bitfield word in struct pci_dev with
flags such as msi_enabled and msix_enabled, concurrent writes are a data
race.  The device can also end up disabled with bus-mastering cleared while
guard2 is still live.

Restricting DeviceEnableGuard teardown to Core context (or tying it to an
unsafe embedding contract in Driver::Data like VfRegistration::new()) would
preserve the device_lock serialization that pci_set_master() and
pci_disable_device() rely on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-rust-pc=
i-edu-driver-v6-0-b865661fb8b2@mailbox.org?part=3D3
