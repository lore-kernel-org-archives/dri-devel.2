Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F48606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVzrb9d7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7FE110F526;
	Fri, 11 Dec 2026 19:56:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D11510F526;
 Fri, 11 Dec 2026 19:56:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2EB8644717;
 Fri, 11 Dec 2026 19:56:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7901F01563;
 Fri, 11 Dec 2026 19:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797018966;
 bh=/4RdlpbmLtN75j6gBjhAtkbBcXqGtsday5Lg2J86YV4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nVzrb9d7IavUR9MZ1DCVFMeHJSgJv70q/BDzfecZ18/qyPx5deL3btSe+I+gn0r/7
 e3XHHLYqpABSgIXhVrUbMuW8IK95GApW1uWbfiR7ovRq+YAf1D/zcaJuy3j659M8Ed
 2t2mKytgn8x8N7z73QNbZsleQyuReOKT0+HnKwck1cGuzu5q9ESsT2XVIteH2f865m
 GhB8692FCNXVUBud6gtrONzsBFtt1k203mweb8MZa2zDFQkJ1f4pjQlpj4qYNTFJ5C
 uOml9NK3ydsjau9jFutSNyRS14AQRv/xc//lOCWRFC9543xlpnRrAiBkOFvPyj40St
 XPIUfHUV/JVLQ==
Message-ID: <sashiko-outbox-264470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/ras: Show retired page addresses in hex
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261211194910.3856703-5-rodrigo.vivi@intel.com>
References: <20261211194910.3856703-4-rodrigo.vivi@intel.com>
 <20261211194910.3856703-5-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:56:05 +0000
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
- [Low] drm/ras: display-hint: hex on uint address is ignored by ynl
  _decode()
--

commit 84af644914d4c512de1ab5019f5a9cd16b767212
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/ras: Show retired page addresses in hex

This commit adds display-hint: hex to the retired page address attribute
in the drm_ras netlink YAML spec and updates the ynl output example in
Documentation/gpu/drm-ras.rst.

> diff --git a/Documentation/gpu/drm-ras.rst b/Documentation/gpu/drm-ras.rst
> index edc2436c2ddc6..e57b4048b5e44 100644
> --- a/Documentation/gpu/drm-ras.rst
> +++ b/Documentation/gpu/drm-ras.rst
> @@ -162,8 +162,8 @@ Example: List the retired pages of a given node
>  .. code-block:: bash
> =20
>      sudo ynl --family drm_ras --dump get-retired-pages --json '{"node-id=
":2}'
> -    [{'address': 12806983680, 'size': 4096, 'status': 'retired'},
> -     {'address': 12806987776, 'size': 4096, 'status': 'retired'}]
> +    [{'address': '0x2fb5b1000', 'size': 4096, 'status': 'retired'},
> +     {'address': '0x2fb5b2000', 'size': 4096, 'status': 'retired'}]
> =20
>  Example: Query the maximum number of retired pages of a given node
> =20
> diff --git a/Documentation/netlink/specs/drm_ras.yaml b/Documentation/net=
link/specs/drm_ras.yaml
> index 7cab426855681..d74fa7d229b33 100644
> --- a/Documentation/netlink/specs/drm_ras.yaml
> +++ b/Documentation/netlink/specs/drm_ras.yaml
> @@ -168,6 +168,7 @@ attribute-sets:
>          name: address
>          type: uint
>          doc: Device address of the retired page.
> +        display-hint: hex
>        -
>          name: size
>          type: uint

[Severity: Low]
Does ynl actually apply display-hint: hex to a uint attribute?

SpecAttr.__init__() in tools/net/ynl/pyynl/lib/nlspec.py classifies uint
as is_auto_scalar.  In tools/net/ynl/pyynl/lib/ynl.py, YnlFamily._decode()
only checks attr_spec.display_hint in the fixed-width scalar branch, not
in the is_auto_scalar branch.

As a result, ynl still prints retired page addresses as decimal integers
rather than the hex strings shown in Documentation/gpu/drm-ras.rst.
YnlFamily._decode() needs to call self._formatted_string() for
display_hint in the is_auto_scalar branch as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211194910.3856=
703-4-rodrigo.vivi@intel.com?part=3D1
