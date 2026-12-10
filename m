Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D8D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kESTY5S3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C6A610E340;
	Thu, 10 Dec 2026 23:52:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7675E10E340
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:52:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5C01245288;
 Thu, 10 Dec 2026 23:52:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DEE21F0092B;
 Thu, 10 Dec 2026 23:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796946765;
 bh=yHNSRa0Q+E3g+zAj69ZaLJF2JWboKPojdXAs5nxZDTM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kESTY5S3JueICdD8uQCVO4zxBLN+8PxelEKBJPVE1RoL2no+vKEKDHkA33D1FjYE5
 nL0VjVZ/fk7wF/ZhogYVTShMTqsBowuoFx2RFEhJRrEcDhI3dW8ZZ7D1ZWI0MMTTPR
 mP06uSgmM7sbNZ1Rv/8pHsoeWyO6nkF5cUffPFD6RSAn/CvuqwjhYdgS4LEeLsacQa
 f8VzyyulxzVT7YZm2dDMyOKni7pektJgcGKem2+gHxG3yxWQDXnq3DNZzQe7FB3HtS
 HpLJwiO0bqgdhLKcRV03wy2tfLO5vYKlQxoxeCQjL/NpzkaZpKnDGWvCwjnvFKO61v
 TVQHXEl82av2Q==
Message-ID: <sashiko-outbox-262215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/7] drm/gem: Add some cleanup
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210234218.19900-2-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-2-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 23:52:44 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/gem: commit message examples omit drm_ prefix on cleanup
  helpers
--

commit fbc3ef38a2f1815b520041dc6aa060e78f58042f
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/gem: Add some cleanup

This commit defines __free(drm_gem_put) and guard(drm_gem_ref) cleanup
helpers in include/drm/drm_gem.h for automatically dropping GEM object
references.

>         struct drm_gem_object *obj __free(gem_put) =3D
>                 drm_gem_object_lookup(file, handle);
>
> or:
>
>         guard(gem_ref)(obj);

[Severity: Low]
Should these examples use __free(drm_gem_put) and guard(drm_gem_ref)(obj)
to match the drm_gem_put and drm_gem_ref helpers defined in
include/drm/drm_gem.h?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234218.1990=
0-1-robin.clark@oss.qualcomm.com?part=3D1
