Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D759606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMetGFc0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D64A210EE7A;
	Fri, 11 Dec 2026 18:35:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 754BB10EE60;
 Fri, 11 Dec 2026 18:35:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B439A61904;
 Fri, 11 Dec 2026 18:35:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4EC61F01564;
 Fri, 11 Dec 2026 18:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797014115;
 bh=jcO/F/AoGJFDKsn9Pjrqwuxy9t76iMJ6FCimlqCIayY=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=nMetGFc0UPkuvjvzlhP1jv28ELLfBe6mHNm6wBpGXy8XspmHKNzcAJTmJWnWAsMsg
 lgYj7yM5SP3TsZtfoNVNsoEJJQMEzLy8Cw4rXyiK4btC9sdD6Alrc7IR9D8XpSeb0v
 NwG7NG/iBXXSVwDJNQOrJbZm+KOMQbt7xvIFUjWpV3l6eLZtQ+guL9PZLDM+URLPp+
 mzpTADNMN9qIN3MnOCiQ0DRqi0wr6+sq3aPksKrMtucRxcAqrIufxxiW3R5MmHrY/M
 zLV+AkysWsgKajs19l5WjyPgJLW6DpUSuGQ6Gt5bl4TMnzbeYcDRWqX/Nakd2W9Zw3
 TDGEb1qVZptiw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/7] drm/gem: Add some cleanup
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210234218.19900-2-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-2-robin.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:50 -0300
Message-Id: <179701409080.429129.10424397904916032624.b4-review@b4>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 15:42:08 -0800, Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> This lets you do things like:
> 
> 	struct drm_gem_object *obj __free(gem_put) =
> 		drm_gem_object_lookup(file, handle);
> 
> or:

Bot seems right, this is still using the old names.

With that fixed:

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

