Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D098606A33B
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=kZjD5Oh2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E79CD112D32;
	Fri,  4 Dec 2026 07:59:58 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6FA11121EE
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-9496473b511so1541270885a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219061; cv=none;
 d=google.com; s=arc-20260327;
 b=Ut7WT9E7zfwjGSJ4hHYw0ggJtZzqhkuiDQqfXf/IlIockny+SGtisVXfv+d4T3fpmr
 jgCBwGGNaG1+rtKTbkCqzWCqYNuiw8/MlV5xQfFgHTJuTkHii31XUn7dB/Nxu23jKa5Q
 qcz4oNAmT84DG869XKTTV88FNVdw6LrsBHRlrSD3Hmtd0UmbEL9du2lgUy8fQeN9qUzc
 +cIZ/YpZ7OxdxlasR0alPekQBflHNBRM/rLUiNWJ+scMbYuBSR+rvnvuDPoMnPGCLwih
 kL1GhAWCt8bO3CKZwu0RFKTrluxMgV5l9Z0TsMlnemRr5D7TfNlBd365INtdlXUpuhzh
 IsYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
 fh=g3Wwq1T/DFHg0iz9oI/Hq90juGNa+qsay6uqSrryWT4=;
 b=b0iWmLg1ME7tGyDISOP9HlD3rODPuTuVlAW5ibK8As+70XGh8yTh1Y8laFj31EXfVK
 qVLLrjzqaUp5WP5YbuYrQUprr4sQ1lZd8YX9h2zOdStZy39apHLJ35WmMypdcdNLxAPC
 nXzYUDv3dtSc2b382CoQUtj4oSMj2JKwrncog4i63dgr68ohBypmufonnoc8ge0cYn4j
 w06zP2A36EvgL02mDs3nwcC3G8Fymx2R7bPFoXFJPrXHACe8aBfK7q1Nu3jAr4hB6byQ
 J0tc8KVCbYJEWYSy0PMybpEkEOCIVUAal4OfZhQcEIn2bK3wkwfjUWZxJ+3Ep/yb9i97
 uDAw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=docker.com; s=google; t=1796219060; x=1796823860; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
 b=kZjD5Oh2mLz0q3LcUtksMedkZlOu28+ij8AulkUd7Zr8nz4gpz3knYzED31NPcHmiC
 hfY12bpdh99RPSJJtVMbiaT2DJj8oxH/xOcJU5ebZYMWVN1/JZa1ULrhUsecz+xrO4zq
 TwZasYyjpLKOIRHmWw0MEOMsf6oNmO9ZBGGTro0u044BJuRkePuTdWlTm9CCDqg9STD8
 snP/RNaCltTGLrTnCFriFdB6gH7nIjiR49gNdSy7JXQbhVxlUU06C87YAWYDvl5J+9cC
 0uidfA6yJ0ygLYgHF0LQrdbDl/clT6SkZtc29L6KUYQ+Nc6lnOXA3/iaREIVdAb9mjHO
 1Ccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219061; x=1796823861;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
 b=15iF359vx8fZWbKV4d2Xo1o3YJ927jCpf4jzN+MA8KgBayslB2Im76tAG+FfbK89Vi
 FJJGUQ3wrrOguzUHprBJrOh1liqOgTVtgdfLDR4jrBVoscuinBMBK9DvJ74g3nM5hS4n
 kF8fQDpUMVff1uDu0ZQwJ/OPnv5m0UZwxGHLWy5Fm0SwkvO5feaqTZse0hJUidWiXTxP
 doDCP4QyDsrPk16xgKSwEKTbd45eH2MWtlCcZ+X3vgFkuIxKSw/fHk9UJw3fE2Z9z/OX
 LoHs3N5nhDEw2aSLZuwIEMBfIJvLA0Db6wu7ExmSLWxYjd6Fc1YQD+EhuIfliKZ0eqRf
 2ITw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhZhd04LbHutwQx+r57PBeYeblGdeLH9tkT0V4tJbo2JOboeuoH7ctFopa14XjYSNlt5bhcpZoiUY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9JkTJ4ZgGFTWBQBRj+wmVD0aph6EzzMbDGI0uM/2wc5oO/q/dW
 9hUMSFUXWB5BLu76/OYEMs+63qIzPhV3k1zIY1DfFaRGl8ROKeJE+eEFXt6TJQngAZQrNxd8Wbp
 PR9niUSL4Dy/xSEQ9SSd5urym51DAlaOvTYBc3Artrg==
X-Gm-Gg: AZFdTZfX22bwtSUidH69ftK0kLfL0AWUREslnfZ6PG2u28jjBptpiKuAW1hwZQFdmBY
 +NrfFlFyLtVyB2g21O3RRWie90HFLZ3Q4emQzmWJODLebqWGUkZVmUlSBeSG2CiTTk1hVkdVird
 b61QBjzWA3PTHu8PjIgPxaMCflBHUz90uG9MRp0b7/jt3Q8SDQcliiyRls6F+yJFtp46MPErs2t
 plX6ztLFTCVdBHCkn192DWvmFq+InqjhOlkp1ZXGyeiiIB3H1D2LujpNwvW3HvX/pi6xjOdyf32
 0Le2AQ0CflDdPYtD0AQTYcQNosLRZ6r9ieFL1BP5FTD+zM2HkAlmukHWe5e0bTLIqvOgVsrO0nC
 9vTeMpZ6lfty/KhtAeeQbVJhV6fF/rw1FrLbctbd9iqczRXokl3b/dCR5S69jfSZwbt4ZjA==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
 Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
 =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Muchun Song <muchun.song@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
 Richard Cochran <richardcochran@gmail.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Russell King <linux@armlinux.org.uk>,
 Samuel Holland <samuel.holland@sifive.com>, 
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
 CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
 Kiryl Shutsemau <kas@kernel.org>, 
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
 linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
 llvm@lists.linux.dev, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
