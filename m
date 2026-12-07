Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AADC606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5Q0QXmg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8A2510E635;
	Mon,  7 Dec 2026 18:38:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAA1610F5CB
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:37:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D63B962146;
 Mon,  7 Dec 2026 18:37:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CD1D1F0093B;
 Mon,  7 Dec 2026 18:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796668674;
 bh=ifJI8/nM0QkNBqLmKkPEf8eUEe4CKfdYYVe7aVhc698=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=J5Q0QXmgNvJ0HT2lg0Cd5DVKgZXWp6tReWw4E6XqVVXEW7igErxttTt+ywZlfATvJ
 YlL5ZwJrYs9MS//41cFtqGEIQRVeMw7475lq4osDE7f/KE4bO4roQDS+mpLcryWBKi
 czeBlcVPY5ZpXMpAFSt51iXQ/RchZUHS3GrHIEFLQTqg8LuXzwRbx7sorowC4ES+zd
 XQIkbsF8fzKwLnOl3gVsOVEW8qMuj8zeGhM66HXcc0VuCxsOAxvLUttxyU7rHf32yZ
 QUSZ6fwt9lbaO7TX78QSaIc6nkq7GieJGD8yMoQod1Z8HaDO4WuWP+/yx3swvduyQE
 AFXSZOKpJ+Dug==
Message-ID: <sashiko-outbox-254752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/rockchip: cdn-dp: Fix runtime PM usage counter leak
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207171826.59058-1-s921975628@gmail.com>
References: <20261207171826.59058-1-s921975628@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:37:54 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/rockchip: cdn-dp: missing Fixes trailer for
  cdn_dp_clk_enable() PM leak
--

commit d0a893d0f79a84c4c288cdf0bef10ee756273225
Author: Yiwei Lin <s921975628@gmail.com>

> drm/rockchip: cdn-dp: Fix runtime PM usage counter leak
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

[Severity: Low]
This fixes a runtime PM usage counter leak in cdn_dp_clk_enable()
introduced with the driver.  Should this include:

  Fixes: 1a0f7ed3abe2 ("drm/rockchip: cdn-dp: add cdn DP support for rk3399=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171826.5905=
8-1-s921975628@gmail.com?part=3D1
