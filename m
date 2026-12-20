Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9AF606A325
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oM6BRIr3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 916BB10E1EB;
	Sun, 20 Dec 2026 05:02:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ECE010E1EB
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:02:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D5461402D5;
 Sun, 20 Dec 2026 05:02:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841ED1F000DA;
 Sun, 20 Dec 2026 05:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797742938;
 bh=giyleTa/I3YOEI1vM7PZxHRBSqeVoZ8oxVDkK8/XWkI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oM6BRIr3JUgsOTvgZ8aEDZ0KsdrgME81a7YAQ3AohAEIebTEEkS3t4b/gybl+PyXQ
 2uNnc/+pcXb8nMY8//zoXqsi1fCIQ1/u3sZA+iBj31zO2yF+kJlPVt+JKoexq0eC+I
 5YBQk2zWEYkf/TYrTRvZ+9USwbHroJNnAgl2Y1lNxwpAw3KFheJfJT4kiZ5vnE4c+D
 9Yg2ME1IxCXHQY9lU4wg2OggJFyrwM93/kSh8M6EfCDWFAJm72vuoB0RP3yCwK2h3U
 gKaOjzgPwFO1Lq+643QI9BSOQL8inEljw1hevPu4/gzVG9nFVujP7jvLaiZHTjfeNk
 z/2IGyL7ultnw==
Message-ID: <sashiko-outbox-280110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-1-e4a5719727f0@gmail.com>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
 <20261220-lg-lh500wx1-panel-v1-1-e4a5719727f0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 05:02:18 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: panel: missing reg in required for
  lg,lh500wx1-sd03
--

commit f2a855618a34169cd9bef4a8277c604201e84ed4
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

dt-bindings: display: panel: Document LG LH500WX1-SD03 properly

This commit moves the LG LH500WX1-SD03 panel binding out of
panel-simple-dsi.yaml into its own schema with separate vdd-supply and
vcc-supply regulators and a reset GPIO.

> diff --git a/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-=
sd03.yaml b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd0=
3.yaml
> new file mode 100644
> index 0000000000000..ab56fbab63665
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.ya=
ml

[ ... ]

> +required:
> +  - compatible
> +  - vdd-supply
> +  - vcc-supply

[Severity: Low]
Should reg be listed under required?

panel-simple-dsi.yaml previously required reg for this panel, and
mipi_dsi_host_register() skips DSI child nodes that omit reg.  Without
reg in required (right after compatible), dtbs_check will no longer
reject a panel node missing its virtual channel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-lg-lh500wx=
1-panel-v1-0-e4a5719727f0@gmail.com?part=3D1
