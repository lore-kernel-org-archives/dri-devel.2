Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB551606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEs5Ynzb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19714112261;
	Tue, 15 Dec 2026 19:30:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E42E10E1DA
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:30:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0DC3241A4E;
 Tue, 15 Dec 2026 19:30:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2C31F00936;
 Tue, 15 Dec 2026 19:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363004;
 bh=9va0iuAz7xQFT5dY3LjsZPVXsjOofnG06GEfxvzHqYs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=UEs5YnzbZ9RKvLO/KLXm1u6dMhtIGINQI3Z54YTLZTwr2ijBuEZ+QZqpG4ntJRe6m
 kZ/isgXTV3BnXEPcamrKEgrTkUihQFUjRaVHMkE4eDYiZ9RqVEy6ORFAPv/bp9IoGt
 OJj6DaQTP31D/I056AzZUgjWHP4pjAYN7HC9/SRkUg3RyExuyL9KcgHs7au3IjykiZ
 BcnJk/DXYVl3uhvEgKT0geyL6DuW+92/WU/ghhTg3Xza0+ik5G2Taj85Kxd7QeHvcP
 DsmdSrqCI0PdH1qFFsQW4sAvlubfvoToEsA4e+4a8YUpwp7I3AB1cLo2WQSPt5CNBU
 /WF5GJx3Q7hGQ==
Date: Tue, 15 Dec 2026 19:30:00 +0000
From: Conor Dooley <conor@kernel.org>
To: MidG971 <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, tomeu@tomeuvizoso.net,
 heiko@sntech.de, ogabbay@kernel.org, joro@8bytes.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 06/15] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
Message-ID: <20261215-perplexed-widen-cc8e2da8baaa@spud>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-7-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="mSgL3nZUDXMOFT9c"
Content-Disposition: inline
In-Reply-To: <20261215104332.1959585-7-midgy971@gmail.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--mSgL3nZUDXMOFT9c
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:43:23AM +0100, MidG971 wrote:
> From: Midgy BALON <midgy971@gmail.com>
>=20
>  RK3568
>=20
> The RK3568 carries a single core of the same NVDLA-derived NPU IP as the
> RK3588.  Add its compatible.
>=20
> On RK3568 the NPU NOC bus-idle and power gating are controlled through the
> system PMU rather than a dedicated register block, so add a rockchip,pmu
> phandle to that syscon.  The RK3568 NPU has no dedicated SRAM rail, so
> sram-supply is required only on RK3588.
>=20
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  .../npu/rockchip,rk3588-rknn-core.yaml        | 27 ++++++++++++++++++-
>  1 file changed, 26 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-c=
ore.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.=
yaml
> index caca2a490..fac807db6 100644
> --- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
> +++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
> @@ -21,6 +21,7 @@ properties:
> =20
>    compatible:
>      enum:
> +      - rockchip,rk3568-rknn-core
>        - rockchip,rk3588-rknn-core
> =20
>    reg:
> @@ -50,6 +51,13 @@ properties:
> =20
>    npu-supply: true
> =20
> +  rockchip,pmu:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle to the PMU syscon.  On RK3568 the NPU's NOC bus-idle and
> +      power gating are controlled through the PMU; this points to that
> +      syscon so those registers can be reached.
> +
>    power-domains:
>      maxItems: 1
> =20
> @@ -75,7 +83,24 @@ required:
>    - resets
>    - reset-names
>    - npu-supply
> -  - sram-supply
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3588-rknn-core
> +    then:
> +      required:
> +        - sram-supply
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3568-rknn-core
> +    then:
> +      required:
> +        - rockchip,pmu

"else: properties: rockchip,pmu: false" ? Ditto for sram supply on the
other device.
pw-bot: changes-requested

Thanks,
Conor.

> =20
>  additionalProperties: false
> =20
> --=20
> 2.39.5
>=20

--mSgL3nZUDXMOFT9c
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGVOAAKCRB4tDGHoIJi
0h0aAQDi06enagAAzlqyBMDcb7890YUuv3vE4hWYU6GP48sK6AEAxOS578D72UmS
QvPhloF8e6+mc55trs+0AfrQXng1GAs=
=xBE6
-----END PGP SIGNATURE-----

--mSgL3nZUDXMOFT9c--
