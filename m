Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA38606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDNKxa7l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2496410FA55;
	Mon, 14 Dec 2026 20:39:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55B2810FA55
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:39:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 73F6B61920;
 Mon, 14 Dec 2026 20:39:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 193071F00936;
 Mon, 14 Dec 2026 20:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797280749;
 bh=KWYxKxHtGgjEz6yAEy6cgBdh2flMNi6NdEWAkHgmob8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HDNKxa7lpsEmuSoO1EgiRN+1Nr+VoBMptzqX6swvNiqQf0ZOy1pQmupO4iLsiGjve
 SUJcMt5cgRtg5McFK2xlCFsvKTrYZrAwWHmY/x7cFzYwgiQfT43D645E1kYmJV+a/J
 z7cxOHRKsSpDY2KPq/k7dN1bMRrsxBfsKviVQ3WApmvPEsmhjRmdsTROJUrDcCjVw+
 PBmpGyo2O0f+7/FnrqTQ6YJzH1zBk6C35+aYlkuYVJIdFEs1wOI71Le8+KlTkOBL0N
 OGBaJJ3tmQ9waTHfnpv7RA4h9trYtSbIoZUaS+h7GNOlZms9CutsgkGFBNJnLHeEXd
 ddukDvappPpiQ==
Message-ID: <sashiko-outbox-269446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/bridge: inno-hdmi: reset DDC segment pointer per
 I2C transfer
To: "Dominique Belhachemi" <domibel@debian.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214202652.12746-1-domibel@debian.org>
References: <20261214202652.12746-1-domibel@debian.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:39:08 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: inno-hdmi: missing Fixes trailer referencing commit
  412d4ae6b7a5
--

commit f62ccb9b17a4a6174eea26e3663797f9f1c84d01
Author: Dominique Belhachemi <domibel@debian.org>

> drm/bridge: inno-hdmi: reset DDC segment pointer per I2C transfer
>
> The segment_addr and ddc_addr fields need to be reset per I2C transfer
> to avoid stale values. The reset wasn't required on simple displays with
> only one segment, but modern displays with two or more segments end up
> with corrupt EDIDs.
>
> This was found on a StarFive VisionFive 2 SBC.
>
> Signed-off-by: Dominique Belhachemi <domibel@debian.org>
> Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>

[Severity: Low]
This fixes a bug introduced when inno_hdmi_i2c_xfer() was originally added
(before the driver moved to drivers/gpu/drm/bridge/inno-hdmi.c).  Should
this include:

  Fixes: 412d4ae6b7a5 ("drm/rockchip: hdmi: add Innosilicon HDMI support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214202652.1274=
6-1-domibel@debian.org?part=3D1
