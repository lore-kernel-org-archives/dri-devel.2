Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBA1606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMDN+WuU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D270E10E3F9;
	Sun, 27 Dec 2026 07:22:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 577B510E3F9
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:22:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3F06960154;
 Sun, 27 Dec 2026 07:22:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4DA1F000DA;
 Sun, 27 Dec 2026 07:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798356136;
 bh=NehIdasEKe2GVXAEChsv8bN+QGz+hVQjVPRRFh77Zu8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gMDN+WuUNuTG2zJE7k3iQaznfRHkgYPbvwjGvT9Vt7Swj2fdnALjat7gdwOl95Wz1
 mCNgoNa6vg5y7R2Z7K2k2RfyXiz/2totiR9Rfdwjzz/DUr0djDzq6u9dkHXCKtjvjy
 JCCJ007pUl0XqMZEY90obpH8+qq6GP+8D2IRWYObCzdrf22UAc0dBPtsc5xUBZ8Fwe
 IapIT4BEvcCX7IsmQSvNuKXS76jbAmaqKNZ4y5ouWmT2sMfe2fyeOEF1ufDI0CXYfw
 otLuzyIadZz3ieT/Tdik/1RiTYSJRfgYnlJ+WtovG6TZ8bVJFQ5dzRWH6Wkzo3E1Wy
 pEWUyq6GmaqMw==
Message-ID: <sashiko-outbox-289453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/7] dt-bindings: display: panel: add LG SW43103
To: "Abdur Rofik" <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 dmitry.torokhov@gmail.com
In-Reply-To: <20261227071544.11513-3-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
 <20261227071544.11513-3-rofikcoga@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 07:22:15 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: panel: bare DDIC compatible lg,sw43103 omits panel
  model
--

commit 9a671021ec6f82ba17754581e4465bef1ea6cf25
Author: Abdur Rofik <rofikcoga@gmail.com>

dt-bindings: display: panel: add LG SW43103

This commit adds the Devicetree binding schema for the LG SW43103
command-mode AMOLED panel used on the LG V60 and adds a MAINTAINERS
entry for it.

> diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.y=
aml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
> new file mode 100644
> index 0000000000000..971547c48bd6f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
> @@ -0,0 +1,67 @@

[ ... ]

> +description:
> +  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (t=
imelm).
> +  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interf=
ace.
> +
> +allOf:
> +  - $ref: panel-common.yaml#
> +
> +properties:
> +  compatible:
> +    const: lg,sw43103

[Severity: Low]
Should compatible pair a panel-specific compatible with lg,sw43103
instead of using the bare DDIC identifier alone?

SW43xxx part numbers identify display driver ICs rather than complete
panel assemblies, as seen with SW43404 in boe,bf060y8m-aj0.yaml and
SW43408 in commit dbb5d6010c1e ("dt-bindings: panel: sw43408: adjust to
reflect the DDIC and panel used").

Binding the LG V60's 1080x2460 timings and DSC setup to bare lg,sw43103
locks that into DT ABI.  If another panel using the SW43103 DDIC is
added later, the binding would need a retrofit and the driver would have
to keep lg,sw43103 as a legacy match, as in panel-lg-sw43408.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227071544.1151=
3-1-rofikcoga@gmail.com?part=3D2
