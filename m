Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01193606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/lZ6lYn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41DD310EC3E;
	Tue, 29 Dec 2026 21:56:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BF9910EC3E
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:56:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8527860626;
 Tue, 29 Dec 2026 21:56:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2741F000DA;
 Tue, 29 Dec 2026 21:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798581372;
 bh=9VS4e8Gd4JDkyzV+GRpIGdTvRWZj9l4GhgtVIuqGse0=;
 h=Date:From:To:Cc:Subject:In-Reply-To;
 b=X/lZ6lYnKqUwtSv80DJKCma+uM8+5n4cNhggazkPv0Sh07sr6zhxNdhxWOk8OlOxa
 x0Z8X990/36Y5GOkXb4/TbwwFWn0S3wfO0f52kgA/rOUru8rkcewCthRN/UFyEZ5He
 dMfdzzSmtKHj5fVpiCoXcW8YUyv0aq86eUSCnq9DGFZ2x1/YIl1LBDiupXEgEx1cdX
 QNUexXu9XHjIGUApjEl6CYKNNpTGF3xuOk7QV9EBCfDANF9Qqyi+IYZ6OmZEcDA8qr
 1pe23auxIkSZneRBEnwdWhgIYUdW50LalTK+qcqNdLWs9pUNaEwftzQgkaIW40+8cH
 JA/zfwX9qAFBg==
Date: Tue, 29 Dec 2026 15:56:11 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Maurice Hieronymus <mhi@mailbox.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Lyude Paul <lyude.paul@maintainer.cc>, John Hubbard <jhubbard@nvidia.com>,
 Lucas Costa <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v6 4/7] PCI: Add QEMU vendor ID
Message-ID: <20261229215611.GA394772@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-b4-rust-pci-edu-driver-v6-4-b865661fb8b2@mailbox.org>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 11:44:02PM +0100, Maurice Hieronymus wrote:
> QEMU's emulated PCI devices that predate its Red Hat vendor IDs (stdvga,
> bochs-display, edu) use vendor ID 0x1234. It is not registered with
> PCI-SIG, but it is a de-facto QEMU ID matched by more than one driver:
> `drivers/gpu/drm/tiny/bochs.c` open-codes it, and the Rust EDU sample
> needs it too.
> 
> Add `PCI_VENDOR_ID_QEMU` so these drivers can share the definition.
> 
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Suggested-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>

Acked-by: Bjorn Helgaas <bhelgaas@google.com>

> ---
>  include/linux/pci_ids.h | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
> index 0d02251843e3..6e9498a85dac 100644
> --- a/include/linux/pci_ids.h
> +++ b/include/linux/pci_ids.h
> @@ -1755,6 +1755,8 @@
>  #define PCI_DEVICE_ID_3DFX_VOODOO3	0x0005
>  #define PCI_DEVICE_ID_3DFX_VOODOO5	0x0009
>  
> +#define PCI_VENDOR_ID_QEMU		0x1234
> +
>  #define PCI_VENDOR_ID_AVM		0x1244
>  #define PCI_DEVICE_ID_AVM_B1		0x0700
>  #define PCI_DEVICE_ID_AVM_C4		0x0800
> 
> -- 
> 2.56.1
> 
