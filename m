Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1461606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4Z48pya
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 528BB10E1A1;
	Wed, 23 Dec 2026 10:24:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DA4D10EEFD
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 10:24:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 604A5605DD;
 Wed, 23 Dec 2026 10:24:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E321B1F000D9;
 Wed, 23 Dec 2026 10:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798021490;
 bh=kzvwHjHhHa8xuRWUJK1ex2bQZCihMWhJFuIZlKTZw6A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=g4Z48pyaUiMjqvuUQj/oYPX4723NL03OS5D/A74e8kLi1dR6zZLsT4ORS5/Rl5Fgy
 IXIMWNA0V20jcJDAyLZU6g2B6VudD7lUaUMG3W4Py0Y/Duziqo5fNCblsowbA+7fPk
 RD+CHmTVXwzNzmOxjlEv4hka39onE8iGGQ7B5ecMLyKUQSKVIk0YTkOA8YSF27EHog
 KxlJWoMZOwK6Hrg3kjMfJQhy7zJT7KY9boNX6gIFAn12GcUOZiyqot7jygRiNbdUFb
 PZY0y7bDbXGoFlUCBLqKewm1DG3XuDjTkS8CRT3tdycj4XybbE4bOt9+Y7DYyBu0e0
 p2eB7mDQ7wMpg==
Message-ID: <sashiko-outbox-285917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/iova: Remove the iova_pfn() helper
To: "Vishnu Reddy" <busanna.reddy@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261223-remove_iova_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com>
References: <20261223-remove_iova_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 10:24:49 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iommu/dma: stale iova_pfn() reference in iova_reserve_range()
  comment
--

commit 13ffb96375005d04a4ffb8edf1fdb571c867f22d
Author: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

iommu/iova: Remove the iova_pfn() helper

This commit removes the iova_pfn() inline helper from include/linux/iova.h
and replaces its callers with direct right shifts by iova_shift().

Link: https://lore.kernel.org/all/axLKody1BAlHudmx@willie-the-truck/

[ ... ]

> diff --git a/include/linux/iova.h b/include/linux/iova.h
> index d2c4fd923efab..c06531b7213f2 100644
> --- a/include/linux/iova.h
> +++ b/include/linux/iova.h
> @@ -75,11 +75,6 @@ static inline dma_addr_t iova_dma_addr(struct iova_dom=
ain *iovad, struct iova *i
>  	return (dma_addr_t)iova->pfn_lo << iova_shift(iovad);
>  }
> =20
> -static inline unsigned long iova_pfn(struct iova_domain *iovad, dma_addr=
_t iova)
> -{
> -	return iova >> iova_shift(iovad);
> -}
> -
>  #if IS_REACHABLE(CONFIG_IOMMU_IOVA)
>  int iova_cache_get(void);
>  void iova_cache_put(void);

[Severity: Low]
Should the comment above iova_reserve_range() in drivers/iommu/dma-iommu.c
also be updated now that iova_pfn() is removed?  It still says "iova_pfn()
would truncate the range", which refers to a helper that no longer exists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-remove_iov=
a_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com?part=3D1
