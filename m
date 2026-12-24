Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB21606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lT5TzWHj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E92FD10EB41;
	Thu, 24 Dec 2026 08:55:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FE6110EB41
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:55:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DD9BD40A78;
 Thu, 24 Dec 2026 08:55:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4D91F000D9;
 Thu, 24 Dec 2026 08:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798102535;
 bh=CrgZPjWN0fkSBohnnGMlDXU6BlZNHZrdAVucWNuRQJ4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lT5TzWHj+VDwCbQNKwSeP4YKyWVZm7G1GlLkkGyApLTVl4sWvTyAnjzzrjDfMrIE6
 RBWEkmBzCbn40AXo0j+8GxlxRwnbYfjGdAiP9r+M6NxlMYopqOVGorV9YFp17fROEZ
 GpVZg9inAnVy02mXYZGpSHgNsrfrX0rtIxsZklObe4kJk+516YK5Xg3xj7EV3Mvp7v
 tCI7usfBmemq2SJiqQdLc2g1bpMz//PwIUZ+KyMv0AmiqmivXky4JBae6GGindFJbw
 kJ1LuFd9nVZBBaAVjdGFmm7rgfopwA6Mk7419UOm56IadYTKXDh0zhuxnV3v2Y66l7
 NqnY0plauyZlg==
Message-ID: <sashiko-outbox-287089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: display: himax,hx83112a: Add Retroid
 Pocket Duo Lite top panel
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-duolite-top-panel-v1-1-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
 <20261224-duolite-top-panel-v1-1-a06d7cbf8022@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 08:55:35 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: himax,hx83112a: commit message falsely claims
  rotation added
- [Low] dt-bindings: himax,hx83112a: new supplies lack per-panel rules
  and docs
--

commit 8041172172d5a06e647901f000736d7f707df3c3
Author: Aaron Kling <webgeek1234@gmail.com>

dt-bindings: display: himax,hx83112a: Add Retroid Pocket Duo Lite top panel

This commit adds the retroidpocket,duolite-panel-top compatible string and
three additional supply properties (vci-supply, vdd-supply, and vddio-suppl=
y)
to the Himax HX83112A panel binding.

> The panel is rotation 270 degrees to
> natural, so also add rotation as an allowed property.

[Severity: Low]
Does this sentence match the diff?  The patch does not touch rotation,
and panel-common.yaml already permits it via allOf and
unevaluatedProperties: false, so this sentence can be dropped.

> diff --git a/Documentation/devicetree/bindings/display/panel/himax,hx8311=
2a.yaml b/Documentation/devicetree/bindings/display/panel/himax,hx83112a.ya=
ml
> index 008a94608c424..9036dadd7f64f 100644
> --- a/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml

[ ... ]

> @@ -33,6 +36,10 @@ properties:
>    vsp-supply:
>      description: Negative source voltage rail
> =20
> +  vci-supply: true
> +  vdd-supply: true
> +  vddio-supply: true
> +
>  required:
>    - compatible
>    - reg

[Severity: Low]
Should vci-supply, vdd-supply, and vddio-supply be constrained per
compatible with if/then rules instead of being globally optional?

Commit "drm/panel: himax-hx83112a: Add Retroid Pocket Duo Lite Top Panel"
unconditionally requests all six supplies for retroidpocket,duolite-panel-t=
op,
whereas djn,9a-3r063-1102b only has the original three rails.  Leaving them
globally optional weakens dtbs_check for both panels.

These three properties also lack descriptions explaining which physical
rails they represent and how vdd-supply and vddio-supply differ from
vdd1-supply.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-duolite-to=
p-panel-v1-0-a06d7cbf8022@gmail.com?part=3D1
