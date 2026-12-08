Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FE6606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+NhQfjq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70CA110F9D3;
	Tue,  8 Dec 2026 11:41:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5025310F9D8
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:41:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 38F4442CBF;
 Tue,  8 Dec 2026 11:41:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097DD1F00936;
 Tue,  8 Dec 2026 11:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730090;
 bh=5KHQP9J67bAo+3MxBf05ZmJNis2UiCsWnD/gQABScT4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=I+NhQfjqStu0C8Blse+7iwOLwU8YHGHc9HxHF25NivcRM7LzJ+nEaaXZO3WjlGuCt
 /AQFJSWOK/7X4CbNy7/ErQGyd1Fo2sDWW3u6YP0bOmwQGZntgfkL2Felks4hiWqf3v
 L3jfRyu3Gqp/G7gUiUdXmLyXMKPF3ooH2yzpTuNbo2/UWU/87489eIUHZb6qnhmg/6
 h57UIzzg/lqJCr4Bwvulk3XNtyRdubTytIa2GNe4pNKBMiBH8RQ8LyqEsVIX1AAnG7
 xU5mDDdAZBlukWtdul+B61Ore0ntrU8JxpR+SVDf1ole8Tk+cJen49j15DIE7jWEhW
 i3l9xMi5WDsLQ==
Message-ID: <sashiko-outbox-256311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 20/31] drm/bridge_connector: avoid detect-based HPD
 notifications for DisplayPort
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-20-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-20-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:41:29 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge_connector: check detect->type in
  drm_bridge_connector_detect_ctx()
- [Low] drm/bridge_connector: stale drm_bridge_connector_detect() in
  commit message
--

commit 260b8975c5a081a4cf775a7af0ee1e6b9ce2f7fb
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/bridge_connector: avoid detect-based HPD notifications for DisplayPort

This commit skips calling drm_bridge_connector_hpd_notify() from
drm_bridge_connector_detect_ctx() for DisplayPort connectors that have an
HPD bridge.

> When MST is active, the SST connector reports disconnected even though
> the physical DP link is still connected. drm_bridge_connector_detect()
> forwards this result to the bridge chain as an HPD notification.

[Severity: Low]
Should this refer to drm_bridge_connector_detect_ctx() instead?
drm_bridge_connector_detect() was replaced in a23d96ee6afb ("drm/display:
bridge_connector: Switch to .detect_ctx() connector helper").

> diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu=
/drm/display/drm_bridge_connector.c
> index ae76cc17f407c..ec2a332cdfdc5 100644
> --- a/drivers/gpu/drm/display/drm_bridge_connector.c
> +++ b/drivers/gpu/drm/display/drm_bridge_connector.c
> @@ -315,7 +315,10 @@ static int drm_bridge_connector_detect_ctx(struct dr=
m_connector *connector,
>  				return ret;
>  		}
> =20
> -		drm_bridge_connector_hpd_notify(connector, status, DRM_CONNECTOR_NO_EX=
TRA_STATUS);
> +		if (connector->connector_type !=3D DRM_MODE_CONNECTOR_DisplayPort ||
> +		    !bridge_connector->bridge_hpd)
> +			drm_bridge_connector_hpd_notify(connector, status,
> +							DRM_CONNECTOR_NO_EXTRA_STATUS);

[Severity: Medium]
Should this check detect->type instead of (or in addition to)
connector->connector_type?

drm_bridge_connector_init() takes connector->connector_type from the last
bridge in the chain, not from detect.  On a DisplayPort chain ending in a
different connector type, such as mdss_dp into acer-aspire1-ec.c
(DRM_MODE_CONNECTOR_USB), this guard is bypassed.

When msm_dp_bridge_detect() then reports disconnected during active MST,
drm_bridge_connector_detect_ctx() still calls
drm_bridge_connector_hpd_notify(), tearing down the active DP link and MST
topology while the cable is still plugged in.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D20
