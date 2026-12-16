Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58925606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFBVhYdg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C7D910E0E0;
	Wed, 16 Dec 2026 03:26:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFBB710E1EC;
 Wed, 16 Dec 2026 03:26:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A2012444E5;
 Wed, 16 Dec 2026 03:26:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1AE41F00936;
 Wed, 16 Dec 2026 03:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797391602;
 bh=oW+ZUjV03JGvOEROxBjvDjhIy3i+r5vwnWMwReUkw1o=;
 h=Subject:From:In-Reply-To:Date:Cc:References:To;
 b=aFBVhYdgTz3AhCiYtvmpRYewYSnUtQr5wfksq3js40iyu27NBXgN/7w+2bHMGOIlr
 qz0TaTL53v73S/AurjLwEPvuml6694UsdJPh4/eZBb/f9elzI+apYMH5disUmAfNFq
 oRF3q1M26dD7Yne4MpWDu7hCzWSlcmlTu1mrtyrffjx0zSVMpUZuHAOT6MWg5bHBWK
 ZSP2FmAmaGdX0vnB5O6Jywh/Gv8trrF9ZvGKs1XrYoCJwqZ/YaR6nWu2PuUbLL3547
 pAx4MFwM00cSxoVbxyL+VXuZj511GYMyAkmP1jbzbk5m4n5VEdL30mk3B7AgeX1YJT
 BDXp4IT5CGsfg==
Received: from smtpclient.apple (localhost [127.0.0.1])
 by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id 950946A54854;
 Wed, 16 Dec 2026 00:26:39 -0300 (-03)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 00:26:27 -0300
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 open list <linux-kernel@vger.kernel.org>,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 "open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b
 <linux-media"@vger.kernel.org (ope>), 
 "moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b
 <linaro-mm-sig"@lists.linaro.org (mod>)
Content-Transfer-Encoding: 7bit
Message-Id: <D7A1194D-E839-4746-83BE-9326EA18F5EE@kernel.org>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
 <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	TVD_SPACE_RATIO autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
