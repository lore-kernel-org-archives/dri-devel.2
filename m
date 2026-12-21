Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92DF606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 20:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3oElJdg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21D0810E9FF;
	Mon, 21 Dec 2026 20:50:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8314510E9FF
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 20:49:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3082B411E6;
 Mon, 21 Dec 2026 20:49:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D88131F000D9;
 Mon, 21 Dec 2026 20:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797886197;
 bh=meE0o1vgOfto7YfKRtHlGMwmTPUJkWuKcQxV+oKWeL4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=a3oElJdga0fFTeRNlicGALwUv8jpFnNKJQcwQqNwnXjpe/ZkOwkn1V9s5Bl5g86iq
 mNKfaA+4tF6MjqyJKRIqDUyIm6FlyIabUANFiUoCWhPhoT8IXNiiMtAgpnetBwIbyg
 QnTISrURIkfzcoFw2K44wu/5DUTkFJ4mQ3rJ7eV4jgv7LErVh4h6NsuSHpPD/Ipe5j
 0HJ4u4P7RI0RugPj6cXC4u+iNj0AlFe5OnAdqCuGriaXpKrkzWnNZLVKTo8PIiGxZZ
 B6ucdbiFLo1qSqibp9maEZfrowkBKYyASeCkRYV3ETk979Xy831Rx4bv3DbW9NL2z4
 xFKz3NyvLebIQ==
Message-ID: <sashiko-outbox-283301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] ARM: tegra: roth: Add simple-framebuffer node
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
 <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:49:56 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ARM: tegra: non-page-aligned framebuffer_reserved causes WB/WC
  alias
- [High] ARM: tegra: clk-tegra114 reparents DISP1 before simpledrm
  probes
- [Low] ARM: tegra: redundant reg and memory-region triggers boot
  warnings
--

commit 566cbe65ad79a6f8602020f3c6c59c78fcaeeee9
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

ARM: tegra: roth: Add simple-framebuffer node

This commit adds a simple-framebuffer node under chosen and a matching
no-map reserved-memory region for the bootloader-initialized 720x1280
framebuffer on NVIDIA SHIELD (tegra114-roth).

> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index dcae5bc66911c..12ae1a658d426 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -9,11 +9,33 @@ / {
>  	compatible =3D "nvidia,roth", "nvidia,tegra114";
> =20
>  	chosen {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		ranges;

[ ... ]

> +		framebuffer@ace23000 {
> +			compatible =3D "simple-framebuffer";
> +			reg =3D <0xace23000 0x713400>;
> +			memory-region =3D <&framebuffer_reserved>;

[Severity: Low]
Should both reg and memory-region be present on framebuffer@ace23000?

Both simpledrm (simplefb_get_memory_of()) and simplefb
(simplefb_parse_dt()) ignore reg when memory-region is set and log a
boot warning ('preferring "memory-region" over "reg" property').

Dropping reg along with the @ace23000 unit-address and the
#address-cells/#size-cells/ranges properties on chosen (or dropping
memory-region) would avoid the warning and duplicated address/size.

[ ... ]

> +			clocks =3D <&tegra_car TEGRA114_CLK_DISP1>,
> +				 <&tegra_car TEGRA114_CLK_DSIA>,
> +				 <&tegra_car TEGRA114_CLK_DSIALP>,
> +				 <&tegra_car TEGRA114_CLK_PLL_D_OUT0>;

[Severity: High]
Does clk-tegra114 reparent TEGRA114_CLK_DISP1 before simpledrm probes?

drivers/clk/tegra/clk-tegra114.c still lists { TEGRA114_CLK_DISP1,
TEGRA114_CLK_PLL_P, 0, 0 } in init_table[], which
tegra_clocks_apply_init_table() applies at arch_initcall.

Because tegra_clk_disp1 has no CLK_SET_PARENT_GATE, clk_set_parent()
immediately switches CLK_SOURCE_DISP1 from PLL_D_OUT0 to PLL_P while
DC0 is scanning out to DSIA, desynchronizing the pixel clock from the
DSI bit clock.

Commit cb98598e68aa ("clk: tegra20/30: Don't pre-initialize displays
parent clock") removed DISP1 pre-initialization on Tegra20/30; removing
the TEGRA114_CLK_DISP1 entry from init_table[] in clk-tegra114.c would
keep the bootloader display active until tegra-drm takes over.

[ ... ]

> @@ -33,6 +55,17 @@ memory@80000000 {
>  		reg =3D <0x80000000 0x79600000>;
>  	};
> =20
> +	reserved-memory {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		ranges;
> +
> +		framebuffer_reserved: framebuffer@ace23000 {
> +			reg =3D <0xace23000 0x713400>;
> +			no-map;
> +		};
> +	};

[Severity: High]
Does the non-page-aligned size 0x713400 create a WB/WC attribute alias
on physical page 0xad536000?

early_init_dt_reserve_memory() passes 0x713400 unaligned to
memblock_mark_nomap(), splitting page 0xad536000..0xad536fff at
0xad536400.  map_lowmem() then rounds 0xad536400 down to PFN 0xad536
and maps the full page into the kernel linear map as MT_MEMORY_RW.

When simpledrm or simplefb calls ioremap_wc(), __arm_ioremap_pfn_caller()
rounds 0x713400 up to 0x714000 and only checks memblock_is_map_memory()
on the starting PFN 0xace23, mapping tail page 0xad536000 as
MT_DEVICE_WC and risking silent corruption under ARMv7 coherency rules.

In addition, bytes 0xad536400..0xad536fff remain unreserved System RAM
in memblock and, under CONFIG_FB_SIMPLE, fb_io_mmap() rounds up to
0x714 pages and maps them read/write into userspace via /dev/fb0.

Page-aligning the framebuffer size (for example to 0x714000) would
avoid splitting the tail page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-lg-lh500wx=
1-panel-v2-0-6d3c57df97a5@gmail.com?part=3D4
