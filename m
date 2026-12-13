Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFF5606A338
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCPyhKsJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37F7410E52F;
	Sun, 13 Dec 2026 10:23:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AA6610E555
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:22:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AF3A9605E3;
 Sun, 13 Dec 2026 10:22:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4A871F01562;
 Sun, 13 Dec 2026 10:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797157378;
 bh=LvM9p+ZpjIHnlNiiwAAi8h+BkBV2IR7fg19AR8aSf74=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oCPyhKsJP+wt5zoQToLCCIR9vUCDOxHEE8JgkBTUCOCVr9XuRaM+WzMyZKqHoB29M
 LIJJMlqtEBKCWh6cKwXe/B4mg6bg/i1SJB5axGErMVxVglKLnKDCCijt07hNbmjiQB
 SopShyv/1ZVbItV9ds8JjSHkeXy2GnmylxLSMk6+IdGE7uC7WAfDp9LzFee4lefA4D
 oKGYJaxsRLY1eu5BhluhWuwrhs1PU/iybjKN+eys+3RjUQUAGOIWFKHDWkDUhG70Lb
 dnqusEobFe5f7CtPHfmwc3ZAvjoWnWtUoky0kTR49uM/n6wOjmMo8NH9nBHesE0lh8
 V2g+XSWG4Y5WA==
Message-ID: <sashiko-outbox-266629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable
 HDMI
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-19-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-19-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:22:57 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: linux,cma 256 MiB size fails alignment check on 64K
  page kernels
--

commit 7c1e660c3a642097b6a21f8902f82b8202fb50df
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: khadas-vim4: enable HDMI

This commit enables the HDMI output on the Khadas VIM4 board and adds a
256 MiB default CMA reserved-memory region below 4 GiB.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dt=
s b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 91f81f7949bf8..7409f3b51d892 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
>  			reg =3D <0x0 0x05300000 0x0 0x2000000>;
>  			no-map;
>  		};
> +
> +		linux,cma {
> +			compatible =3D "shared-dma-pool";
> +			reusable;
> +			size =3D <0x0 0x10000000>;
> +			alignment =3D <0x0 0x400000>;
> +			alloc-ranges =3D <0x0 0x0 0x0 0xe0000000>;
> +			linux,cma-default;
> +		};
>  	};

[Severity: Low]
Can this 256 MiB linux,cma region fail to initialize on kernels built with
CONFIG_ARM64_64K_PAGES?

With CONFIG_ARM64_64K_PAGES and the default CONFIG_PAGE_BLOCK_MAX_ORDER of
13, CMA_MIN_ALIGNMENT_BYTES is 512 MiB.  rmem_cma_validate() promotes the
alignment to 512 MiB without adjusting size, so rmem_cma_setup() rejects the
0x10000000 size with -EINVAL on its IS_ALIGNED() check.

fdt_init_reserved_mem_node() then frees the reservation and leaves
dma_contiguous_default_area NULL.  If CONFIG_CMA_SIZE_MBYTES is 0 and no
cma=3D boot parameter is set, no default CMA pool is created for HDMI displ=
ay
allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D18
