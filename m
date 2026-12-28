Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D2B606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmWMFkm0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1947A10EB6B;
	Mon, 28 Dec 2026 22:35:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37A6E10EB6B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:34:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3F9E460D61;
 Mon, 28 Dec 2026 22:34:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9B0D1F000D9;
 Mon, 28 Dec 2026 22:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798497295;
 bh=ACynx5CZB288cdLm+7IUv8wZc0orAGOj6dmEdlsTsfg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CmWMFkm02jrL3tErztDX9qDdEV9G1FM8BTqGBDqt9obgMds81Njdc6vrDvgaLFI4W
 RZwVQNZKQ89rYVTbvAm44JDiaZ21SC/gRauP0bEL2oU+3cBSLQy+CKFewpNHW/Hsyk
 AolrwTARz2uDtpTo5gkLW1GIRDAdPjyX2wJZ2nEoWMtmITvPGPhvtOV4G43IlhzMTx
 qG63cJMCR4a0JrfvH6GhkwAFYQKpbf8Ho+dRuO7jWbqikTWc8z1erMge7olQymqnD2
 wTlgRcZ8T+xRO2L5m6wYu5QWeQJXwBEqi9VwJpiL9IOgRImKw1QLanTRREztqWMsZb
 vweR9rrBVBkGA==
Message-ID: <sashiko-outbox-290931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: "Brad Fitzpatrick" <brad@danga.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-bradfitz-vop2-endpoint-interface-id-v3-1-71187a4b0368@danga.com>
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
 <20261228-bradfitz-vop2-endpoint-interface-id-v3-1-71187a4b0368@danga.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 22:34:54 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dt-bindings: display: vop2: missing Signed-off-by trailer in
  commit message
- [Low] dt-bindings: display: vop2: endpoint reg lacks upper bound and
  per-SoC IDs
--

commit 0ae5405589bc50b32e4233160717e794186d4341
Author: Brad Fitzpatrick <brad@danga.com>

> dt-bindings: display: vop2: require the output interface id in port endpo=
ints
>
> The reg of an endpoint under a VOP2 video port is the output interface
> id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> parses it to decide which interface mux to program, and id 0 is not a
> valid interface.
>
> The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> reg =3D <0> instead of the interface id. It had passed dtbs_check, but at
> runtime the interface mux was never programmed and instead I was left
> debugging a mysterious port mux done timeouts and flip_done warnings
> that look like a VOP2 timing bug.
>
> I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> a vop2.

[Severity: High]
This patch is missing a Signed-off-by trailer as required by
Documentation/process/submitting-patches.rst.

> diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-=
vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop=
2.yaml
> index 93da1fb9adc47..21a2b1248232a 100644
> --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> @@ -112,6 +112,19 @@ properties:
>          $ref: /schemas/graph.yaml#/properties/port
>          description: Output endpoint of VP0/1/2/3.
> =20
> +        patternProperties:
> +          "^endpoint(@[0-9a-f]+)?$":
> +            $ref: /schemas/graph.yaml#/properties/endpoint
> +            description: |
> +              Connection to one of the VOP2 output interfaces. The reg
> +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> +              defines from dt-bindings/soc/rockchip,vop2.h.
> +            properties:
> +              reg:
> +                minimum: 1
> +            required:
> +              - reg

[Severity: Low]
Should reg also have an upper bound and per-SoC constraints?

include/dt-bindings/soc/rockchip,vop2.h defines IDs 1 through 11, and each
SoC only handles a subset (for example, rk3568_set_intf_mux() accepts 1..7).
Values above 11 or unsupported on the target SoC still pass dtbs_check, then
make setup_intf_mux() return 0 so vop2_crtc_atomic_enable() skips the mux.

Adding maximum: 11 here and restricting the allowed reg values in the
existing per-SoC allOf blocks would catch those at build time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-bradfitz-v=
op2-endpoint-interface-id-v3-0-71187a4b0368@danga.com?part=3D1
