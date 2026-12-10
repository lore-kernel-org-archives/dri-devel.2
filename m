Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C268606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iq2VEP/z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FB6B10ED3F;
	Thu, 10 Dec 2026 16:24:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDBB710ED3F
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:24:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C601F62258;
 Thu, 10 Dec 2026 16:24:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4412D1F0092B;
 Thu, 10 Dec 2026 16:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796919867;
 bh=p/IlLfWlLr4+nNC7Vh+sGVFyCue6I2gBbbDVp8X3llc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Iq2VEP/zyoqL7PX+1t3nLn91Hts2xJbzCdAhzk/RzkB4dgQAK7v9vw0VdjA+X4tBq
 LzdTZEoGzAFHlTgRYtZMwXpEBKC3NpRXTppVwFLwWbPafD0gfPD1EHEco72cIVWEvG
 OhkZpcHzAKyshid1NPL1wUAHGBmkrwXgBf/DDxYJhxEWTucs1q7fv8BpzgCV6RgKQw
 Fi9yDoFNcDcAfmi6CG3wjuSWjEBSYTwNvZ8G6zVtYlmGLl8meCn0VvXkPXUeL+EUhT
 ohLbYMAPRY1ZmoB1o2IyEZzXx3FptYdFNi2uH5YfuKqh5+6N0yvc6XxydN6pWTfsKM
 z983eva1QavZg==
Message-ID: <sashiko-outbox-261593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: display: bridge: analogix,anx7625:
 add #sound-dai-cells
To: "Riccardo Mereu" <r.mereu.kernel@arduino.cc>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
 <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:24:26 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: anx7625: missing dai-common.yaml ref and
  unevaluatedProperties
- [Low] dt-bindings: anx7625: undocumented #sound-dai-cells const 1 for
  single DAI
--

commit 4075cad22d5a93dc279b3677e18c3002f6fcf2c4
Author: Riccardo Mereu <r.mereu@arduino.cc>

dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells

This commit adds the #sound-dai-cells property (with a constant value of 1)
to the Analogix ANX7625 display bridge binding and updates its example.

> diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,an=
x7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7=
625.yaml
> index 6ad466952c02d..e9eff7b438060 100644
> --- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.y=
aml
> +++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.y=
aml
> @@ -21,6 +21,9 @@ properties:
>    reg:
>      maxItems: 1
>=20
> +  "#sound-dai-cells":
> +    const: 1
> +

[Severity: Low]
Should this binding also reference /schemas/sound/dai-common.yaml# under
allOf and switch additionalProperties: false to unevaluatedProperties: fals=
e?

ASoC reads sound-name-prefix from the bridge node via
snd_soc_component_set_name_prefix() -> snd_soc_component_to_node().  Without
dai-common.yaml and unevaluatedProperties: false, any DT setting
sound-name-prefix on an analogix,anx7625 node fails dtbs_check.

Other bridge DAI bindings follow this pattern, including lontium,lt9611.yaml
and those updated in c2cf36221021 ("dt-bindings: display: bridge: Reference
DAI common schema").

[Severity: Low]
Should #sound-dai-cells be const: 0 instead of const: 1?

anx7625_register_audio() registers hdmi-codec with only a single I2S/TDM DA=
I,
and snd_soc_get_dlc() resolves #sound-dai-cells =3D <0> directly to dai_drv=
[0].
Using const: 1 locks a redundant zero specifier cell into the DT ABI and
leaves its meaning undocumented in the schema.

Unless ANX7625 hardware has a second addressable audio DAI whose cell values
should be documented here, const: 0 matches other single-DAI bridge bindings
such as adi,adv7533.yaml and ite,it6263.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210161459.6420=
00-1-r.mereu.kernel@arduino.cc?part=3D1
