Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2F2606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJJtrZre
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1D63112528;
	Wed, 16 Dec 2026 08:30:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 747C611252D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:30:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E6F4461828;
 Wed, 16 Dec 2026 08:30:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FBA41F00936;
 Wed, 16 Dec 2026 08:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797409802;
 bh=DWf2PV78EbKx6Bst/pDyVLtXrQHhQ1GQKhXyw0qaCDw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JJJtrZre2454ueKcUT0F/3CHvhbwsF8VEwYNZN8IIe6l4USFXzuCE4/5v58b3nMO1
 QYCrBbjjfPaY87O7Q4aTSMlg6SzAMth3ZWvzukUhxz79d/2uUZhf4Rv0rTl8DoC7rc
 ZEPMNSjImRLYNLbwzzpNsjPXESxtvJ4nLkUaYxCaOf9KKfAWXGZD5R7fn9IGvpQRB6
 n4Cozq7Tlk63rHXOxONq+mgBaufWbBFmEqtbvw+MaMc0f2ojfZc4HV3zTvjEQ2C6VO
 K8BQWCY5nI+w3zkOd5rVPFqaac56M+QoK66x0QBEh6nJ5TOdxa5lfZQGPge6HcgSI4
 FMcyLiKAzvmkg==
Message-ID: <sashiko-outbox-272513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
 RK3568
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-3-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-3-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:29:59 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: npu: use if/then/else with sram-supply: false in
  allOf
--

commit 9b531ca828a761f46cd2e143a04e4f8e5f10a50c
Author: Midgy BALON <midgy971@gmail.com>

dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568

This commit adds the rockchip,rk3568-rknn-core compatible to the RKNN core
binding and makes sram-supply required on RK3588 and disallowed on RK3568.

> diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-c=
ore.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.=
yaml
> index caca2a4903cd1..a0207b76a71d9 100644
> --- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
> +++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml

[ ... ]

> @@ -75,7 +76,25 @@ required:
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
> +      not:
> +        required:
> +          - sram-supply

[Severity: Low]
Could this use a single if/then/else block with "sram-supply: false" under
"else: properties:" instead of a second if block with "not: required:"?

With "not: required:", dt-validate dumps the whole node as a negation
failure when an RK3568 DTS sets sram-supply, rather than flagging the
disallowed property.  A single if/then/else block also avoids duplicating
the compatible check and matches example-schema.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D1
