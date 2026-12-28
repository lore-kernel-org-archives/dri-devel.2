Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF339606A698
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia+kPUvJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2219D10E52B;
	Mon, 28 Dec 2026 11:31:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCAD910EDED
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:31:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B2F5644376;
 Mon, 28 Dec 2026 11:31:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683CE1F000DC;
 Mon, 28 Dec 2026 11:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798457469;
 bh=0DkrjVKvotvad3yc2XkR/yHpeyxOF7ndS/odclDLXME=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ia+kPUvJ9peo7xj268QodmUmlGhl0jncQczyJ1N0aJOwDaeo3wGiq0P5fsnylthNy
 2txDzJweK3LWRSOGfdyqMa8Eo2nMVjxqj3Ikqq+RfOTBqb2/5FUNfTom4Ks+sfkyet
 hOhyUGIwPp5gurEQwg6oP+D5Y8vLTY705iDo6l1a+Fp7AbSB0AdnaWKrB/uVt36SRa
 2ynt7MC5fS2EVIl4AK9OBQg3BOriotcnNOVSbKUc+m3SYJnm3+GfB1WyzhSCnhJv3t
 Qau5VoJVnCsJmh5IX9VhrqBtA8ipcz0dCXtcGpoD/c0TByB8GEpKX+TVOUcxSwVyTu
 tr1cjo6BuaCvQ==
Message-ID: <sashiko-outbox-290308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for
 Epson Moverio BT-200
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:31:09 +0000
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
- [Low] dt-bindings: panel: SPI reg hardcoded to const 0 instead of
  maxItems 1
- [Low] dt-bindings: panel: required list places port before reg
--

commit 836a536ba8435ce2711b77080d3ff2ae70ef9948
Author: Andreas Kemnade <andreas@kemnade.info>

dt-bindings: display: panel: Add panel for Epson Moverio BT-200

This commit adds a devicetree binding schema for the SPI-controlled DPI
panels in the Epson Moverio BT-200 head unit.

> diff --git a/Documentation/devicetree/bindings/display/panel/epson,panel-=
bt200.yaml b/Documentation/devicetree/bindings/display/panel/epson,panel-bt=
200.yaml
> new file mode 100644
> index 0000000000000..18d85001f8d55
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.y=
aml
> @@ -0,0 +1,52 @@

[ ... ]

> +allOf:
> +  - $ref: panel-common.yaml#
> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
> +
> +properties:
> +  compatible:
> +    const: epson,panel-bt200
> +
> +  reg:
> +    const: 0

[Severity: Low]
Should reg use maxItems: 1 instead of const: 0?  For SPI peripherals, reg
is the board-specific chip-select number rather than a fixed device
address, so const: 0 rejects valid devicetrees wiring the panel to any
other chip select.

> +
> +  nvmem-cells:
> +    items:
> +      - description: calibrated display init data
> +
> +required:
> +  - compatible
> +  - port
> +  - reg

[Severity: Low]
Per writing-schema.rst and dts-coding-style.rst, required should match
the canonical order used in properties, with reg directly after
compatible and child nodes like port listed last.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D1
