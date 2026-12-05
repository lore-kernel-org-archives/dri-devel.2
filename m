Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B76606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 13:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=dcgfke5a;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=marvM/lb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C5CF10E030;
	Sat,  5 Dec 2026 13:35:33 +0000 (UTC)
Received: from fout-b1-smtp.messagingengine.com
 (fout-b1-smtp.messagingengine.com [202.12.124.144])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FBCF10E20E
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 13:35:22 +0000 (UTC)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfout.stl.internal (Postfix) with ESMTP id 258461D00153
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:35:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-03.internal (MEProxy); Sat, 05 Dec 2026 08:35:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-type:content-type:date:date:from:from:in-reply-to
 :in-reply-to:message-id:mime-version:references:reply-to:subject
 :subject:to:to; s=fm2; t=1796477718; x=1796564118; bh=bow8cCrEut
 xypzY3Rmmt+lWoDuE2bLvEX3UBsqqMeuM=; b=dcgfke5aY07+XojZdUjFmXSUsk
 MaK/YLUJ93UFWj2d+7lgP/NKhJuZbaz/IQnyMttNeYH9TYrJ2hdMDr3tDRGKxfQ9
 n7y7GW8n17PYjyXY6J4eoXVq1w+6e6stBqWYnkeNQw6p2loq9K6oyVtbcdz461eD
 sSovdc/AoVJJhooF7EhN0L6KU5uk47PIoNzRoxMRlt2j8pZz36itxdJruJj3nnlV
 9RAcOPhxYdr2rE1VIwXdKZ8gwogOmFqjiPaHbnob7pqtavqU4LoL2X0RpG9gz9tN
 nI2BOEZvSsP2jN+8rq8mkQuCWQJF+U+v+I+1HE6lRuzuCoGJDuVTMIfL5hBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1796477718; x=1796564118; bh=bow8cCrEutxypzY3Rmmt+lWoDuE2bLvEX3U
 BsqqMeuM=; b=marvM/lb7qdT9aQUC+5ChfOzd4j/HcFyetgkNw28G27GNMuM48b
 vxXzlcwmgmKXmKpu0Epw4MssGxdUUtQwrfkGyTiGSZyI0HQ59hFhEsMnWPzvfGKf
 7HCoF6OU1ZYcPGGZI5o2/VSXaO8q93rUdEiLt5XRIcfQ/kQSplYGApttqNInrY1l
 oUUE6G1s03ElSbhpn6/yRIMX0T8H6azI9OGCtaRJfFpjl+EFOXgCZDdvgV2mQT8N
 8Npp30opqLXY7qvW/EnijhIu+yjPml5ENyBXAqJdPUyeQ4dHGYXI9apOIsYmYblb
 31MRIaIxgwmTj3v/5ApJ+4f2St8QwOOX8Bg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796477718; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:zzIB145EP6yEECk/4wsQ3FEzUn2WwFjZnOi3rxVOYJUenpf
 AK/x4UNIOMaXaUKELmbKI+xT61MWRma8Ly4RqaIy4htjjDTzJdvFzOf3dcYOrV/v
 8lAarK8PORKl1PwbnL1C5bzwwOjXocse4UeNu36CC/kIMgwrjhFWGXJAh76Al6dF
 LocN/Kus1IbUZipDfJvOrY6G9FGgv9PqBkH/LE6Mgv6m5LoiC+p9NcYchc24QQ8z
 ad00VlFs+GHk4m5BsyjlHi6nUeAXxgxxCT6TknWvk1YjUtr7Rwosb7JQLtpCynbm
 AuW7tQ8lQdp+p5nXqaSNVixByaUgN8SAziy4eeA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-disposition,content-type,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:5H5isMUXK2jd+ukemwESaoLCGvJc6c/SoCFIPGK+Fag=:hNfRDQfcGFkfd5LZo34wT2bkLXOKWEXuP9IdrOd2/Rw=;
X-ME-Sender: <xms:FRMUa2BExBmcWCZmNe1BERqhzmPOKGl5OK9eI4hfgySB5UTML4betQ>
 <xme:FRMUaxkUMH4chlruLMwhe-fl5oPa0aQ-4VZW72kSLSPwhG7JPXYmty78aSiohqSvb
 vvXDanMzzlNSpUTFyHi16sKyGXiABRgA2isMnLSLNkjYMNdPTLD_A67>
