Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B65E606A682
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL9fkzvL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E3CB10E514;
	Sun, 13 Dec 2026 10:18:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C61310E0D4
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:18:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5E05960AA6;
 Sun, 13 Dec 2026 10:18:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7762D1F00936;
 Sun, 13 Dec 2026 10:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797157104;
 bh=NGLy8OEjf5eSwOnrOhA+XUDPb+w91sEw163D0+KFhNM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kL9fkzvLTF/pHKFvUiurWBk75H4jCV5ZXqrNIfF2p9Rbj0stGOEmR7ptrIIEsxe4b
 Q3ZXDNd37UIek011TSDq1JXdN3o6VdxaCM8xhONaLCXLMkyeuVGgZO6F5jHLLk67xX
 qt/bvafRpR7EG/vmCd3iHA7o7TfGqRK+YS3jUm8VMylv32iEWGUt66oqxJayiOKezT
 rqgJXuP+ojaMSgrfKtxGUDjpY7M6hCE9To3FqsQ+iXCGSH5+582cc+vKCL0tRwNouS
 XFaGxVV8DC0voZbuMVZRHKkqZxZz7Dvy7VDl2coWdNcNCetRlLlmxRNaJ4yAeDFlHQ
 vdeVjqV81L/AA==
Message-ID: <sashiko-outbox-266623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable
 the GPU
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-23-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-23-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:18:23 +0000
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
- [Low] arm64: dts: amlogic: t7: khadas-vim4: &mali node out of
  alphabetical order
--

commit 552fede48bb15bc880ec73051545700274eb0c79
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

This commit enables the Mali GPU node on the Khadas VIM4 board and assigns
its vdd_gpu power supply.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dt=
s b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 7409f3b51d892..f69a3158c4d6f 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -299,6 +299,11 @@ map {
>  	};
>  };
> =20
> +&mali {
> +	mali-supply =3D <&vdd_gpu>;
> +	status =3D "okay";
> +};
> +
>  &gpu_thermal {
>  	trips {
>  		gpu_active: gpu-active {

[Severity: Low]
Should &mali be placed between &i2c_m_ao_a and &nna_thermal to preserve
alphabetical order?

All existing &label overrides in this board DTS are sorted alphabetically
(per Documentation/devicetree/bindings/dts-coding-style.rst), and placing
&mali between &a73_thermal and &gpu_thermal also does not match the SoC
DTSI order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D22
