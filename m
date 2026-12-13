Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E15606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0YWs2zP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 722E710E06B;
	Sun, 13 Dec 2026 14:15:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E439A10E06B
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:14:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A816E43254;
 Sun, 13 Dec 2026 14:14:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769981F00936;
 Sun, 13 Dec 2026 14:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797171297;
 bh=sudkkrUD03lkD9+ATcEr1QoyDj4mX42H0ZyCb11MPnM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d0YWs2zPZDAFTqW4NGkXk8JFMd7wn/57GNcqwaRVSQDnugqS0OrXNN4PJNxCx/eyV
 sZVsRNu8rtqnDwtKq6wnFtlQ2v0C90wS98PkCZoB/WfWvYtLB5GzzNdSC4RvALTyZY
 QmhxN/ByJS1FAnnplgTsTkP8IQHwtxF3vBAQaJnTaPUjWCGxfOlhSuCVvFCfVGbf45
 +QiBoCrwo+q6fv+cmbdO41QSsnXRFjk/uenlelg+R/6nqLlrgXU91mHleQxTaXqGEc
 6lUDS6uIbmGAdDmKROTBIWC4bDfMwfL/SGbGKc2X26BNPqmTUtTXU9JsvKMbHAntX3
 RbhXBYMQB6nIA==
Message-ID: <sashiko-outbox-266852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dsi: don't log an error when the DSI PHY is not
 ready
To: "Yong Zhang" <zy349931@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213140558.9935-1-zy349931@163.com>
References: <20261213140558.9935-1-zy349931@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 14:14:57 +0000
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
- [Low] drm/msm/dsi: dsi_get_phy() omits dev_err_probe() on
  -EPROBE_DEFER
--

commit 5124568b3e5782bbd3744e45feae164249595883
Author: Yong Zhang <zy349931@163.com>

drm/msm/dsi: don't log an error when the DSI PHY is not ready

This commit removes the DRM_DEV_ERROR() calls from dsi_get_phy() when the
DSI PHY is not ready yet, returning -EPROBE_DEFER quietly instead.

> diff --git a/drivers/gpu/drm/msm/dsi/dsi.c b/drivers/gpu/drm/msm/dsi/dsi.c
> index 090726be5061f..cb458116f429e 100644
> --- a/drivers/gpu/drm/msm/dsi/dsi.c
> +++ b/drivers/gpu/drm/msm/dsi/dsi.c
> @@ -44,13 +44,11 @@ static int dsi_get_phy(struct msm_dsi *msm_dsi)
> =20
>  	of_node_put(phy_node);
> =20
> -	if (!phy_pdev) {
> -		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
> +	if (!phy_pdev)
>  		return -EPROBE_DEFER;
> -	}
> +
>  	if (!msm_dsi->phy) {
>  		put_device(&phy_pdev->dev);
> -		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
>  		return -EPROBE_DEFER;
>  	}

[Severity: Low]
Should these paths use dev_err_probe(&pdev->dev, -EPROBE_DEFER, "phy driver
is not ready\n") instead of returning -EPROBE_DEFER directly?

Returning bare -EPROBE_DEFER omits the deferral reason from
/sys/kernel/debug/devices_deferred and drops the dev_dbg() output when
the PHY fails to probe or is disabled.  dev_err_probe() silences the
error log while keeping those diagnostics, matching msm_hdmi_get_phy().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213140558.9935=
-1-zy349931@163.com?part=3D1
