Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CF7606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 15:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yx4eXXwv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AA9910E8B4;
	Sat,  5 Dec 2026 15:38:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B17810E8B4
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 15:38:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 717B443EA2;
 Sat,  5 Dec 2026 15:38:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CF0A1F0092B;
 Sat,  5 Dec 2026 15:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796485115;
 bh=B4vmNNV26nKA4qowxE7o/ZHEKx0H+ermUqWkEyxXsKg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Yx4eXXwvHqBIPFayVE3wchsm8ceV98GP8XpFNwxF+h4glSyvseQ/CV09qEFV0LYss
 8YebK67wO0x7RiWiPEHhcTkotVyvTgGrsqrFDd+/9131X9VQLiQ5gA6v998uakzkuT
 O6YqTqIfnHCHjvyLAmCwEhybftgHSOlMiHhCQN4EoTla/wsGkF+XXP+JAFiOQ0XhBZ
 Ndnb+qupqMbN1BrXXGoNI3sTvuyfMp84tBK8XmrK39TjAzajUUr2Ft8850ane0WvvN
 DK+a4FZNgLjZC9hqSRzh1fWq0H+s5f31F7CyXMVl9F+lRzilXD3sJlucfKkCyQ1zIV
 tPamL2xI955uQ==
Message-ID: <sashiko-outbox-251705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/v3d: Remove V3D 3.3 and 4.1 support
To: =?utf-8?b?TWHDrXJhIENhbmFs?= <mcanal@igalia.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-v3d-remove-33-41-v2-1-b87873c45c88@igalia.com>
References: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
 <20261205-v3d-remove-33-41-v2-1-b87873c45c88@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 15:38:34 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/v3d: V3D_MISCCFG_OVRTMUOUT exposed on V3D 4.2 in
  v3d_v3d_debugfs_ident()
--

commit 65147bf2622012333ff6969f7b4c3c0a5972f6fd
Author: Ma=C3=ADra Canal <mcanal@igalia.com>

drm/v3d: Remove V3D 3.3 and 4.1 support

This commit drops support for V3D 3.3 (BCM7268) and V3D 4.1 (BCM7278),
removing their device tree compatibles along with V3D 3.x/4.1-specific
registers, reset paths, and performance counter handling.

> diff --git a/drivers/gpu/drm/v3d/v3d_debugfs.c b/drivers/gpu/drm/v3d/v3d_=
debugfs.c
> index 634cc796ba232..938622c730d04 100644
> --- a/drivers/gpu/drm/v3d/v3d_debugfs.c
> +++ b/drivers/gpu/drm/v3d/v3d_debugfs.c

[ ... ]

> @@ -210,8 +194,6 @@ static int v3d_v3d_debugfs_ident(struct seq_file *m, =
void *unused)
>  		if (v3d->ver <=3D V3D_GEN_42) {
>  			seq_printf(m, "  BCG int:      %d\n",
>  				   (ident2 & V3D_IDENT2_BCG_INT) !=3D 0);
> -		}
> -		if (v3d->ver < V3D_GEN_41) {
>  			seq_printf(m, "  Override TMU: %d\n",
>  				   (misccfg & V3D_MISCCFG_OVRTMUOUT) !=3D 0);
>  		}

[Severity: Low]
Should the Override TMU printout and V3D_MISCCFG_OVRTMUOUT be removed
instead of being folded into the V3D 4.2 path?

Commit a7dde1b7a5c9 ("drm/v3d: Don't try to set OVRTMUOUT on V3D 4.x.")
notes that OVRTMUOUT was removed in V3D 4.x, and this patch itself drops
the V3D_CTL_MISCCFG write from v3d_init_core().

Keeping this printout under v3d->ver <=3D V3D_GEN_42 causes v3d_ident in
debugfs to report bit 0 of V3D_CTL_MISCCFG as Override TMU on V3D 4.2,
and the "Only V3D 4.x" comment added on V3D_MISCCFG_OVRTMUOUT in
v3d_regs.h contradicts that history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-v3d-remove=
-33-41-v2-0-b87873c45c88@igalia.com?part=3D1
