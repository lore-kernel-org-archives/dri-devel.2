Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7F8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLn/apD3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 835A011276F;
	Thu, 10 Dec 2026 00:32:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 861D310E9D2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:32:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5194F44971;
 Thu, 10 Dec 2026 00:32:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23AAA1F00936;
 Thu, 10 Dec 2026 00:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796862730;
 bh=XAMWiYLPuvQGzO7hR5Dxc1g4WP9WIEr29pIhCBMMteI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mLn/apD3y4FacAV1dGTp+l2XMlmbbiTtbJoMEwvrW6IWSe0XD/M9A4x6KG3FRIVoe
 79ICwh+XfyrBjoNdDpWB+maBrqcMXw8DJxlEyPFFLTZCOCj0j9Dns6ujz4Eyiv19Eo
 FYbt+Ulsds5be+JHwX9PnCGZtevniUJCWLTQN6mPgBHYbNJDlAVe2hOPjL4hOxgTmm
 goJQ6qB3Zs0DxnxVL9SbzY8h/xsQs70k3efhzUnqgOsavajiORzZxO0+IEiKZyMsPG
 1e1kT8QUEp6JsXrFmvMMffWluVzXlxVEAx3lTR7HRh0Q+m24fq+UktgepOth54YLKJ
 3l1D7x4zgly0A==
Message-ID: <sashiko-outbox-259923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/panel: chipwealth-ch13726a: Drop 120hz mode
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-ch13726a-drop-120-v1-1-955aa0fdfef5@gmail.com>
References: <20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com>
 <20261209-ch13726a-drop-120-v1-1-955aa0fdfef5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:32:09 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel: chipwealth-ch13726a: missing Fixes trailer for 120Hz
  mode removal
--

commit 1b058e4562593cea90a79bd5454e71ac6141eb1b
Author: Aaron Kling <webgeek1234@gmail.com>

> drm/panel: chipwealth-ch13726a: Drop 120hz mode
>
> The mode displays with incorrect colors and no proper fix has been
> found.
>
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>

[Severity: Low]
This fixes incorrect color output by dropping the broken 120Hz preferred
mode.  Should this include:

  Fixes: 3ee01b8647b5 ("drm/panel: Add panel driver for ChipWealth CH13726A=
 based panels")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-ch13726a-d=
rop-120-v1-0-955aa0fdfef5@gmail.com?part=3D1
