Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05C4606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky+aqWj8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2ECBA10E348;
	Tue, 22 Dec 2026 08:23:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 724EB10E348
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:23:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1AD6140829;
 Tue, 22 Dec 2026 08:23:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C234F1F000D9;
 Tue, 22 Dec 2026 08:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797927792;
 bh=g+eEekkfGnFFGDIGBw3y8dElXNypVWiiJUzhq23jPIU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ky+aqWj8/HF5dbblJK7GcSRH5GcVSD4XcwATDva2fsm2Toq8tfWRIN2aQHT/Dnq+T
 w+jzsWgC7gtmS27yHr5OoxykqGd7ne7FdMNdRSoL5cB1qy5uDFT2de8WdcywMrP+Y2
 IS+wTCuZKc/DC18bHNafUFybm+KXQzyV7u9AKq71bkLppKao8syFc2VXT64ylwUCVe
 rJHsg4bqgAStPPTGMX65pVQjpdPlEw/YoN7S8beSTPfjXaAV0+CGE+Jm/ITCp6qMkd
 /aMpXdcIS0/c61g3N+MLL9uKki5cB2FV4Yaa2ByCTHtaiM6W42B83NQsXnDm2VWIGH
 v2l1ijDLU+0Yg==
Message-ID: <sashiko-outbox-283974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/11] drm/tidss: Remove the global dispc_common_regmap
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-beagley-ai-display-v8-8-fabb678aefee@ideasonboard.com>
References: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
 <20261222-beagley-ai-display-v8-8-fabb678aefee@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 08:23:11 +0000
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
- [Low] drm/tidss: REG() macro depends on implicit magic-named local
  variable dispc
--

commit 3dfa0320fb8c324c8649e5d181b22c52218bd351
Author: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

drm/tidss: Remove the global dispc_common_regmap

This commit removes the global dispc_common_regmap pointer and looks up
common register offsets via dispc->feat->common_regs instead.

> diff --git a/drivers/gpu/drm/tidss/tidss_dispc_regs.h b/drivers/gpu/drm/t=
idss/tidss_dispc_regs.h
> index 13ff00696c2e7..d0dfc3ad326cc 100644
> --- a/drivers/gpu/drm/tidss/tidss_dispc_regs.h
> +++ b/drivers/gpu/drm/tidss/tidss_dispc_regs.h
> @@ -47,12 +47,12 @@ enum dispc_common_regs {
>  };
> =20
>  /*
> - * dispc_common_regmap should be defined as const u16 * and pointing
> - * to a valid dss common register map for the platform, before the
> - * macros below can be used.
> + * The offsets of the common registers differ between the DSS versions. =
The
> + * macros below look up the offset from the common register map, and the=
y can
> + * only be used where 'struct dispc_device *dispc' is in scope.
>   */
> =20
> -#define REG(r) (dispc_common_regmap[r ## _OFF])
> +#define REG(r) (dispc->feat->common_regs[r ## _OFF])

[Severity: Low]
Should REG() avoid depending on a magic-named local variable dispc?
Documentation/process/coding-style.rst warns against macros that rely on
a local variable name in scope, and tidss_configure_oldi() already had to
add a local dispc just to use DSS_SYSSTATUS.

All common-register accessors (dispc_read(), dispc_write(), REG_GET(),
REG_FLD_MOD()) already take a struct dispc_device * explicitly, so REG()
ignores that argument and dereferences whatever dispc is in scope.  It
also couples tidss_dispc_regs.h to struct dispc_device in tidss_dispc.c.

Doing the common_regs lookup inside dispc_read() and dispc_write() and
switching the readl_poll_timeout() user in tidss_dispc.c to
read_poll_timeout() with dispc_read() would avoid this hidden dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-beagley-ai=
-display-v8-0-fabb678aefee@ideasonboard.com?part=3D8
