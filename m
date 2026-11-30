Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65393606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEpmJpI3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDDBE10E1F6;
	Mon, 30 Nov 2026 02:42:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B65810EA20
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:42:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 058A94226F;
 Mon, 30 Nov 2026 02:42:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7BC81F00896;
 Mon, 30 Nov 2026 02:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796006571;
 bh=8vkcOSV1QZgsFfgeTapfqg7zVwOYU4NNb75SLrvLNiE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UEpmJpI3iE3AxBaBCQHIzTyDjOKd9F583US3zvARNhGyf+t/If8BlxjAQ+YR/uOGX
 eWoyP9SuhML0EleCqEEz5ZCaiYzhfpAvWC4nSTHFBrGv0Ph/X1884lFDuVQHQWRE+e
 KyVfEPytqxaphAKY3IQi7hgsIlFDdrNOe0j7qWQAv0ZGqqjYoLiyFEVpLZYOzJxcMy
 2d6R6XgDCSpzJtalIDXkdmzcLIHXybEyw5UKdv4HGK40jh/+YydoVRbFt7xiD00Lbu
 M+1lDQVTQ1rYHU18blw1JAQsGvBqnsOSUNI5qgHnofU04MHi7Sceh6V2lrjfaa7UUj
 sdZCuRWoz4okA==
Message-ID: <sashiko-outbox-240256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/5] drm/bridge: trilinear: add the DPTX hardware layer
To: "Luo Liu" <Luo.Liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130022510.762141-3-Luo.Liu@cixtech.com>
References: <20261130022510.762141-1-Luo.Liu@cixtech.com>
 <20261130022510.762141-3-Luo.Liu@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 02:42:51 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: trilinear: off-by-one retry check in
  dptx_hw_link_clock_recovery()
--

commit 79d7005f35e737f691dac4559a73f058da476746
Author: Luo Liu <Luo.Liu@cixtech.com>

drm/bridge: trilinear: add the DPTX hardware layer

This commit adds the register, AUX, DPCD, link training, and stream setup
hardware layer for the Trilinear DisplayPort transmitter.

> diff --git a/drivers/gpu/drm/bridge/trilinear/dptx_hw.c b/drivers/gpu/drm=
/bridge/trilinear/dptx_hw.c
> new file mode 100644
> index 0000000000000..df4ba883edbaa
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/trilinear/dptx_hw.c
[ ... ]
> +static int dptx_hw_link_clock_recovery(struct dp_hw *hw, struct phy *phy,
> +				       u8 lane_cnt)
> +{
> +	u8 link_status[DP_LINK_STATUS_SIZE];
> +	u8 prev[DPTX_MAX_LANES];
> +	bool train_done =3D false;
> +	int tries =3D 0;
> +	int i;
> +	int ret;
> +
> +	ret =3D dptx_hw_link_set_pattern(hw, DP_TRAINING_PATTERN_1);
> +	if (ret < 0)
> +		return ret;
> +
> +	memset(prev, 0xff, lane_cnt);
> +
> +	for (i =3D 0; i < 512; i++) {
> +		ret =3D dptx_hw_link_vs_emph(hw, phy, lane_cnt);
> +		if (ret)
> +			return ret;
> +
> +		drm_dp_link_train_clock_recovery_delay(&hw->aux, hw->dpcd);
> +		ret =3D drm_dp_dpcd_read_link_status(&hw->aux, link_status);
> +		if (ret < 0)
> +			return ret;
> +
> +		train_done =3D drm_dp_clock_recovery_ok(link_status, lane_cnt);
> +		if (train_done)
> +			break;
> +
> +		if (!memcmp(hw->train_setting, prev, lane_cnt))
> +			tries++;
> +		else
> +			tries =3D 0;
> +
> +		if (tries =3D=3D DP_MAX_TRAINING_TRIES)
> +			break;
> +
> +		memcpy(prev, hw->train_setting, lane_cnt);
> +		dptx_hw_link_adjust_train(hw, lane_cnt, link_status);
> +	}

[Severity: Medium]
Should prev be saved and dptx_hw_link_adjust_train() be called before
comparing hw->train_setting against prev?

Because memcmp() and the tries check run before dptx_hw_link_adjust_train()
updates hw->train_setting from link_status, each iteration compares the
setting just transmitted against the previous iteration's setting (starting
with 0x00 vs 0xff on the first pass).  As a result, the same drive setting
is transmitted 6 times instead of DP_MAX_TRAINING_TRIES (5), and when tries
reaches DP_MAX_TRAINING_TRIES the loop breaks before parsing the newly read
link_status, discarding any new voltage swing or pre-emphasis adjustment the
sink requested on that pass and failing clock recovery with -EIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130022510.7621=
41-1-Luo.Liu@cixtech.com?part=3D2
