Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A12606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nR10ZBCs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2668610E165;
	Wed, 30 Dec 2026 06:53:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49A0210E165
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:53:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 71D9C61302;
 Wed, 30 Dec 2026 06:53:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF2E1F000D9;
 Wed, 30 Dec 2026 06:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798613584;
 bh=Vtu5Tuv6MYigYDPaC/CFsd3tGdbdVro6dCBu7t9yryU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nR10ZBCs9ywOaopFaZFtPJpvRLAT9DthBYGDjCAG1xMB7G9SIrBZvw1yF4o0BneRP
 Iz+3Zh+YaDz3qcqrkiu7oIqbDbC3/vio0SJcUI6YTJc2WTSh9W0BT0OI7sbAU/kONh
 R5ss5+HtsT5Tfhalqy65ASZk+VqqH5jVtNPzHjLNkk5TAFXbB2HISPV42fmECa5mNL
 8FT7jqXDbagROrZqx9FEfs08Az6XMeKiK1ODPPibHlXPlji6HZQ8fTID5TQpVQaoRb
 2saAJAG2kYJybMAvRSI5O4v479BBfErIXakHrOhQ8WOa0BiEbRVhJLPwiJaL383rNB
 Xa3I2LV81GUhw==
Message-ID: <sashiko-outbox-292389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: display: panel: Add Novatek NT37802
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-jshekhar-nt37802-v3-1-4dd8e67520a8@oss.qualcomm.com>
References: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
 <20261230-jshekhar-nt37802-v3-1-4dd8e67520a8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:53:03 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: nt37802: models EXT_DVDD select pin as required
  exvdd-supply
--

commit 6774e3f4ec80da92a7d3490273d5bad9700e2afc
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

dt-bindings: display: panel: Add Novatek NT37802

This commit extends the Novatek NT37801 panel binding to also document the
Novatek NT37802 panel, adding a required exvdd-supply property and an examp=
le
for novatek,nt37802.

> diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt37=
801.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.=
yaml
> index ff7afe5467b67..571bc5887877a 100644
> --- a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml

[ ... ]

> +  exvdd-supply: true
>    vci-supply: true
>    vdd-supply: true
>    vddio-supply: true
> @@ -40,6 +44,18 @@ required:
> =20
>  additionalProperties: false
> =20
> +if:
> +  properties:
> +    compatible:
> +      contains:
> +        const: novatek,nt37802
> +then:
> +  required:
> +    - exvdd-supply
> +else:
> +  properties:
> +    exvdd-supply: false

[ ... ]

> +            vci-supply =3D <&vreg_l13b_3p0>;
> +            vdd-supply =3D <&vreg_l11b_1p2>;
> +            vddio-supply =3D <&vreg_l12b_1p8>;
> +            exvdd-supply =3D <&display_panel_vdd>;

[Severity: Medium]
As reported by Krzysztof Kozlowski on v2 [1], should the EXT_DVDD pin be
modeled as a required exvdd-supply regulator alongside vdd-supply?

On the NT37802, EXT_DVDD is a digital select pin that chooses between the
internal DVDD LDO and an external DVDD supply, not a separate voltage rail.
In commit "drm/panel: Add driver for Novatek NT37802", exvdd is requested
without any voltage or load configuration, unlike vdd, vddio, and vci.

Making exvdd-supply unconditionally required locks this wrapper regulator i=
nto
the Devicetree ABI and forces every novatek,nt37802 DTS to provide one even
when EXT_DVDD selects the internal LDO.  Could this instead model the actual
hardware pin and match the EXT_DVDD pin name?

[1] https://lore.kernel.org/r/9b05fd08-7bfc-462b-81b8-a560350f4235@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-n=
t37802-v3-0-4dd8e67520a8@oss.qualcomm.com?part=3D1
