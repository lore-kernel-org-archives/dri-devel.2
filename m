Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942FC606A688
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYXkBGqH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0505110F01D;
	Mon,  7 Dec 2026 07:51:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5BCC10F01F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:51:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 86AA54148F;
 Mon,  7 Dec 2026 07:51:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7231F00A07;
 Mon,  7 Dec 2026 07:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796629886;
 bh=bOpZFgprui0p22srSSHySUh1wHQb/h2pKmxrtHYZX4o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eYXkBGqHo7oo27UszdtSdsi/89gSd5Jn2ATkOs+DyHWxrDV8F2vjPn1tJf7B4mzv/
 SMMKFSIDb4+jaLcPT+7l/uD5FaDeLkDq1NnpFWz36nM8CLBOp3QgssDLyhYMvkGfE6
 iihiRQypsVLKA/8dLw44SlKKbqH5vaotO8881TTC9N6oD+n25K3BRguK+NvT8zT5L4
 V7ABpOxr67s4Ccf44uTl9NZcPSmfGb3QcWvPVxO1hCEgaou3AWfzquU7HgA4vPbWVv
 Nk7KmWOgjow8lcNQozenNNjEL9eGEV+/iyqk5kqvCQ9D1V/MGNKlddAdCHYAO3YHIF
 5VBYeR2njvWVQ==
Message-ID: <sashiko-outbox-253512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/panel: ili7807s: Add WLED supply
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
References: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
 <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:51:25 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel: ili7807s enables WLED in prepare() instead of
  backlight lifecycle
--

commit c05c5b3cdc6a7804a65b4a2c24d16909668c0032
Author: Arpit Saini <arpit.saini@oss.qualcomm.com>

drm/panel: ili7807s: Add WLED supply

This commit adds the wled regulator to ili7807s_supplies[] so it is
enabled and disabled in bulk along with vddi, avdd, and avee.

> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c b/drivers/gpu/=
drm/panel/panel-ilitek-ili7807s.c
> index 12b491b0bca4c..eba74f2677ed7 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> @@ -38,6 +38,7 @@ static const struct regulator_bulk_data ili7807s_suppli=
es[] =3D {
>  	{ .supply =3D "vddi" },
>  	{ .supply =3D "avdd" },
>  	{ .supply =3D "avee" },
> +	{ .supply =3D "wled" },
>  };

[Severity: Medium]
Does adding wled to ili7807s_supplies[] power the backlight on too early
and keep it energized while blanked?

ili7807s_prepare() enables ctx->supplies via regulator_bulk_enable(),
which schedules all bulk supplies concurrently without ordering.  This
asserts wled before rail stabilization, ili7807s_reset(), panel init,
and active video scanout, which can cause power-on flashes or artifacts.

Because ili7807s_bl_update_status() only sends DCS brightness commands
and ili7807s_panel_funcs has no enable or disable callbacks, blanking
the backlight or setting brightness to 0 leaves the WLED driver powered
on while the panel stays prepared, wasting power.

During teardown, wled also remains powered through ili7807s_off() and
reset assertion in ili7807s_unprepare() until regulator_bulk_disable().
Requesting wled separately and gating it on backlight (or panel enable
and disable) transitions would keep it aligned with active display use.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-wled-suppl=
y-series-v2-0-8bec8c11c578@oss.qualcomm.com?part=3D2
