Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AB4606A680
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+P+VJBV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD93410E071;
	Thu, 10 Dec 2026 02:28:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 786CB10E4FB
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:27:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4832044714;
 Thu, 10 Dec 2026 02:27:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1943E1F00936;
 Thu, 10 Dec 2026 02:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796869674;
 bh=qiHaSo82k4eoM1EKE1EzMNMEeLBxWq1VINO9oQakDhM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=G+P+VJBViznx9UvQahZxsR/8qATXDVqSBdGzsAsCmZp4FqumDJ73gXcEONPJa29G0
 1VVbKFVV6Mq49rJzzxsbbEktNNizsMrWuvyJtXwcZ/hSMs5w3rCvIbi+c2x47ga0JS
 t5a5t1asAv9e4OypTpDQWgvnXRqG/bTRdem1XrVoI4mIbgEvkjgNfoUpV/4EnucndK
 USJL8+yw+CSoIuuzqEAXcsW1xquYV/WeqRyFdJH19lRm/RjD/bvyp3SMtcJ5cgIyjC
 vkpvjIfsdtrlq4bntTrEGWfuMlwDrSpBMfKrW17Ke31odQJ890UX02oLHnQBQn1xhL
 6W4Zt5GDau+Lw==
Message-ID: <sashiko-outbox-259992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/gem: Add some cleanup
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210021604.1586988-1-robin.clark@oss.qualcomm.com>
References: <20261210021604.1586988-1-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 02:27:53 +0000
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
- [Low] drm/gem: public gem_put and gem_ref cleanup helpers omit drm_
  prefix
--

commit ce1232b9a5e7513d57f66b2d7434b3fa8e108fec
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/gem: Add some cleanup

This commit adds DEFINE_FREE() and DEFINE_LOCK_GUARD_1() scope-based
cleanup helpers for struct drm_gem_object references in
include/drm/drm_gem.h.

> diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
> index 56dd15921c7a9..6ac432faffdfd 100644
> --- a/include/drm/drm_gem.h
> +++ b/include/drm/drm_gem.h

[ ... ]

> @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
>  		__drm_gem_object_put(obj);
>  }
>
> +DEFINE_FREE(gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) d=
rm_gem_object_put(_T))
> +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_=
T->lock), drm_gem_object_put(_T->lock))

[Severity: Low]
Should gem_put and gem_ref carry the drm_gem_ prefix?

Every other public symbol in include/drm/drm_gem.h uses the drm_gem_
prefix, and existing cleanup helpers in include/drm/ (such as
drm_bridge_put and drm_sched_pending_job_iter) are prefixed with drm_.

Leaving these unprefixed injects names like __free_gem_put and
class_gem_ref_t into every translation unit that includes drm_gem.h.
Naming them drm_gem_object_put and drm_gem_object_ref (or drm_gem_put and
drm_gem_ref) would match the surrounding API.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210021604.1586=
988-1-robin.clark@oss.qualcomm.com?part=3D1
