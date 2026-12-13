Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C23B606A32D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aos6OaW2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6ADDA10E330;
	Sun, 13 Dec 2026 08:54:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74ACE10E3EF
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:54:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 684216192B;
 Sun, 13 Dec 2026 08:54:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56B51F00936;
 Sun, 13 Dec 2026 08:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797152064;
 bh=rHKDQvorpub6YdF9R+rpoj6WLdDpY+x6prpC9/GL4MI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Aos6OaW2S4JOzaPDMziEAXnOqdc89f4CDO+YPUJximOA7cTfUus+ujIkETsi1s2iw
 i5czypVbCISm+t+h76czUzSLdqzzh6VlRcpbeq7Rad3S3OjfXHAWYDjSK8pYqSNfSG
 KZTGvUARCEurMndy4qrcHJskVXqcy4DkHznlZpd42t9HtIyjg0E4tCdE05pKlrKvrY
 0S8LMAMTIKdVDgrTRHm/xG6R8117Ax3/0qCOq54tYQ3wUBw2SK06cjoqrvWX7RXcn0
 us0DHB9tOnX0ETQGGrxdn/n4Lp1g/EpnX1ghmYivpq3VHT4BNzmOXL9F3gfyiaxzXL
 4hr4aSaLPd0gg==
Message-ID: <sashiko-outbox-266496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: soc: mediatek: Add the MT6983 VCP
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-vcp-v1-4-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
 <20261213-aries-vcp-v1-4-29d691be3039@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 08:54:23 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: soc: mediatek: missing examples section in
  mt6983-vcp schema
- [Low] dt-bindings: soc: mediatek: positional mbox-names rejects
  encoder-only nodes
- [Low] dt-bindings: soc: mediatek: inconsistent VCP name and Linux
  reference in schema
--

commit 3a162152ceb72ad779e2efb6a2f844716e063df4
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: soc: mediatek: Add the MT6983 VCP

This commit adds the Devicetree binding schema for the MediaTek MT6983
Video Companion Processor (VCP).

> diff --git a/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt69=
83-vcp.yaml b/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt698=
3-vcp.yaml
> new file mode 100644
> index 0000000000000..894c9798cbb65
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-vcp.=
yaml
> @@ -0,0 +1,99 @@

[ ... ]

> +title: MediaTek MT6983 Video Control Processor
> +
> +maintainers:
> +  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> +
> +description:
> +  The Video Control Processor runs firmware for video decode and encode.=
 The
> +  boot chain loads its firmware. Linux supplies a shared DMA window and =
uses
> +  the VCP mailboxes to communicate with the firmware after releasing res=
et.

[Severity: Low]
Should "Video Control Processor" here be "Video Companion Processor" to
match the commit message and existing MediaTek VCP bindings such as
Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml?

The description also refers to Linux ("Linux supplies a shared DMA
window..."), which goes against
Documentation/devicetree/bindings/writing-bindings.rst advising not to
mention Linux or OS-specific driver behavior in bindings.

[ ... ]

> +  mboxes:
> +    minItems: 1
> +    items:
> +      - description: Firmware ready mailbox
> +      - description: Video decoder mailbox
> +      - description: Video encoder mailbox
> +
> +  mbox-names:
> +    minItems: 1
> +    items:
> +      - const: ready
> +      - const: vdec
> +      - const: venc

[Severity: Low]
Does combining minItems: 1 with a positional items list in mbox-names
reject a valid encoder-only node?

Both mediatek,vdec-hw and mediatek,venc-hw are optional, so a node with
only the encoder and mbox-names =3D "ready", "venc" fails dtbs_check
because index 1 is fixed to const: vdec.

If all three mailboxes are always wired on MT6983, drop minItems: 1;
otherwise allow ready and venc without vdec and document when fewer than
three mailboxes are used.

[ ... ]

> +additionalProperties: false

[Severity: Low]
Should this standalone device binding include an examples section?

Documentation/devicetree/bindings/writing-schema.rst expects examples for
standalone device bindings, and without one make dt_binding_check never
validates a sample DTS node against these required properties, mailboxes,
or phandle-array definitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-vcp-=
v1-0-29d691be3039@yahoo.com?part=3D4
