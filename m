Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B103606A329
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/RUgYwR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9B4211291D;
	Thu, 10 Dec 2026 09:06:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5732E11291D;
 Thu, 10 Dec 2026 09:06:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3FAE9438FC;
 Thu, 10 Dec 2026 09:06:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12281F00A04;
 Thu, 10 Dec 2026 09:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796893567;
 bh=5DXbdF0e7oeQIidnahcf+6x1T2+1z/l26SUSbpBTCEU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n/RUgYwRkIONa4gwKfczrrJPmTN7EiMoGlX+5LRQ+1JzNXcBupRBg0e4LKnC/IPi1
 2BVd95CmV6Xc0NEb2rO/ITJrIT+N6DURmEFbErimRGABzgQbhO2fSqF5HgiyVIccoE
 692X0lNj5cKhobn8isC/qlOKluHGfDElVDJpdxmQZWIR7eIsTiyEDMFQDtaG0mIdg7
 NJqLCeouDMc7aDAP/kb4uZKG2pCNEc/kJm+GK3dpikwYyfd1jTlMwVLGmrtPdCxVjp
 Cvi2Eu144UApVx58zrZSryjF9qZmfwlkZwLxrDdaNQRSByeSNRC63rX8NgtCkdZ89q
 jovDLG6SVtocQ==
Message-ID: <sashiko-outbox-260615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] drm/displayid: add displayid_block_rev() helper
 for block revision
To: "Jani Nikula" <jani.nikula@intel.com>, dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <19fbd16f71e1666ed949679b31966a26f936aca3.1796893097.git.jani.nikula@intel.com>
References: <cover.1796893097.git.jani.nikula@intel.com>
 <19fbd16f71e1666ed949679b31966a26f936aca3.1796893097.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:06:06 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/displayid: unused displayid_block_rev() helper with
  unconverted caller
--

commit a75c6767d9297e4b318c397c4c3c191d1cb63144
Author: Jani Nikula <jani.nikula@intel.com>

drm/displayid: add displayid_block_rev() helper for block revision

This commit defines DISPLAYID_BLOCK_REV_MASK and adds an inline
displayid_block_rev() helper in drm_displayid_internal.h to mask the
revision field of a DisplayID block.

> diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/d=
rm_displayid_internal.h
> index 2177c19cae4c6..e47c2289ddc89 100644
> --- a/drivers/gpu/drm/drm_displayid_internal.h
> +++ b/drivers/gpu/drm/drm_displayid_internal.h
> @@ -97,12 +97,19 @@ struct displayid_header {
>  	u8 ext_count;
>  } __packed;
> =20
> +#define DISPLAYID_BLOCK_REV_MASK		0x07
> +
>  struct displayid_block {
>  	u8 tag;
> -	u8 rev;
> +	u8 rev;			/* see DISPLAYID_BLOCK_REV_MASK */
>  	u8 num_bytes;
>  } __packed;
> =20
> +static inline int displayid_block_rev(const struct displayid_block *bloc=
k)
> +{
> +	return block->rev & DISPLAYID_BLOCK_REV_MASK;
> +}

[Severity: Low]
Should add_displayid_detailed_1_modes() be converted to use
displayid_block_rev() here?

Neither displayid_block_rev() nor DISPLAYID_BLOCK_REV_MASK has any
callers in this commit or later patches in the series, leaving the new
helper unused.

Commit 8de994c733c0 ("drm/edid: Don't mark DisplayID Type VII YCbCr
4:2:0 timings preferred") is already in the tree and open-codes
block->rev & 0x7 in add_displayid_detailed_1_modes().  Converting it
gives the helper a caller without affecting backports of that commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796893097.gi=
t.jani.nikula@intel.com?part=3D1
