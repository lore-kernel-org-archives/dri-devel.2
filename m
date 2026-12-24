Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16490606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8PsNNd4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79B3F10F2EA;
	Thu, 24 Dec 2026 06:18:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D083510F2EB
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:18:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5478560F2F;
 Thu, 24 Dec 2026 06:18:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5511F000D9;
 Thu, 24 Dec 2026 06:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093112;
 bh=y4c8RIoPfX0Qlwvc7Uc/FgbU7k5XrSIl9Qh++I8a0YY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=h8PsNNd4L3gw/oHTgajMgF++YWM0eCv5pk6o5mp9pzupO7HgyPI57ClBffkKE3efd
 pwd18KW50k3SVIESrU3BggZwv8AocK5ySsplvP7pl8B7r8iCgErV7SiOa6i+KjTjWF
 ZH1PPsRX/ujWZXDmN4Ww3h4NQzlsRt2+Qjcg+5rUualv5b5gAalhu1+Ak+vlc9g/lU
 qi6iGbdiqOlkykkgqyDrjsbbgD5qlcTdCt87HPkK88V2juqd3UxGbNfkiresBdAn9h
 2nAFV3RyU7bppaqS9ePApLfApCBYg1sVEmLolBP+DnSqwNCGPeIxGFfuUAh6ujeTI3
 mUKUowf1E5csw==
Message-ID: <sashiko-outbox-286927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 20/25] drm/msm: Register DRM private data through devres
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-20-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-20-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:18:31 +0000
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm: commit message claims bug fix for pure
  msm_drm_alloc_priv() refactor
--

commit 276413ab82a0e50da0933f4cacd3d5da80372fbf
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm: Register DRM private data through devres

This commit factors the devres allocation and registration of struct
msm_drm_private out of msm_drv_probe() into a new msm_drm_alloc_priv()
helper.

> This ensures DRM private data survives component unbind/rebind cycles,
> fixing the case where msm_drm_get_priv returns NULL after component
> matching completes.

[Severity: Low]
Does this commit actually fix a NULL return from msm_drm_get_priv()?

msm_drv_probe() already allocates and registers priv with devres_alloc()
and devres_add() before component_master_add_with_match() since commit
d664dba6751f ("drm/msm: Keep DRM private data separate from GPU drvdata").
This patch only moves those calls into msm_drm_alloc_priv() without adding
any new callers, so there is no functional change.

Describing a pure refactoring as a bug fix can mislead reviewers and
automated stable-backport selection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D20