X-ME-Received: <xmr:FRMUa8jZGlhINaVlGoeuMzkdUmOggGGv1RDUe9S2anpe-QYl5FUO57_wG8R_4FbiJxUG0jqqr_72uZfAzds5u4d0VVNQSAt8EAk>
X-ME-Proxy-Cause: dmFkZTF9UUIqC5gWrL2tS8pLAmAx+rzSoJdnxQZP/wqXu0TxvTPnurgvcCnkOiEhKQCt3V
 qVD6DA/NTvEsXUipEE0oCnWXJcL5O3IO7gWAq/q7Pyud/ReLM9Sc6khoVR/9Yx14oY5nCI
 Mz53/+tod9/RXvHYGrMl58DJS/saQJutEOLzC40uyXw8Z3OwGImaw9VVhFuqM0D1fgfcVw
 8+qxvlCH9bxhhqtMXelfSs5IQApoTZbXV4sMw4qvP0q8NDkj0eSOjHsDIdEfz58flgWTTg
 CFHM7KwvmT+3gA7oqH5rj2LVhoaUlGHVfunk2rXIad/6ZJlOkEhuKtzM+tasq+8a36XXYM
 g64+G/u6Nrb7heGtQB/X3Z2eSAtTLNm62zlr8BkFJcsgBej0AlZLLz8HrE5AZbQkaloBZl
 mtHLdf9UOCLAo3xx9iqnwssUPIhaIhXKOyw2dqTSvXdNKysH5W8rKZMLcMUXxppIh2DKe/
 P9fq1/Um6Rbx/3wYZ7xHF95RsAK/JAlx6EIeE1uuR4eMlH26TFWIef4ypoRJOXRARI2Egl
 IkiKEfbXeZXMdM3YcPHVsWfFpYVeanJou5WJ32+SHIJPfEFU/SYapguml4lGj2ZKGAZIkE
 s5UL32NdmO898q84d46KzaF5QXn5cAOli1eAJn7gS/rAHUSBj/9MUPQ61DdA
X-ME-Proxy: <xmx:FRMUayewUio64Rfuton0RJj1ajvuG_fifLNb0hVDMn575s3ymXD1qA>
 <xmx:FRMUa0DGvKNr-6BkHQqgJl193DMIF6NJti6U225xhnI-h8xPAgKb8A>
 <xmx:FRMUa-6Bwv6D982EnMihrgrLXWKC2Yyjid1OtjJP_2tnYT1lwPplug>
 <xmx:FRMUa5x-uY_yYqkCi8pDsafWgRbzbnw0-8171DCwOTD6Pc2KXiaJKQ>
 <xmx:FhMUa0hJ2Lf2QCJMvT9_Gs52NenJMshqbppFzXhPiihlMcPRqUsRJj28>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 08:35:16 -0500 (EST)
Date: Sat, 5 Dec 2026 14:35:15 +0100
From: Janne Grunau <j@jannau.net>
To: Daniel Almeida <daniel.almeida@collabora.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev,
 stable+noautosel@kernel.org,
 Deborah Brouwer <deborah.brouwer@collabora.com>
Subject: Re: [PATCH v3 3/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
Message-ID: <20261205133515.GA551683@robin.jannau.net>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
 <0FBD4F41-517B-4108-AC90-9D89F960AA5F@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <0FBD4F41-517B-4108-AC90-9D89F960AA5F@collabora.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 06:15:17PM -0300, Daniel Almeida wrote:
> 
> 
> > On 3 Dec 2026, at 07:14, Janne Grunau <j@jannau.net> wrote:
> > 
> > The C drm_gem_shmem_prime_import_sg_table() helper function uses
> > `__drm_gem_shmem_create()` to create shmem objects. In the absence of a
> > `gem_create_object` callback this allocates just a `struct
> > drm_gem_shmem_object` resulting in buffer overflows when using it as
> > Rust `Object<t>`.
> > Implementing the `gem_create_object` callback for RUST DRM drivers is
> > not sufficient as `__drm_gem_shmem_create()` uses `kfree(obj)` in error
> > paths. This is unsound if the DriverObject contains fields with
> > non-trivial `Drop` implementations as noted in [1].
> > 
> > Imported BOs have no userspace creation arguments, so extend
> > `DriverObject` with a `create_imported(dev, size)` constructor and
> > implement it for Tyr's `BoData`, Nova, and the in-tree KUnit driver.
> > 
> > Tested with the asahi downstream driver.
> > 
> > Link: https://lore.kernel.org/rust-for-linux/20261118114102.490384-1-aliceryhl@google.com/ [1]
> > Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstraction")
> > Cc: stable+noautosel@kernel.org # no in tree users
> > Suggested-by: Alice Ryhl <aliceryhl@google.com>
> > Co-developed-by: Sami Tolvanen <samitolvanen@google.com>
> > Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
> > Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> > Signed-off-by: Janne Grunau <j@jannau.net>
> > ---

[...]

> > diff --git a/rust/kernel/drm/driver.rs b/rust/kernel/drm/driver.rs
> > index f6db91e81e79..7e8e842421a4 100644
> > --- a/rust/kernel/drm/driver.rs
> > +++ b/rust/kernel/drm/driver.rs
> > @@ -118,7 +118,7 @@ pub trait Driver {
> >     type RegistrationData<'a>: Send + Sync + 'a;
> > 
> >     /// The type used to manage memory for this driver.
> > -    type Object: AllocImpl;
> > +    type Object: AllocImpl<Driver = Self>;
> 
> I think this should be its own, preceding patch, IMHO.
> 
> This change is needed regardless. The problem only became apparent now with
> imported buffers, but it is otherwise a pre-existing issue.

I don't disagree but I forgot to split this off before I sent v4 out.
I don't think it justifies a respin. We're very close to -rc6 and I'd
like to see this in the pull request for v7.5.

Janne
