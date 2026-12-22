Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D883C606A68C
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCDQ6kmD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A23810E0E5;
	Tue, 22 Dec 2026 21:27:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF92810E0E5
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:26:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 71CBA418DF;
 Tue, 22 Dec 2026 21:26:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43C161F000DC;
 Tue, 22 Dec 2026 21:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797974818;
 bh=xcHbh1mEj5jA+a9ZsbbOIvyuiHreqwq4eGP0VKigmAQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dCDQ6kmDbfTrD1+WXe0M1WN7Z2cjv6qh2dlCefRas/Emg8YCWOymOaxlfdz7b6qRt
 FKPaTXS/X7RAIstisVTtocbTFNe04eRZyUtRyXcLzNwoPSe8+oOBr5rtMXIDO32qT5
 8AqHqnTT/jBuwLmfhAFa2arBjAbCpljkULRyx/q36E3r9pKZY51vGeXkAtuNPhCCmE
 qAG6ASlkUCsYzPZk6wd/obNkpVo36SPfEdfVr90NCEu6lehOxweVepAIAUoBRj3aGE
 wXiOcn8zEEPG24dQ0DFYTflojinXB+vyT5RIJkOHFQZW7hBs3G4u3UPyB60oQbG69D
 Ts+KRuokl6AbA==
Message-ID: <sashiko-outbox-285036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] drm/gma500: free the Oak Trail HDMI encoder on unload
To: "Alexander Kamanin" <alex@kmn.io>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222212018.3011767-5-alex@kmn.io>
References: <20261222212018.3011767-1-alex@kmn.io>
 <20261222212018.3011767-5-alex@kmn.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:26:57 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/gma500: Fixes trailer cites 1b082ccf5901 instead of
  9bd81acdb648
--

commit 645c9839e8d16f6b9c0e4e4664d9a47b2b110e04
Author: Alexander Kamanin <alex@kmn.io>

> drm/gma500: free the Oak Trail HDMI encoder on unload
>
> The destroy hook of the Oak Trail HDMI encoder only cleans the encoder
> up and never frees the gma_encoder, so every unload leaks it. Use
> gma_encoder_destroy(), as the SDVO encoder does.
>
> The LVDS and Cedarview encoders leak as well and are not changed here.
> Some of them need more than this: for example, the Poulsbo LVDS encoder
> also leaks its private data, and cdv_intel_lvds_destroy() and
> cdv_intel_dp_destroy() still use the encoder after its destroy hook has
> run.
>
> Found by code inspection.
>
> Fixes: 1b082ccf5901 ("gma500: Add Oaktrail support")
> Signed-off-by: Alexander Kamanin <alex@kmn.io>

[Severity: Low]
Should the Fixes tag cite 9bd81acdb648 ("gma500: Convert Oaktrail to work
with new output handling") instead of 1b082ccf5901 ("gma500: Add Oaktrail
support")?

In the original Oak Trail commit, oaktrail_hdmi_init() allocated one
struct psb_intel_output for both the connector and encoder, so the encoder
destroy hook could not free it.  The separate encoder allocation that
leaks on unload was introduced later:

  Fixes: 9bd81acdb648 ("gma500: Convert Oaktrail to work with new output ha=
ndling")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222212018.3011=
767-1-alex@kmn.io?part=3D4
