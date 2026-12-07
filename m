Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F89606A687
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=K7rsRBcR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BNPEjvPO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4030F10EEC5;
	Mon,  7 Dec 2026 14:40:38 +0000 (UTC)
Received: from fhigh-b3-smtp.messagingengine.com
 (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B82F10EFDE
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 14:40:27 +0000 (UTC)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.stl.internal (Postfix) with ESMTP id CF96C7A02D4
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:40:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 09:40:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-type:content-type:date:date:from:from:in-reply-to
 :in-reply-to:message-id:mime-version:references:reply-to:subject
 :subject:to:to; s=fm2; t=1796654423; x=1796740823; bh=ZO/T37HLue
 p1JBLYItZurLGCgSYUdfgJ8ODBdW1jX64=; b=K7rsRBcRTrokubHaP28GpHw4I1
 vVhf7qdnYuI/9nQRLzDj6GCkpgjiyYSxoftDiewvAFSuRwdAci2E14Mt/DrFRycx
 bDIi19qjU58qJx1/1HXh0F+fVVDOHygy8P+a4vaStxKmQBooFtWNCMJLZ/wxNpNk
 43UkmMx8+hZLpiBbnLbIQKpRrND2Oo4GS9ut5QZ3d0Bpr2j3p5no9nRK7deAer4l
 mRaAi2MCyXWiyz4k/iDtG88gNR4ITIbdM9V1OA6xIVTgbk67OG4NsnJrwebhIcgM
 SrueSq0J7tVSKFvu74NGTsAHaf8r0KL78hgKockQzf4HKdntfselCsWMuwdw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1796654423; x=1796740823; bh=ZO/T37HLuep1JBLYItZurLGCgSYUdfgJ8OD
 BdW1jX64=; b=BNPEjvPOSFffsWiJWHznQ5kM3UYfTvWLUiRnw1J33uJiwhB/xSk
 F+n7pJLp+FAWjsFw2oAZ31ITLGebyILlEqZy3rRkNwQjaH26EoPoKzT+lbZ1HHtm
 8P6ad/9/qQVvj+vv3RjSgnnlGg8T2i8luAba3aIno0zNA2aGzZXL3roSCVxDAggM
 0FJWPDUFLxB9RnL20qNAlYPIybe9HyrFaWnL3GSqHZhd+X4NQ3glR+kj1653sTME
 BLLgpxZuRil004ohSu3V9WeiG7RQcfc86lhigsVMW+9BkGHV1nb3k1SyjwhPt0jJ
 eVBcIRaAQglJDD8aD3V2mhTTHaTk+sGg4YQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796654423; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:i1nrOKW3z6YEhk7Gj6vBnETT/ff7bXXYBLtYkVYc00NBAjf
 7+hO+7CiCtgYNs2sJPliaPSGOg7zEhghgNU0pEcJc0fwJeqDA06kRsWnO7v4DxQG
 eO1G8aMj2pPEJ1bDckdAp5d/UBaXcVFVEmxO/NBwmGKgEJBGSrbunvUuVrYHcm0f
 U/cJefV+rfAF8VqH+SEnbAD5lxC9mmuhmvS8/vva/2TEJ9HXzhrrr5DQ59vROKjf
 1xUe7+z2vtnbpuJe5gjzGg5gPMT4lY9LVSbPXT26S8BmLHN5O+2zADS0O1Ga0zuC
 XVKnryNjVVBIWiRxA5xi0RUWpe0j7M2xuN488lg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-disposition,content-type,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:Vn4+5htbNI97tH7lv2mxOvzGr4Vt80yxC8H+VJ7Uh24=:ZO/T37HLuep1JBLYItZurLGCgSYUdfgJ8ODBdW1jX64=;
X-ME-Sender: <xms:VsUWaxpXa3gtKAr-nRooIF-QspsCsyCOu65ZqKrzQ3m3O-6OwuR0qg>
 <xme:VsUWa_GDNo1JluE554UJi9emhr2FrEyJlDBzlDP5OR7lgw1KVPbIX7iPBTiRsLYhI
 g7YLPIrs-EycxKDHmXjdUXQzpqVh9uJvFHJVd8FOaXiAbcPPLkalGFY>
X-ME-Received: <xmr:VsUWa87Z3QowQea4ooaX3_5OSETi-4GuXescUPoMrPtzH-a5To3p4X_WHAEzQj-s3Ljq3d-JA9g-U6kExmf8gV9MrTPaTKczGQ>
X-ME-Proxy-Cause: dmFkZTFSAEkWQRC6BL4bMyUQalrCYBnd0HxRf5HBWxeDh+lX7DEm3a5S2/TixeRzaqhPpK
 mRwWXDp9AqssCpU6hYVQbemW6qvqmRagHfsIn/dWwmoki5uhGyIYcrBAjiu5hYNE+ibwoj
 Dv9gN2L/Ks46xBxC8koHJr2zTttVtKKDZDQSiUcgkUcSgheLkP+g9pMlVp/uklDhDQfVPr
 mJQx8vjaY4truwUDDEGJc/Fq/5yIxSGtbyRq6MH8/J3Z5MekWEPi97QCODn/6HCkTgUJww
 0QKsPkyg9szWkw/n4eSUeOyDl4DoYcFq8BO+SCubmtSqd7ta7NVz8zl9M8kHUxYLgj77MK
 1DUfvU76biMVP+thP7N3ZD3iAwtc4+tS76pVl3cnnI4NdgmWqlK+aJB6LO4myhg3mnBWZz
 ym+C9a0LqyxuLa2k3StNfvb/FSo93XJXnLBof4slm6ltxcT4oIwtzvHbxn3+e+q0GCq0ul
 WPrNBK7h9QF4H7lMv6AIiv0ynl86KRsDUZLyFH5Id3cwMfyugiS6hO8wndWSZKYNuwkkwA
 MpjPfZ6EEcDUMLif9HPcRGt9VTtCyLP7bRfY2ZWrkBk8F0Hq8izCSUMRwscVP8hEzE6Jnf
 y8E4E1Dt52tznu5/tBTq+mQe6QeRfeuwjkGr65cDHFbp83hpT+i22GPiF1xw
X-ME-Proxy: <xmx:VsUWa6D_rri46v8c4ITBQtiEU9vqifrzfbWvNJNdE32iE8fQ09mNOA>
 <xmx:VsUWa3Tj9msMbiE1YzECn0-LIGRKy2GeGZ-P6fB6tt48kg_up9VSJg>
 <xmx:VsUWa6erxaIFn1qh3ocI4oUUnVL53bxByI41CT2i_Z04wi5FpfcBsw>
 <xmx:VsUWawTRVPMUUNhuCwUayvyBtvtpIROEX9S_WWKFGN1QIqFT3lj_tw>
 <xmx:V8UWa3LPmSIuCHHviNDpPLI7DfuakAgJlMXYjf-l0-xB9Z4jIXcvEQqe>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 09:40:21 -0500 (EST)
Date: Mon, 7 Dec 2026 15:40:19 +0100
From: Janne Grunau <j@jannau.net>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Asahi Lina <lina+kernel@asahilina.net>,
 Lyude Paul <lyude@redhat.com>, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH] rust: drm: gem: validate the object type when looking up
 a handle
Message-ID: <20261207144019.GA998229@robin.jannau.net>
References: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:47:14PM +0800, Shengqiang Zeng wrote:
> The GEM handle table belongs to a drm_file and can contain objects
> allocated by the C helpers as well as Rust objects. The shmem allocation
> operations expose drm_gem_shmem_dumb_create() and
> drm_gem_shmem_prime_import_sg_table(), which can create plain C shmem
> objects. Looking up such a handle and converting it to the driver's Rust
> object type interprets memory beyond the C allocation as Rust fields.

This is addressed in my "Fix import of dma-buf buffers as DRM GEM shmem
objects" series [1] by avoiding creating GEM objects by C helpers. With
the gem shmem Object in the Rust bindings allowing C allocated objects
is fundamentally broken.

> Check the free callback before converting a lookup result to Self, and
> release the lookup reference if the object belongs to another
> implementation. Require both sealed IntoGEMObject implementations to
> provide this check and document the pointer validity requirement.

lookup_handle() is not the only place where such check would be needed
in current upstream. I don't think the simple check for valid objects
would work for prime imported DMAbufs. So avoiding with C helper
allocated GEM objects in the first place is preferable.

Janne

Link: https://lore.kernel.org/rust-for-linux/20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net/ [1]
