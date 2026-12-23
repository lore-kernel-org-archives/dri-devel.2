Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A17E606A338
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTZdhrIY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE61710E415;
	Wed, 23 Dec 2026 17:29:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 716AE10E415
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:29:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 327704049D;
 Wed, 23 Dec 2026 17:29:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049641F000D9;
 Wed, 23 Dec 2026 17:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798046941;
 bh=T4fF04PW+DNgJSXRxcV//CH0ch+0iNQg4FGpjTxZD30=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mTZdhrIY/j2N6mj3vCOB6bBq51/Vyd4pNZapVQGFypzoid71j9VgXs+hLznM11JJ8
 VaJJQ4ponKi+ec0zbrtKTfNwt76v7HvGSuPjeavVa1AmQMfk5TZO56h5xZ6K3pVBGD
 aCJx5lt9RWnGPoIPEOW7IAPN2MnHm0Hy8MJFAYPQ8jVy3pjQFvRp10ahTiMjEyU6oL
 MS0Jf8K40F0y/Xd38vJVF4azZ900LMPsmmHrYLw5cPeQdiC1cMlHBzFTU2AkgcFTta
 YnaeMQgHhh8gstUSJkshRZ2Ztx5LlbNUmDtoolpqxZEMtQDpHWg49ZVEhpsw7HsokA
 bud8erC19rQYQ==
Message-ID: <sashiko-outbox-286479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/gma500: convert to using is_hdmi and has_audio from
 display info
To: "Archit More" <architmore303@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223171846.17323-1-architmore303@gmail.com>
References: <20261223171846.17323-1-architmore303@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 17:29:00 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/gma500: incomplete conversion of drm_detect_monitor_audio()
  callers
--

commit 5d1695441f90794c678121e3295568e13e05db8c
Author: Archit More <architmore303@gmail.com>

drm/gma500: convert to using is_hdmi and has_audio from display info

This commit converts cdv_hdmi_detect() and psb_intel_sdvo_hdmi_sink_detect()
to read is_hdmi and has_audio from connector->display_info instead of calli=
ng
drm_detect_hdmi_monitor() and drm_detect_monitor_audio().

[ ... ]

> diff --git a/drivers/gpu/drm/gma500/psb_intel_sdvo.c b/drivers/gpu/drm/gm=
a500/psb_intel_sdvo.c
> index 3ca11aad569d9..1a6826b671ee9 100644
> --- a/drivers/gpu/drm/gma500/psb_intel_sdvo.c
> +++ b/drivers/gpu/drm/gma500/psb_intel_sdvo.c
> @@ -1289,8 +1289,8 @@ psb_intel_sdvo_hdmi_sink_detect(struct drm_connecto=
r *connector)
>  		if (edid->input & DRM_EDID_INPUT_DIGITAL) {
>  			status =3D connector_status_connected;
>  			if (psb_intel_sdvo->is_hdmi) {
> -				psb_intel_sdvo->has_hdmi_monitor =3D drm_detect_hdmi_monitor(edid);
> -				psb_intel_sdvo->has_hdmi_audio =3D drm_detect_monitor_audio(edid);
> +				psb_intel_sdvo->has_hdmi_monitor =3D connector->display_info.is_hdmi;
> +				psb_intel_sdvo->has_hdmi_audio =3D connector->display_info.has_audio;
>  			}
>  		} else
>  			status =3D connector_status_disconnected;

[Severity: Low]
Should the remaining drm_detect_monitor_audio() callers in gma500 also be
converted to connector->display_info.has_audio?

Three other call sites in drivers/gpu/drm/gma500/ fetch the EDID via
drm_get_edid() and call drm_detect_monitor_audio():
psb_intel_sdvo_detect_hdmi_audio() in psb_intel_sdvo.c (currently unused),
and cdv_intel_dp_detect() and cdv_intel_dp_detect_audio() in cdv_intel_dp.c.

Converting them would remove gma500's remaining dependency on
drm_detect_monitor_audio() and keep psb_intel_sdvo.c consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223171846.1732=
3-1-architmore303@gmail.com?part=3D1
