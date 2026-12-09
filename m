Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD73606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tjrjsl58
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2481D112402;
	Wed,  9 Dec 2026 16:03:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71D791123E4
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:02:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 88CE661D3A;
 Wed,  9 Dec 2026 16:02:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13B911F0092B;
 Wed,  9 Dec 2026 16:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796832175;
 bh=gUBsXh5/diX8qIAPbcaidWMNaXqdwmt0QTFZYBCF45o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Tjrjsl58NT+g5D96Fvci0Sje3rLU3c5exVXCtV+q7nh5KghSYE9/yXfwJTsh8UJk+
 3ZRAjMiGb2q+m2Jg1xLso/mmkbK7tvhEmmxgivUFqW8AV/VQPdfzEf8K3PTeXu6Z6i
 /tLfNMpua8+m6AW9m5gnSMUzwnKslwmY8+I4JW5+J48Peq+0kQCXQCUeHLaF+XJy/7
 M7Vv6iGsbd5xHLWaMV7GDR/mcVuzeSoJPqaR9wMZIIZQakhKMRnlewx41FBmhcfN+p
 sFCDbDrGeE0ul6FZ8kd0dIiVQ8cSI7zFXdcENDXPK37sfvoVC8Qd/ceTXxrVPzBGvw
 SfGdKD/ippzQw==
Message-ID: <sashiko-outbox-259124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: display: panel: Add Renesas
 R63350-based panels
To: "Devon Openheim" <devopenm@proton.me>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-renesas-r63350-panel-v1-1-7b15fc57c50d@proton.me>
References: <20261209-renesas-r63350-panel-v1-0-7b15fc57c50d@proton.me>
 <20261209-renesas-r63350-panel-v1-1-7b15fc57c50d@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:02:54 +0000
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
- [Low] dt-bindings: display: panel: unused panel_in label in
  renesas,r63350.yaml
--

commit baa7586816204a7f5fa9dc4d349464d230598a6e
Author: Devon Openheim <devopenm@proton.me>

dt-bindings: display: panel: Add Renesas R63350-based panels

This commit adds a Device Tree binding schema for Renesas R63350 MIPI-DSI
panels and adds a corresponding MAINTAINERS entry.

> diff --git a/Documentation/devicetree/bindings/display/panel/renesas,r633=
50.yaml b/Documentation/devicetree/bindings/display/panel/renesas,r63350.ya=
ml
> new file mode 100644
> index 0000000000000..aedcf362090f2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/renesas,r63350.yaml

[ ... ]

> +            port {
> +                panel_in: endpoint {
> +                    remote-endpoint =3D <&mdss_dsi0_out>;
> +                };
> +            };

[Severity: Low]
Can the panel_in label be dropped from this example?  Nothing in the
example references &panel_in, so scripts/dtc/dt-check-style --mode=3Dstrict
flags it as an unused label, which new bindings are expected to pass
without warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-renesas-r6=
3350-panel-v1-0-7b15fc57c50d@proton.me?part=3D1
