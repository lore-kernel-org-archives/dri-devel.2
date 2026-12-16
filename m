Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70FA606A326
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=V0W/30NZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 431BC10E146;
	Wed, 16 Dec 2026 05:08:24 +0000 (UTC)
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF2E110E146
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:08:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797397692; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=m3OUDB7/cSksbIkN5C0KHI35p/Rj8v38IOhqIRP5IEp7ec+LCD28mci00rIh69AGm53IXkEe8tb52Z7WRWlcgKv9YZwonw4pHz7GlALmmknowCKj7LLjs415MQXQIlBKOB9td5HLQtXcIihc0FkbldgG2kGe5jm+kV5ROnb0Npw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797397692;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=rkLsJEiKz+F9VWoTk2aUyHUv3nt4U860gQCPWzV7zcM=; 
 b=AjnvIlljg8f61sVRzjQotwmJIStXCR/qYf2Ux3jj3bXG3PTQAGnvh0RrZE2PY2NlnDuncNRuE/sPYc7vcrdV7qKOULmssrnXYExxQZaH576v70C07rAPVU+JLIFa5tVwaGiDm95uEgNnKd1O2C9g42w8iBjOyFEuB5wkFN1T+4A=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=icenowy.me;
 spf=pass  smtp.mailfrom=uwu@icenowy.me;
 dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256;
 b=V0W/30NZF92ssFTl41mYu8nCINgdSB9zhqZfwOsbAh+XxXPBx26oBwAp9H0pA6tt43mTmTKB+l6gJkVH3klwOZir5dX7lWC3kiqMxgNG0O+jkX5KaUmNrCTD3eTSwg6s+MR7vSWSaOzibTvHzTRAITVTZ/4p3MgWEqOtqec9LXed5QmNJJlLXF7M2yBuIIATMTQYmnD9qqskz6kCkZgwLLUOWp3jT4qxbLoRYb8N35jV6P4G80+k8N2Mguh6yyDLOY07cvUV/tB+o1WBewrGebTBnxIOxA7fTds4+cSgAXDnuuSErva9z4010GwoDeMataQWdobmjcH6Wl7KRwfzQw==;
 c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1;
 bh=rkLsJEiKz+F9VWoTk2aUyHUv3nt4U860gQCPWzV7zcM=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797397690305426.25496686487213; 
 Tue, 15 Dec 2026 21:08:10 -0800 (PST)
Message-ID: <dea1769a7a799dac227663d2e26d57fa073404f3.camel@icenowy.me>
Subject: Re: [PATCH] drm/imagination: Clarify expectations of experimental
 support
From: Icenowy Zheng <uwu@icenowy.me>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti	
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 13:07:57 +0800
In-Reply-To: <20261215-exp-hw-support-doc-update-v1-1-3a0543cad5f7@imgtec.com>
References: <20261215-exp-hw-support-doc-update-v1-1-3a0543cad5f7@imgtec.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 2026-12-15=E4=BA=8C=E7=9A=84 16:30 +0000=EF=BC=8CAlessio Belle=E5=
=86=99=E9=81=93=EF=BC=9A
> Cores marked as experimental are those known to be somewhat working
> beyond booting the firmware, but are missing the level of testing
> required to confirm that UAPI, driver and firmware won't need any
> further updates to fully support them.
>=20
> Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
> ---
>  drivers/gpu/drm/imagination/pvr_device.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/i=
magination/pvr_device.c
> index 992509d95d28..7a6cdad4ea6b 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.c
> +++ b/drivers/gpu/drm/imagination/pvr_device.c
> @@ -518,7 +518,9 @@ MODULE_PARM_DESC(exp_hw_support, "Bypass runtime chec=
ks for fully supported GPU
>   * version of the driver.
>   *
>   * @PVR_GPU_UNKNOWN: Cores that are unknown to the driver. These may not=
 even exist.
> - * @PVR_GPU_EXPERIMENTAL: Cores that have experimental support.
> + * @PVR_GPU_EXPERIMENTAL: Cores that have experimental support. This typ=
e of support
> + *                        comes with no guarantees: it may be broken, re=
quire UAPI,
> + *                        driver and/or firmware updates, and may be rem=
oved.

Well, I think that there's currently no BVNCs listed as
PVR_GPU_EXPERIMENTAL after 36.52.104.182 is promoted to PVR_GPU_SUPPORTED,
although things like 36.56.104.183 or BXE-* are tested by the community and
might satisfy this criteria here.

Thanks,
Icenowy

>   * @PVR_GPU_SUPPORTED: Cores that are supported and maintained.
>   */
>  enum pvr_gpu_support_level {
> @@ -560,7 +562,7 @@ pvr_check_gpu_supported(struct pvr_device *pvr_dev,
>  			return -ENODEV;
>  		}
> =20
> -		drm_warn(drm_dev, "Running on unsupported hardware; you may encounter =
bugs!");
> +		drm_warn(drm_dev, "Running on hardware with experimental support; you =
may encounter bugs!");
>  		break;
> =20
>  	/* NOTE: This code path may indicate misbehaving hardware. */
>=20
> ---
> base-commit: a7ab3246e5632c92a100e7582d08b1b86ba4205d
> change-id: 20261215-exp-hw-support-doc-update-8d6a465c7942
>=20
> Best regards,
> -- =20
> Alessio Belle <alessio.belle@imgtec.com>
