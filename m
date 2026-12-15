Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AB1606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNrhaFJt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A283D10FE34;
	Tue, 15 Dec 2026 12:42:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C6E410FE34
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:42:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A44F1600F5;
 Tue, 15 Dec 2026 12:42:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A6A1F01564;
 Tue, 15 Dec 2026 12:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797338531;
 bh=XANDvIUNs0xbc3OXoB9juZTxUXRiGSQiaSsm2YCBZn8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VNrhaFJtv3y/x8zoxEAWgcLxF2KZw0rwXuXN0t8GlqfHOiCvA6vGxvOK4B88OnZZ9
 UK71+njBDyq+RcjrRz6W0L8k8sLWJk0W6+y4c3EJSENiEBm5ABAaXSZXo1J1d+sscR
 P+p/90w3Y9CP7shevDoTGC3JQ4dji/7AfojaY0ph5BtI6dC6v0vijEm4J/Rmdcnb0p
 JDbVkYiiVC+1zwahCAAmGbbNuKIcVgrndWf/OQS2bSWdgtLMUXOhzKimWxihLZqBWa
 wxsnVXnuA4jMnfJu8xgA3MOb2iQhAbKYY9HtraLGl2ocJoKUamcx+45bxbw0Pp6gln
 GFfnVR0zE0oWA==
Message-ID: <sashiko-outbox-270605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/imagination: Relax padding field expectation
 for GPU info query IOCTL
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-output_only_ioctl-v2-3-90b6a90e4b7b@imgtec.com>
References: <20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com>
 <20261215-output_only_ioctl-v2-3-90b6a90e4b7b@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 12:42:10 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: Fixes trailer cites wrong commit for pvr_drm.h
  comment
--

commit 29cec06a7dfc3491859c4a2526339449fbabb9c8
Author: Brajesh Gupta <brajesh.gupta@imgtec.com>

> drm/imagination: Relax padding field expectation for GPU info query IOCTL
>
> Update the expectation on padding field for the GPU info query IOCTL
> to match it with output only DEV_QUERY IOCTL.
>
> Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware lo=
ading")
> Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>

[Severity: Low]
Does the Fixes: tag cite the wrong commit?

Commit f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware
loading") never touched include/uapi/drm/pvr_drm.h.  The _padding_c comment
in struct drm_pvr_dev_query_gpu_info was introduced with the UAPI header,
so this should be:

  Fixes: 1088d89e5515 ("drm/imagination/uapi: Add PowerVR driver UAPI")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-output_onl=
y_ioctl-v2-0-90b6a90e4b7b@imgtec.com?part=3D3
