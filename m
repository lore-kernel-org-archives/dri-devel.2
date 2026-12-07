Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BA3606A680
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ3fCBWw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 906F410F6E6;
	Mon,  7 Dec 2026 22:21:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E75910F6FD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 22:21:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5418E6231A;
 Mon,  7 Dec 2026 22:21:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238151F00A06;
 Mon,  7 Dec 2026 22:21:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796682109;
 bh=WZ874SvvbFyYAW0m7Uf5gHpobo0HMNSAqQxAIZB7Bpc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MQ3fCBWw2ZyGM/v39BnC3ft2UbJu36tyfwZpLkSwu5nWhUQhx2Bzrzi7KYDnWhHBC
 5R1esospnkDM3gyZ9fFxbq5Ay/qFlZROBpXDs+xuh2wmGfL86r+46pN9nz8ES3WU9k
 Rc/XWDXEbURqxT4BYO6ZTGDMzbUAQ770NTINmPmIZ8FlcLwrPh3snwe3csa8ZsYByx
 SwQl8cWMAAiFy6+BAqIHEF2ROcPVVNYmY1cMoKN1A4GcbZwXy99Y6544b5oA7RHIah
 cFy0zLKZj/54BL6eiLlWod/DFw4ayY72yoYMuCgfZ+0EgaQEMvNOIlPRpWjHstHENQ
 XdC48pM/OMORA==
Message-ID: <sashiko-outbox-255271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 19/34] gpu: nova-core: gsp: factor out NVKV payload
 conversion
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
 dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <6b06563ca0ad147daa5e47bc6eb5c7a6336aae04.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <6b06563ca0ad147daa5e47bc6eb5c7a6336aae04.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:21:46 +0000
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
- [Low] gpu: nova-core: nvkv_words() takes raw slices instead of
  MessagePayload
--

commit 90f643c0ec6a05176d6731ea09e2780e0962ff18
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: gsp: factor out NVKV payload conversion

This commit extracts the NVKV byte-to-word conversion helper nvkv_words()
into the gsp::nvkv module, makes gsp::nvkv pub(crate), and updates
GspStaticInfo::read() to use it.

> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova=
-core/gsp/commands/gmc.rs
> index 6174e9bd1f063..01d83bb66da1e 100644
> --- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs

[ ... ]

> @@ -146,16 +147,7 @@ impl MessageFromGsp for GspStaticInfo {
>      fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
>          let bytes =3D payload.flush_into_kvec(GFP_KERNEL)?;
> =20
> -        let chunks =3D bytes.chunks_exact(size_of::<u64>());
> -        if !chunks.remainder().is_empty() {
> -            return Err(EINVAL);
> -        }
> -        let mut words =3D KVVec::with_capacity(chunks.len(), GFP_KERNEL)=
?;
> -        for chunk in chunks {
> -            // `chunks_exact` yields slices of exactly `size_of::<u64>()=
` bytes.
> -            let word =3D chunk.try_into().map_err(|_| EINVAL)?;
> -            words.push(u64::from_le_bytes(word), GFP_KERNEL)?;
> -        }
> +        let words =3D nvkv_words(&bytes, &[])?;
> =20
>          let decoder =3D Decoder::new(&words, UnknownKeyPolicy::Ignore);
>          let mut schema =3D KBox::init(GspInitResponseSchema::init(), GFP=
_KERNEL)?;
> diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gs=
p/nvkv.rs
> index f81a9e60d89cd..5887a61af02af 100644
> --- a/drivers/gpu/nova-core/gsp/nvkv.rs
> +++ b/drivers/gpu/nova-core/gsp/nvkv.rs
> @@ -20,11 +20,40 @@
>  use kernel::{
>      alloc::ArrayVec,
>      bitfield,
> -    num::Bounded, //
> +    num::Bounded,
> +    prelude::*, //
>  };
> =20
>  use crate::bounded_enum;
> =20
> +use crate::sbuffer::SBufferIter;
> +
> +/// Joins the two halves of a wrapped payload into the `u64` words an NV=
KV stream is made of.
> +///
> +/// # Errors
> +///
> +/// - `EINVAL` if the combined length is not a whole number of words.
> +/// - `ENOMEM` if the buffer cannot be allocated.
> +pub(crate) fn nvkv_words(payload_0: &[u8], payload_1: &[u8]) -> Result<K=
VVec<u64>> {
> +    const WORD_SIZE: usize =3D size_of::<u64>();
> +
> +    // Each byte slice is at most `isize::MAX` bytes, so their sum fits =
in `usize`.
> +    let len =3D payload_0.len() + payload_1.len();
> +    if len % WORD_SIZE !=3D 0 {
> +        return Err(EINVAL);
> +    }
> +
> +    let mut words =3D KVVec::with_capacity(len / WORD_SIZE, GFP_KERNEL)?;
> +    let mut bytes =3D SBufferIter::new_reader([payload_0, payload_1]);
> +    for _ in 0..len / WORD_SIZE {
> +        let mut word =3D [0u8; WORD_SIZE];
> +        bytes.read_exact(&mut word)?;
> +        words.push(u64::from_le_bytes(word), GFP_KERNEL)?;
> +    }
> +
> +    Ok(words)
> +}

[Severity: Low]
Should nvkv_words() take &mut MessagePayload (or a generic &mut SBufferIter)
directly instead of raw (&[u8], &[u8]) slices?

MessagePayload is already a two-slice SBufferIter, and nvkv_words() wraps
its arguments right back into one.  Taking raw slices forces callers like
GspStaticInfo::read() to flatten payload into a temporary KVec via
flush_into_kvec() and pass &[], causing an extra allocation and double copy.

Accepting &mut MessagePayload (or &mut SBufferIter) directly and reading
8-byte words until empty would avoid the intermediate allocation and copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D19
