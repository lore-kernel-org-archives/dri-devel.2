Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32E8606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cC2p9GB/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41A3D10EB41;
	Sun, 13 Dec 2026 21:53:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DD7210EB41
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:53:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4F153601D3;
 Sun, 13 Dec 2026 21:53:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87531F00936;
 Sun, 13 Dec 2026 21:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797198824;
 bh=8sEIxdyzOkXoO+6rGTBhD90D57zJt4TSJWrypCCOZa4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cC2p9GB/fTV3kalk3r8HZx7Di9XYVydZ6E7O9Osli/fcDvgQZhU/Wd2EyvgsVck4w
 p1SpZpqNF3wZoiB+MuFtXfl386YXnddler3ffA0/43fHHl65W38H//yh5SkaHd9QHl
 6kMIZRaSSMxEraSmM8VwD0SIoVeHvly5m9nimSQ+2G0j2OVF5DR77cIoZtJ5EOFLXI
 ZEnUhDwqc6HdRfmdUu+JzNeWvQJBMnqg2SCTEfcc6Uflbjv16uCYYnjaYRmgoCjVhM
 L1cVgpfyCDvbF3tB4sZ0YBe2JDm7kpCu3OfDbXsIQbffPKPaoOvVSNiOpq4i7GKwyJ
 s6CbOhU0MiHwQ==
Message-ID: <sashiko-outbox-267328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dt-bindings: display/msm: dsi-controller: allow
 runtime reparenting
To: "Yong Zhang" <zy349931@163.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213214403.18376-1-zy349931@163.com>
References: <20261213214403.18376-1-zy349931@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:53:43 +0000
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
- [Medium] dt-bindings: display/msm: maxItems with items list breaks
  dt_binding_check
- [Low] dt-bindings: display/msm: clock-names outside oneOf allows
  mismatched counts
--

commit 1b615347df3f266ae70edcc769bd0d6c82229ddc
Author: Yong Zhang <zy349931@163.com>

dt-bindings: display/msm: dsi-controller: allow runtime reparenting

This commit moves qcom,sar2130p-dsi-ctrl, qcom,sm8550-dsi-ctrl, and
qcom,sm8650-dsi-ctrl into a separate allOf block that permits either the
legacy six-clock form with assigned-clocks and assigned-clock-parents or
a ten-clock form for runtime clock reparenting.

> diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller=
-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-m=
ain.yaml
> index e01569eb35d3b..96459f74ced09 100644
> --- a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.y=
aml
> +++ b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.y=
aml

[ ... ]

> @@ -385,6 +382,43 @@ allOf:
>          - assigned-clocks
>          - assigned-clock-parents
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,sar2130p-dsi-ctrl
> +              - qcom,sm8550-dsi-ctrl
> +              - qcom,sm8650-dsi-ctrl
> +    then:
> +      oneOf:
> +        - properties:
> +            clocks:
> +              minItems: 6
> +              maxItems: 6
> +          required:
> +            - assigned-clocks
> +            - assigned-clock-parents
> +        - properties:
> +            clocks:
> +              minItems: 10
> +              maxItems: 10
> +      properties:
> +        clock-names:
> +          minItems: 6
> +          maxItems: 10

[Severity: Low]
Does leaving clock-names outside oneOf allow mismatched clocks and
clock-names counts?

Because sibling properties are validated independently, a node with 10
clocks and only 6 to 9 clock-names still passes dtbs_check.

dsi_clk_init_6g_v2_9() looks up byte_src, dsi_pll_byte, pixel_src, and
dsi_pll_pixel by name and fails probe if any is missing.  Constraining
clock-names inside each oneOf branch would keep the two counts coupled.

> +          items:
> +            - const: byte
> +            - const: byte_intf
> +            - const: pixel
> +            - const: core
> +            - const: iface
> +            - const: bus
> +            - const: dsi_pll_pixel
> +            - const: dsi_pll_byte
> +            - const: byte_src
> +            - const: pixel_src

[Severity: Medium]
Will specifying maxItems: 10 alongside a 10-element items list fail
make dt_binding_check?

dtschema derives maxItems from the items array length, and
meta-schemas/items.yaml rejects maxItems next to an items list unless
additionalItems: true is set.  Dropping maxItems: 10 here fixes the
meta-schema check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213214403.1837=
6-1-zy349931@163.com?part=3D1
