Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E663606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGoE5Cbp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D37C710ED2D;
	Sun, 20 Dec 2026 22:25:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0E6810ED2D
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:25:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E3BFB41082;
 Sun, 20 Dec 2026 22:25:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3EFC1F000D9;
 Sun, 20 Dec 2026 22:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797805551;
 bh=SWF0iFJZCyujRMoD1leacrFdAqkMeIxFa1P/MNE/TZo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MGoE5CbpEQcraRCNF/7xcfCBNUMq1iq3zomSJqVki7zfgRmNP63NChpsN7+8I9VVk
 jBNi0c8trA7+qOFICcSQV8uWTjGxWe/p8diT13mvZITABwP30awFmcL7OIN8gB8M2i
 WA58gjvNUyBzjAEY+/2DNEEeaPq27jRrnkxnjnMS0B4YLdIVYChXRMiyOHTmjGw10n
 qztL+vUT7fM3vs+/9+T8CE7Cc70zwQ4dN0QWEoUVjPOPn6z7knd/Cd4LDFuStGHcLK
 EKrcHwtpduW/4aJGYpFA79ehZaj0LmPqDDTKOBgHBLAlmn6PwnVBZk+gxnAQOn12Vl
 Cs+ZFgmad/OiQ==
Message-ID: <sashiko-outbox-280683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] drm/etnaviv: Fix the event_alloc(..) error path
 on a failed runtime resume
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-1-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
 <20261220-etnaviv-gpu-freq-trace-v3-1-87db5bb351af@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 22:25:51 +0000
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
- [High] drm/etnaviv: missing Signed-off-by trailer in commit message
--

commit b3235a3ef2c96991aeac221aad78bf34adbdad84
Author: Christian Gmeiner <cgmeiner@igalia.com>

> drm/etnaviv: Fix the event_alloc(..) error path on a failed runtime resume
>
> When pm_runtime_resume_and_get(..) fails, event_alloc(..) leaves the
> events marked as used and etnaviv_gpu_submit(..) drops a runtime PM
> reference it does not hold. Take the references before marking the
> events and drop the extra put.
>
> Fixes: f098f9b8042a ("drm/etnaviv: move runtime PM handling to events")
> Cc: stable@vger.kernel.org # 6.6+

[Severity: High]
This commit is missing a Signed-off-by: trailer, which is required by
the Developer's Certificate of Origin for kernel patch acceptance and
stable backporting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-etnaviv-gp=
u-freq-trace-v3-0-87db5bb351af@igalia.com?part=3D1
