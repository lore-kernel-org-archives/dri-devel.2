Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F00606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxIlWGdQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 266C3112C0E;
	Fri, 11 Dec 2026 07:15:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8650C112C0E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:15:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 92DC961D06;
 Fri, 11 Dec 2026 07:15:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36F6C1F0093B;
 Fri, 11 Dec 2026 07:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973305;
 bh=Iapawn0nC3kB5S34ye3jFTi3Gy4g/XkUdcRgXznZAxM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RxIlWGdQJrGdl91fj3as+71Td54YCwID2Fqd7/f9WvSjGLzM43EVcaGKxX3uZ+ulm
 Cd9TapHqcx/xm7uE/3CvCLZ9uumQIIyqM0qyvV9nwOdAZ8kT5K2R4Ub4T7y/MNPkxO
 2RnSrT/cDSpNrL1jGbD7XylKW+1F88hgxepSrIFUj5wXjqJen8b3n7x/agXoexyxNV
 T/oMMiPVYAMbYMJAOMO9U9ROyKLQtwXWARREFQg2h0wqnxdd6udeCRrMPYTh9/mYyE
 QxpJSO16jwHwstdztLC+MMUlnlh0JcJ4l03Gu+0PKUUk1Wj0NxpTY0cqiRYuYg31w1
 VDvkgxpb4FBJg==
Message-ID: <sashiko-outbox-262749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/msm/dpu: don't reassign resources on color
 management changes
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065643.14520-2-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
 <20261211065643.14520-2-beat@softbase.tech>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:15:04 +0000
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
- [Medium] drm/msm/dpu: dpu_crtc_check_mode_changed() ignores
  already-reserved DSPPs
--

commit d58ffe3ba6de5a537319d975f685e867fa5ad3f1
Author: Beat M. Liechti <beat@softbase.tech>

drm/msm/dpu: don't reassign resources on color management changes

This commit stops reassigning CRTC hardware resources on
color_mgmt_changed in dpu_crtc_atomic_check(), and instead marks
mode_changed in dpu_crtc_check_mode_changed() when CTM or GAMMA_LUT is
enabled on a CRTC that had neither.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index 77a2d1f6700d0..8489cafdd7d89 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1516,6 +1516,12 @@ int dpu_crtc_check_mode_changed(struct drm_crtc_st=
ate *old_crtc_state,
>  	    (!clone_mode_requested && clone_mode_enabled))
>  		new_crtc_state->mode_changed =3D true;
> =20
> +	/* CTM and GAMMA_LUT need DSPPs, which are only reserved on modeset */
> +	if (new_crtc_state->enable &&
> +	    !old_crtc_state->ctm && !old_crtc_state->gamma_lut &&
> +	    (new_crtc_state->ctm || new_crtc_state->gamma_lut))
> +		new_crtc_state->mode_changed =3D true;
> +
>  	return 0;
>  }

[Severity: Medium]
Should this check whether the CRTC already has DSPPs assigned, rather than
testing old_crtc_state->ctm and old_crtc_state->gamma_lut?

When userspace clears both CTM and GAMMA_LUT (e.g. toggling Night Light
off), dpu_crtc_atomic_check() skips dpu_crtc_assign_resources(), so the
CRTC keeps its reserved DSPPs.  Re-enabling either before another modeset
then sets mode_changed =3D true even though DSPPs are already assigned.

Non-modeset atomic commits then fail with -EINVAL in drm_atomic_check_only(=
),
and commits with allow_modeset trigger an unnecessary full modeset.

Checking DSPP ownership in old_cstate->mixers would avoid this, provided
dpu_crtc_assign_resources() also clears mixers[i].hw_dspp to NULL when DSPPs
are not reserved (and clears mixers/num_mixers when !crtc_state->enable).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065643.1452=
0-1-beat@softbase.tech?part=3D1
